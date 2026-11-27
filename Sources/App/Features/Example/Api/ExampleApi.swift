import Foundation

struct ExampleApi: Sendable {
  private let client: HttpClient

  init(client: HttpClient = HttpClient()) {
    self.client = client
  }

  func fetchExamples() async throws -> [ExampleItem] {
    let response: ApiResponse<[ExampleItem]> = try await client.get("/examples")
    return response.data
  }
}
