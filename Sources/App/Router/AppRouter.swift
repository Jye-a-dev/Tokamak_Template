import Foundation
import TokamakShim

enum AppRoute: Equatable, Hashable {
  case home
  case notFound(String)

  var title: String {
    switch self {
    case .home:
      return "Trang chủ"
    case .notFound:
      return "Không tìm thấy trang"
    }
  }
}

final class AppRouter: ObservableObject {
  @Published var currentRoute: AppRoute

  init(initialRoute: AppRoute = .home) {
    self.currentRoute = initialRoute
  }

  func navigate(to route: AppRoute) {
    currentRoute = route
  }

  func navigate(path: String) {
    switch path {
    case "/", "":
      currentRoute = .home
    default:
      currentRoute = .notFound(path)
    }
  }
}
