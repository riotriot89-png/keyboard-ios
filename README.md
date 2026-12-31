# Mây • Bàn phím iPhone
Bản thử iOS 16+. Telex cơ bản, gõ dấu cuối từ. Chưa hỗ trợ mọi quy tắc chính tả, tự sửa hay giữ phím để xóa liên tục. Chạm 🎨 đổi màu. Không yêu cầu toàn quyền.

## Build từ xa
Đưa nội dung thư mục này vào gốc repo GitHub của bạn, gồm cả .github/workflows/build.yml. Chọn Actions → May IPA → Run workflow trên nhánh mặc định. Tải và giải nén artifact May-unsigned. Quy trình dùng máy macOS của GitHub và có thể tính phí theo tài khoản. Tự động build khi đẩy lên main. IPA chưa ký không cài trực tiếp được. Cần ký cả May.app và PlugIns/MayKeys.appex bằng cùng team, mỗi phần có bundle ID và profile tương ứng. Không đưa khóa ký vào repo.

## Xcode
Cài XcodeGen, chạy xcodegen generate và mở May.xcodeproj. Chọn team và đổi bundle ID cho cả hai target, giữ tiền tố ứng dụng cho extension. Chạy May trên iPhone. Vào Cài đặt → Cài đặt chung → Bàn phím → Bàn phím → Thêm bàn phím mới → Mây. Giữ phím quả địa cầu để đổi bàn phím. Một số ứng dụng và ô nhập bảo mật chỉ dùng bàn phím hệ thống.
