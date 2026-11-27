# Tokamak Template (`tokamak_template`)

Mẫu repository **Production-ready** cho ứng dụng Web viết bằng **Swift (Tokamak / SwiftWasm)** kết hợp **Tailwind CSS v4**, tối ưu cho cả **Solo Developer** lẫn **Team Collaboration**. Chỉ cần `git clone`, chỉnh `.env`, chạy `npm install` và bắt đầu code ngay.

---

## 1. Tech Stack

| Thành phần              | Công nghệ / Thư viện                                                    | Phiên bản (theo repo)                                       |
| ----------------------- | ----------------------------------------------------------------------- | ----------------------------------------------------------- |
| Ngôn ngữ & UI Framework | Swift + Tokamak (`TokamakShim` / `TokamakDOM`)                          | Swift tools `6.0` (`wasm-6.0.3-RELEASE`), Tokamak `main`    |
| JS Interop              | `JavaScriptKit` & `JavaScriptEventLoop`                                 | `>= 0.15.0`                                                 |
| Build & Dev Server Wasm | `carton`                                                                | SwiftWasm toolchain                                         |
| CSS Framework           | `tailwindcss` + `@tailwindcss/cli`                                      | `^4.3.5`                                                    |
| Env Validation          | `dotenv` + `zod`                                                        | `dotenv ^18.0.10`, `zod ^4.6.7`                             |
| Formatter & Linter      | `SwiftLint`, `swift-format`, `Prettier` + `prettier-plugin-tailwindcss` | `prettier ^3.10.1`, plugin `^0.8.1`                         |
| Git Hooks & Commits     | `Husky`, `lint-staged`, `@commitlint/config-conventional`               | `husky ^9.1.7`, `lint-staged ^16.4.0`, `commitlint ^20.5.3` |
| Node.js                 | Node.js (`.nvmrc`)                                                      | `22`                                                        |

---

## 2. Yêu cầu hệ thống

- **SwiftWasm Toolchain:** Đúng phiên bản trong [`.swift-version`](.swift-version) (`wasm-6.0.3-RELEASE`), cài đặt thông qua `swiftly` hoặc tải từ SwiftWasm releases.
- **`carton`:** Công cụ build/dev server cho SwiftWasm (`brew install swiftwasm/tap/carton` hoặc cài từ source).
- **Node.js & npm:** Phiên bản `22` (xem [`.nvmrc`](.nvmrc)).
- **Công cụ chất lượng code Swift (khuyến nghị):** `swiftlint` và `swift-format`.
- **Lưu ý cho Windows:** SwiftWasm và `carton` hiện chạy tốt nhất trên **WSL2 (Ubuntu)**. Nếu bạn phát triển trên Windows, hãy clone và chạy `npm run dev` / `swift` bên trong terminal WSL2.
- **VS Code Extensions khuyến nghị** (đã cấu hình sẵn trong [`.vscode/extensions.json`](.vscode/extensions.json)):
  - `swiftlang.swift-vscode`
  - `bradlc.vscode-tailwindcss`
  - `esbenp.prettier-vscode`

---

## 3. Quick Start

```bash
# 1. Clone repository
git clone <repo-url> tokamak_template
cd tokamak_template

# 2. Tạo file biến môi trường từ mẫu
cp .env.example .env

# 3. Cài đặt Node dependencies & kích hoạt Husky hooks
npm install

# 4. Resolve Swift packages
swift package resolve

# 5. Khởi chạy môi trường dev (mặc định http://localhost:5000)
npm run dev
```

Sau khi chạy xong, mở trình duyệt tại `http://localhost:5000`.

---

## 4. Biến môi trường (`.env`)

Mọi cấu hình runtime được quản lý tập trung qua `.env` (không hardcode port trong `package.json`). Khi chạy `dev`, `build`, `preview` hoặc `type-check`, script [`scripts/sync-env.mjs`](scripts/sync-env.mjs) sẽ:

1. Đọc `.env` (fallback sang `.env.example` nếu chưa có `.env`).
2. Validate kiểu dữ liệu bằng `zod`.
3. Tự động sinh file `Sources/App/Config/GeneratedEnv.swift` (được `.gitignore` bỏ qua) để Swift đọc qua `AppEnv.current` một cách type-safe.

