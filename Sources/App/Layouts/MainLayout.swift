import TokamakShim

struct MainLayout<Content: View>: View {
  @EnvironmentObject private var appStore: AppStore
  @EnvironmentObject private var router: AppRouter
  @ViewBuilder let content: () -> Content

  init(@ViewBuilder content: @escaping () -> Content) {
    self.content = content
  }

  var body: some View {
    VStack(spacing: 0) {
      headerView
      mainView
      footerView
    }
    .tw(
      "min-h-screen flex flex-col",
      appStore.isDarkMode ? "bg-slate-950 text-slate-100" : "bg-slate-50 text-slate-900"
    )
  }

  private var headerView: some View {
    HStack {
      Button(action: { router.navigate(to: .home) }) {
        Text(appStore.appName)
      }
      .tw("text-lg font-bold tracking-tight text-brand-600 cursor-pointer")

      Spacer()

      HStack(spacing: 12) {
        AppButton("Trang chủ", variant: .ghost) {
          router.navigate(to: .home)
        }
        AppButton(appStore.isDarkMode ? "Light" : "Dark", variant: .secondary) {
          appStore.toggleTheme()
        }
      }
      .tw("flex items-center gap-3")
    }
    .tw("w-full border-b border-slate-200 bg-white/80 px-6 py-4 backdrop-blur")
  }

  private var mainView: some View {
    VStack(alignment: .leading, spacing: 24) {
      content()
    }
    .tw("mx-auto w-full max-w-4xl flex-1 px-6 py-10")
  }

  private var footerView: some View {
    HStack {
      Text("Tokamak Template • Port \(AppEnv.current.port) • \(AppEnv.current.appEnv.rawValue)")
    }
    .tw("border-t border-slate-200 px-6 py-4 text-center text-xs text-slate-500")
  }
}
