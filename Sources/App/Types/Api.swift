import Foundation

struct ApiResponse<T: Decodable>: Decodable {
  let data: T
  let message: String?
}

enum ApiError: Error, LocalizedError, Equatable {
  case invalidURL(String)
  case network(String)
  case httpStatus(Int, String)
  case decoding(String)
  case unknown(String)

  var errorDescription: String? {
    switch self {
    case .invalidURL(let url):
      return "URL không hợp lệ: \(url)"
    case .network(let message):
      return "Lỗi kết nối mạng: \(message)"
    case .httpStatus(let code, let message):
      return "Lỗi HTTP \(code): \(message)"
    case .decoding(let message):
      return "Lỗi giải mã dữ liệu: \(message)"
    case .unknown(let message):
      return "Lỗi không xác định: \(message)"
    }
  }
}
