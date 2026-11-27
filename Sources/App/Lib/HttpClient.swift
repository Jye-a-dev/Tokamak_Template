import Foundation

#if canImport(JavaScriptKit)
  import JavaScriptKit
#endif
#if canImport(JavaScriptEventLoop)
  import JavaScriptEventLoop
#endif

struct HttpClient: Sendable {
  let baseURL: String

  init(baseURL: String = AppEnv.current.apiBaseURL) {
    self.baseURL = baseURL.hasSuffix("/") ? String(baseURL.dropLast()) : baseURL
  }

  func get<T: Decodable>(_ path: String) async throws -> T {
    let urlString = buildURL(path: path)
    let data = try await performGet(urlString: urlString)
    do {
      return try JSONDecoder().decode(T.self, from: data)
    } catch {
      throw ApiError.decoding(error.localizedDescription)
    }
  }

  private func buildURL(path: String) -> String {
    if path.hasPrefix("http://") || path.hasPrefix("https://") {
      return path
    }
    let normalizedPath = path.hasPrefix("/") ? path : "/\(path)"
    return "\(baseURL)\(normalizedPath)"
  }

  private func performGet(urlString: String) async throws -> Data {
    #if canImport(JavaScriptKit)
      guard let fetchFn = JSObject.global.fetch.function else {
        throw ApiError.network("Trình duyệt không hỗ trợ Fetch API")
      }
      let promiseObj = fetchFn(urlString)
      guard let promise = JSPromise(from: promiseObj) else {
        throw ApiError.network("Không thể khởi tạo JSPromise cho fetch")
      }
      let responseValue = try await promise.value
      let response = responseValue.object
      let isOk = response?.ok.boolean ?? false
      let status = Int(response?.status.number ?? 0)

      guard let textFn = response?.text.function,
        let responseObj = response,
        let textPromise = JSPromise(from: textFn(this: responseObj))
      else {
        throw ApiError.network("Không thể đọc nội dung phản hồi")
      }

      let bodyValue = try await textPromise.value
      let bodyText = bodyValue.string ?? ""

      guard isOk else {
        throw ApiError.httpStatus(status, bodyText)
      }
      return Data(bodyText.utf8)
    #else
      guard let url = URL(string: urlString) else {
        throw ApiError.invalidURL(urlString)
      }
      let (data, response) = try await URLSession.shared.data(from: url)
      if let httpResponse = response as? HTTPURLResponse,
        !(200...299).contains(httpResponse.statusCode)
      {
        let message = String(data: data, encoding: .utf8) ?? "HTTP Error"
        throw ApiError.httpStatus(httpResponse.statusCode, message)
      }
      return data
    #endif
  }
}
