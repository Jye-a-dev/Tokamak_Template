import Foundation
import TokamakShim

final class AppStore: ObservableObject {
  @Published var appName: String = "Tokamak Template"
  @Published var isDarkMode: Bool = false

  func toggleTheme() {
    isDarkMode.toggle()
  }
}
