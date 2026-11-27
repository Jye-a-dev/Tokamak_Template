import Foundation

enum ExampleValidationError: Error, LocalizedError, Equatable {
  case emptyTitle
  case titleTooShort(minLength: Int)
  case descriptionTooLong(maxLength: Int)

  var errorDescription: String? {
    switch self {
    case .emptyTitle:
      return "Tiêu đề không được để trống."
    case .titleTooShort(let minLength):
      return "Tiêu đề phải có ít nhất \(minLength) ký tự."
    case .descriptionTooLong(let maxLength):
      return "Mô tả không được vượt quá \(maxLength) ký tự."
    }
  }
}

enum ExampleSchema {
  static let minTitleLength = 3
  static let maxDescriptionLength = 240

  static func validate(dto: CreateExampleDTO) -> Result<CreateExampleDTO, ExampleValidationError> {
    let trimmedTitle = dto.title.trimmingCharacters(in: .whitespacesAndNewlines)
    if trimmedTitle.isEmpty {
      return .failure(.emptyTitle)
    }
    if trimmedTitle.count < minTitleLength {
      return .failure(.titleTooShort(minLength: minTitleLength))
    }
    if dto.description.count > maxDescriptionLength {
      return .failure(.descriptionTooLong(maxLength: maxDescriptionLength))
    }
    return .success(CreateExampleDTO(title: trimmedTitle, description: dto.description))
  }
}