| Biến           | Kiểu / Ràng buộc                           | Mặc định                    | Mô tả                               |
| -------------- | ------------------------------------------ | --------------------------- | ----------------------------------- |
| `PORT`         | Số nguyên `1–65535`                        | `5000`                      | Port chạy `carton dev` và `preview` |
| `APP_ENV`      | `development` \| `staging` \| `production` | `development`               | Môi trường ứng dụng hiện tại        |
| `APP_URL`      | URL hợp lệ                                 | `http://localhost:5000`     | URL gốc của ứng dụng frontend       |
| `API_BASE_URL` | URL hợp lệ                                 | `http://localhost:8000/api` | Base URL cho `HttpClient`           |

---

## 5. Cấu trúc thư mục & Nguyên tắc đặt code

```text
Sources/App/
├── Components/UI/      # UI components tái sử dụng (AppButton, AppCard...)
├── Config/             # AppEnv.swift + GeneratedEnv.swift (auto-generated)
├── Features/           # Nghiệp vụ chia theo feature (Api, Components, Schemas, Services, Types)
│   └── Example/        # Feature mẫu để team nhân bản
├── Layouts/            # Khung layout chung (MainLayout.swift)
├── Lib/                # Tiện ích cốt lõi (HttpClient.swift dùng JSFetch / URLSession)
├── Pages/              # Trang mỏng (HomePage, NotFoundPage) chỉ kết nối Layout & Features
├── Router/             # AppRouter.swift quản lý điều hướng typed
├── Stores/             # Global ObservableObject chia sẻ qua .environmentObject()
├── Types/              # Kiểu dữ liệu dùng chung (ApiResponse, ApiError)
├── Utils/              # Helpers dùng chung (TailwindModifier .tw(...))
├── RootApp.swift       # TokamakTemplateApp: App & WindowGroup
└── main.swift          # Entry point gọi TokamakTemplateApp.main()
```

### Quy tắc đặt code

- **`Pages/`**: Giữ thật mỏng, không chứa business logic hay API call trực tiếp.
- **`Features/<Feature>/`**: Đặt toàn bộ logic nghiệp vụ (`Api/`, `Components/`, `Schemas/`, `Services/`, `Types/`).
- **`Components/UI/`**: Chỉ chứa các component giao diện thuần túy, tái sử dụng đa feature.
- **`Stores/`**: Chỉ chứa state toàn cục thực sự cần chia sẻ xuyên suốt ứng dụng.
- **Styling**: Dùng `.tw("...")` kết hợp Tailwind CSS v4 (`Styles/global.css`), không thao tác DOM imperative trong `View`.

---

## 6. NPM Scripts

| Lệnh                 | Mô tả                                                                           |
| -------------------- | ------------------------------------------------------------------------------- |
| `npm run dev`        | Đồng bộ `.env`, build Tailwind CSS và chạy `carton dev` trên `PORT` từ `.env`   |
| `npm run build`      | Đồng bộ `.env`, minify Tailwind CSS và đóng gói production bằng `carton bundle` |
| `npm run preview`    | Đồng bộ `.env`, minify Tailwind CSS và chạy preview trên `PORT` từ `.env`       |
| `npm run css:build`  | Biên dịch `Styles/global.css` ra `static/assets/tailwind.css` (`--minify`)      |
| `npm run type-check` | Đồng bộ `.env` và chạy `swift build` để kiểm tra kiểu nhanh                     |
| `npm run lint`       | Chạy `swiftlint lint --strict`                                                  |
| `npm run format`     | Format toàn bộ Swift (`swift-format`) và HTML/CSS/JSON/Markdown (`prettier`)    |

---

## 7. Quy ước Git Commit (Conventional Commits)

Repository sử dụng **Husky + Commitlint + lint-staged**:

- `pre-commit`: Tự động format và lint các file đã stage.
- `commit-msg`: Kiểm tra thông điệp commit theo chuẩn **Conventional Commits**:
  - `feat: thêm trang quản lý người dùng`
  - `fix: sửa lỗi validate PORT trong sync-env`
  - `docs: cập nhật hướng dẫn cài đặt WSL2`
  - `chore: nâng cấp phiên bản tailwindcss`
  - `refactor: tách ExampleCardView thành các subview nhỏ`
