import TokamakShim

struct AppCard<Content: View>: View {
  let extraClasses: String
  @ViewBuilder let content: () -> Content

  init(
    extraClasses: String = "",
    @ViewBuilder content: @escaping () -> Content
  ) {
    self.extraClasses = extraClasses
    self.content = content
  }

  var body: some View {
    VStack(alignment: .leading, spacing: 12) {
      content()
    }
    .tw("rounded-2xl border border-slate-200 bg-white p-6 shadow-sm", extraClasses)
  }
}
