# AGENTS.md — Hướng dẫn cho AI Coding Assistants

## 1. Kiến trúc Tokamak & Swift 6.0+

- Dùng kiến trúc **declarative `View`** (`@ViewBuilder`), property wrappers (`@State`, `@Binding`, `@StateObject`, `@ObservedObject`, `@EnvironmentObject`, `@Environment`), `App` + `WindowGroup`.
- **Cấm tuyệt đối** thao tác DOM imperative thủ công bên trong `View`.
- **Cấm tuyệt đối** dùng `!` (force unwrap) và `as!` (force cast). Tuân thủ `.swiftlint.yml` (dòng <= 120, thân hàm <= 50, tách `View` nhỏ).
- Dùng `JavaScriptKit` (`async/await` với `JSFetch`) trong `Sources/App/Lib/HttpClient.swift` cho network calls.

## 2. Cấu trúc thư mục (Thin Pages + Feature-Based Hybrid)

- Giữ `Sources/App/main.swift`, `Sources/App/RootApp.swift`, và `Sources/App/Pages/` thật mỏng (chỉ kết nối layout và feature views).
- Toàn bộ logic nghiệp vụ đặt trong `Sources/App/Features/<FeatureName>/` gồm: `Api/`, `Components/`, `Schemas/`, `Services/`, `Types/`.
- UI dùng chung đặt tại `Sources/App/Components/UI/`, global state đặt tại `Sources/App/Stores/`, điều hướng đặt tại `Sources/App/Router/`.

## 3. Styling với Tailwind CSS v4

- Dùng `@tailwindcss/cli` + `@import "tailwindcss";` trong `Styles/global.css` (không tạo `tailwind.config.js`).
- Gắn class Tailwind trong Swift thông qua `.tw(_ classes: String...)` (`Sources/App/Utils/TailwindModifier.swift`).

## 4. Biến môi trường & Port 5000

- Cấu hình qua `.env` (mẫu `.env.example`). Không hardcode port trong `package.json`.
- Mọi script (`dev`, `build`, `preview`, `type-check`) tự chạy `scripts/sync-env.mjs` để validate bằng `zod` và sinh `Sources/App/Config/GeneratedEnv.swift`.
- Mặc định chạy `carton dev --port 5000 --host 0.0.0.0 --custom-index-page static/index.html`.

## 5. Git & Chất lượng Code

- Tuân thủ **Conventional Commits** (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`), kiểm tra tự động qua Husky + Commitlint + `lint-staged`.
