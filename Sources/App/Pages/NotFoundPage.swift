import TokamakShim

struct NotFoundPage: View {
  @EnvironmentObject private var router: AppRouter
  let path: String

  var body: some View {
    MainLayout {
      AppCard {
        Text("404 — Không tìm thấy trang")
          .tw("text-2xl font-bold text-slate-900")
        Text("Đường dẫn \"\(path)\" không tồn tại.")
          .tw("text-sm text-slate-600")
        AppButton("Quay về trang chủ", variant: .primary) {
          router.navigate(to: .home)
        }
      }
    }
  }
}
