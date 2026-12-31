import UIKit
import JavaScriptCore

final class Keyboard: UIInputViewController {
 private let stack = UIStackView()
 private let js = JSContext()!
 private var vi = true, shift = false, digits = false
 private var theme = UserDefaults.standard.integer(forKey:"theme")
 private let colors: [[UIColor]] = [[.systemMint,.systemPurple],[.systemPink,.systemOrange],[.systemCyan,.systemBlue]]
 override func viewDidLoad() {
  super.viewDidLoad()
  if let url = Bundle.main.url(forResource:"telex",withExtension:"js"),
     let source = try? String(contentsOf:url,encoding:.utf8) { js.evaluateScript(source) }
  view.backgroundColor = UIColor(red:0.06,green:0.08,blue:0.16,alpha:1)
  stack.axis = .vertical
  stack.spacing = 6
  stack.distribution = .fillEqually
  stack.translatesAutoresizingMaskIntoConstraints = false
  view.addSubview(stack)
  let height = view.heightAnchor.constraint(equalToConstant:256)
  height.priority = .defaultHigh
  NSLayoutConstraint.activate([height,stack.topAnchor.constraint(equalTo:view.topAnchor,constant:5),stack.bottomAnchor.constraint(equalTo:view.bottomAnchor,constant:-5),stack.leadingAnchor.constraint(equalTo:view.leadingAnchor,constant:3),stack.trailingAnchor.constraint(equalTo:view.trailingAnchor,constant:-3)])
  render()
 }
 private func render() {
  stack.arrangedSubviews.forEach { $0.removeFromSuperview() }
  let rows = digits ? ["1234567890","-/:;()₫&@",".,?!%+#"] : ["qwertyuiop","asdfghjkl","zxcvbnm"]
  row(["Mình đang bận.","Cảm ơn nhé!","Được nha!","🎨"],quick:true)
  for (i,s) in rows.enumerated() {
   var r = (shift ? s.uppercased() : s).map { String($0) }
   if i == 2 { r = ["⇧"] + r + ["⌫"] }
   row(r)
  }
  row(["🌐",digits ? "ABC":"123",vi ? "VI":"EN","dấu cách","↵"])
 }
 private func row(_ labels:[String],quick:Bool = false) {
  let line = UIStackView()
  line.spacing = 4
  stack.addArrangedSubview(line)
  var base:UIButton?
  for (i,k) in labels.enumerated() {
   let b = UIButton(type:.system)
   b.setTitle(k,for:.normal)
   b.titleLabel?.font = .systemFont(ofSize:quick ? 12 : (k.count>1 ? 14:19))
   b.titleLabel?.adjustsFontSizeToFitWidth = true
   b.setContentCompressionResistancePriority(.defaultLow,for:.horizontal)
   let accent = colors[theme][i%2]
   let active = k=="↵" || k=="VI" || (k=="⇧" && shift)
   b.backgroundColor = active ? accent : accent.withAlphaComponent(0.18)
   b.setTitleColor(.white,for:.normal)
   b.layer.cornerRadius = 8
   b.layer.shadowColor = accent.cgColor
   b.layer.shadowOffset = CGSize(width:0,height:2)
   b.layer.shadowOpacity = 0.6
   b.layer.shadowRadius = 2
   if k=="🌐" {
    b.addTarget(self,action:#selector(handleInputModeList(from:with:)),for:.allTouchEvents)
   } else {
    b.addAction(UIAction { [weak self] _ in self?.tap(k,quick:quick) },for:.touchUpInside)
   }
   line.addArrangedSubview(b)
   if let first = base {
    b.widthAnchor.constraint(equalTo:first.widthAnchor,multiplier:k=="dấu cách" ? 3 : (k=="🎨" ? 0.45:1)).isActive = true
   } else { base = b }
  }
 }
 private func tap(_ k:String,quick:Bool) {
  let p = textDocumentProxy
  switch k {
  case "🎨": theme = (theme+1)%colors.count; UserDefaults.standard.set(theme,forKey:"theme")
  case "⌫": p.deleteBackward(); return
  case "⇧": shift.toggle()
  case "VI","EN": vi.toggle()
  case "123","ABC": digits.toggle()
  case "dấu cách": p.insertText(" "); return
  case "↵": p.insertText("\n"); return
  default:
   var s = quick ? k+" " : k
   if vi && !quick && !digits && p.selectedText == nil,
      let before = p.documentContextBeforeInput,
      let fn = js.objectForKeyedSubscript("compose"), !fn.isUndefined,
      let result = fn.call(withArguments:[String(before.suffix(32)),k])?.toString(), result != "undefined" {
    s = result
    while s.first == "~" { p.deleteBackward(); s.removeFirst() }
   }
   p.insertText(s)
   if !shift { return }
   shift = false
  }
  render()
 }
}
