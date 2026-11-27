## Mô tả thay đổi

<!-- Tóm tắt ngắn gọn thay đổi và lý do -->

## Checklist kiểm tra

- [ ] `npm run type-check` (`swift build`) pass không lỗi
- [ ] `npm run lint` (`swiftlint lint --strict`) pass không cảnh báo
- [ ] `npm run css:build` biên dịch `static/assets/tailwind.css` thành công
- [ ] Không sử dụng `!` (force unwrap), `as!` (force cast) hoặc thao tác DOM imperative trong `View`
- [ ] Tuân thủ chuẩn commit message Conventional Commits (`feat:`, `fix:`, `chore:`, ...)
