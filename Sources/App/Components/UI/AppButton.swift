import TokamakShim

enum AppButtonVariant {
  case primary
  case secondary
  case ghost

  var tailwindClasses: String {
    switch self {
    case .primary:
      return
        "inline-flex items-center justify-center rounded-lg bg-brand-600 px-4 py-2 text-sm font-semibold text-white shadow-xs transition hover:bg-brand-700 cursor-pointer"
    case .secondary:
      return
        "inline-flex items-center justify-center rounded-lg border border-slate-300 bg-white px-4 py-2 text-sm font-semibold text-slate-700 shadow-xs transition hover:bg-slate-50 cursor-pointer"
    case .ghost:
      return
        "inline-flex items-center justify-center rounded-lg px-3 py-2 text-sm font-medium text-slate-600 transition hover:bg-slate-100 cursor-pointer"
    }
  }
}

struct AppButton: View {
  let title: String
  let variant: AppButtonVariant
  let extraClasses: String
  let action: () -> Void

  init(
    _ title: String,
    variant: AppButtonVariant = .primary,
    extraClasses: String = "",
    action: @escaping () -> Void
  ) {
    self.title = title
    self.variant = variant
    self.extraClasses = extraClasses
    self.action = action
  }

  var body: some View {
    Button(action: action) {
      Text(title)
    }
    .tw(variant.tailwindClasses, extraClasses)
  }
}
