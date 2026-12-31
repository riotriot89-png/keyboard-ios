import SwiftUI
@main struct May: App {
 var body: some Scene {
  WindowGroup {
   NavigationStack {
    Form {
     Section("Bật Mây") {
      Text("Vào Cài đặt → Cài đặt chung → Bàn phím → Bàn phím → Thêm bàn phím mới → Mây.")
      Text("Giữ phím quả địa cầu và chọn Mây. Không cần cấp quyền truy cập đầy đủ.")
     }
     Section("Thử Telex") {
      Text("tieengs Vieetj → tiếng Việt")
      TextField("Gõ tại đây", text: $sample)
     }
    }.navigationTitle("☁ Mây")
   }
  }
 }
 @State private var sample = ""
}
