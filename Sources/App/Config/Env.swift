import Foundation

enum EnvironmentMode: String, Sendable {
  case development
  case staging
  case production
}

struct AppEnv: Sendable {
  let port: Int
  let appEnv: EnvironmentMode
  let appURL: String
  let apiBaseURL: String

  static let current: AppEnv = {
    let mode = EnvironmentMode(rawValue: GeneratedEnv.appEnv) ?? .development
    return AppEnv(
      port: GeneratedEnv.port,
      appEnv: mode,
      appURL: GeneratedEnv.appURL,
      apiBaseURL: GeneratedEnv.apiBaseURL
    )
  }()
}
