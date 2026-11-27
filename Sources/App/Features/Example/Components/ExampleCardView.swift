import TokamakShim

struct ExampleCardView: View {
  @StateObject private var store = ExampleStore()

  var body: some View {
    AppCard {
      headerSection
      itemsListSection
      actionsSection
      errorSection
    }
  }

  private var headerSection: some View {
    VStack(alignment: .leading, spacing: 4) {
      Text("Feature Mẫu: Example")
        .tw("text-xl font-semibold text-slate-900")
      Text("Bộ đếm tương tác: \(store.counter)")
        .tw("text-sm text-slate-500")
    }
  }

  private var itemsListSection: some View {
    VStack(alignment: .leading, spacing: 10) {
      ForEach(store.items) { item in
        VStack(alignment: .leading, spacing: 4) {
          Text(item.title)
            .tw("font-medium text-slate-800")
          Text(item.description)
            .tw("text-sm text-slate-600")
        }
        .tw("rounded-xl border border-slate-100 bg-slate-50 p-3")
      }
    }
  }

  private var actionsSection: some View {
    HStack(spacing: 12) {
      AppButton("Tăng bộ đếm (+1)", variant: .primary) {
        store.incrementCounter()
      }
      AppButton("Thêm item mẫu", variant: .secondary) {
        store.addSampleItem(
          title: "Item mới #\(store.items.count + 1)",
          description: "Được tạo và validate qua ExampleSchema."
        )
      }
    }
    .tw("flex flex-wrap items-center gap-3 pt-2")
  }

  @ViewBuilder
  private var errorSection: some View {
    if let errorMessage = store.errorMessage {
      Text(errorMessage)
        .tw("rounded-lg bg-red-50 px-3 py-2 text-sm text-red-700")
    }
  }
}
