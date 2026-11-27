import TokamakShim

#if canImport(TokamakDOM)
  import TokamakDOM
#endif

struct TailwindModifier: ViewModifier {
  let classNames: String

  init(_ classes: [String]) {
    self.classNames = Self.normalize(classes)
  }

  func body(content: Content) -> some View {
    #if canImport(TokamakDOM)
      HTML("div", ["class": classNames]) {
        content
      }
    #else
      content
    #endif
  }

  static func normalize(_ classes: [String]) -> String {
    var seen = Set<String>()
    var ordered: [String] = []

    for group in classes {
      let tokens = group.split(whereSeparator: { $0.isWhitespace }).map(String.init)
      for token in tokens where !token.isEmpty {
        if seen.insert(token).inserted {
          ordered.append(token)
        }
      }
    }

    return ordered.joined(separator: " ")
  }
}

extension View {
  func tw(_ classes: String...) -> some View {
    modifier(TailwindModifier(classes))
  }
}
