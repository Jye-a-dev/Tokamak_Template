import TokamakShim

struct HomePage: View {
  var body: some View {
    MainLayout {
      VStack(alignment: .leading, spacing: 8) {
        Text("Tokamak + Tailwind CSS v4")
          .tw("text-3xl font-bold tracking-tight text-slate-900")
        Text("Repository mẫu chuẩn Production cho Solo Developer và Team.")
          .tw("text-base text-slate-600")
      }

      ExampleCardView()
    }
  }
}
