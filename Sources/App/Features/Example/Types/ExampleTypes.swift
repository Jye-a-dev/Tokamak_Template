import Foundation

enum ExampleStatus: String, Codable, Equatable, Sendable {
  case active
  case draft
  case archived
}

struct ExampleItem: Identifiable, Codable, Equatable, Sendable {
  let id: String
  let title: String
  let description: String
  let status: ExampleStatus
}

struct CreateExampleDTO: Codable, Sendable {
  let title: String
  let description: String
}
