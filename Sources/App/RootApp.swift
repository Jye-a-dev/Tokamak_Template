import TokamakShim

struct TokamakTemplateApp: App {
  @StateObject private var appStore = AppStore()
  @StateObject private var router = AppRouter()

  var body: some Scene {
    WindowGroup("Tokamak Template") {
      rootContent
        .environmentObject(appStore)
        .environmentObject(router)
    }
  }

  @ViewBuilder
  private var rootContent: some View {
    switch router.currentRoute {
    case .home:
      HomePage()
    case .notFound(let path):
      NotFoundPage(path: path)
    }
  }
}
