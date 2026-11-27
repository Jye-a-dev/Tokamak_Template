import Foundation
import TokamakShim

final class ExampleStore: ObservableObject {
  @Published private(set) var items: [ExampleItem] = [
    ExampleItem(
      id: "1",
      title: "Kiến trúc Feature-Based",
      description: "Tách biệt Api, Components, Schemas, Services và Types giúp team mở rộng dễ dàng.",
      status: .active
    ),
    ExampleItem(
      id: "2",
      title: "Tailwind CSS v4 + .tw()",
      description: "Biên dịch CSS siêu nhanh với @tailwindcss/cli và helper .tw(...) chuẩn hóa class.",
      status: .active
    ),
  ]
  @Published private(set) var isLoading: Bool = false
  @Published private(set) var errorMessage: String?
  @Published var counter: Int = 0

  private let api: ExampleApi

  init(api: ExampleApi = ExampleApi()) {
    self.api = api
  }

  func incrementCounter() {
    counter += 1
  }

  func addSampleItem(title: String, description: String) {
    let dto = CreateExampleDTO(title: title, description: description)
    switch ExampleSchema.validate(dto: dto) {
    case .success(let valid):
      let newItem = ExampleItem(
        id: UUID().uuidString,
        title: valid.title,
        description: valid.description,
        status: .draft
      )
      items.append(newItem)
      errorMessage = nil
    case .failure(let error):
      errorMessage = error.localizedDescription
    }
  }

  func loadFromApi() async {
    isLoading = true
    errorMessage = nil
    do {
      let fetched = try await api.fetchExamples()
      items = fetched
    } catch {
      errorMessage = error.localizedDescription
    }
    isLoading = false
  }
}
