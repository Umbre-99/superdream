// Compiled with French.swift on the build machine. Runs without a cartridge.
import Foundation

var failures = 0
func expect(_ got: String, _ want: String) {
  if got != want { print("expected \(want)\n     got \(got)"); failures += 1 }
}
expect(French.caption("Wild POOCHYENA appeared!"), "Un MEDHYÈNA sauvage apparaît !")
expect(French.caption("Foe ZIGZAGOON used GROWL!"), "ZIGZATON ennemi utilise RUGISSEMENT !")
expect(French.caption("TREECKO’s ATTACK fell!"), "ARCKO : Attaque baisse !")
expect(French.caption("TREECKO gained 12 EXP. Points!", in: "TREECKO gained\n12 EXP. Points!"), "ARCKO gagne 12 points EXP. !")
expect(French.caption("LEO used POKé BALL!"), "LEO utilise POKÉ BALL !")
expect(French.caption("What will TREECKO do?"), "Que doit faire ARCKO ?")
expect(French.caption("Something unknown."), "Something unknown.")
expect(French.caption(""), "")
// Typing out a message never goes backwards and ends on the full sentence.
let message = "Go! TREECKO!", whole = French.caption(message, in: message)
var last = 0
for n in 1...message.count {
  let part = French.caption(String(message.prefix(n)), in: message)
  if !whole.hasPrefix(part) || part.count < last { print("bad step \(n): \(part)"); failures += 1 }
  last = part.count
}
expect(whole, "ARCKO ! Go !")
expect(French.label("YES"), "OUI")
expect(French.name("Torchic"), "Poussifeu")
expect(French.move("quick attack"), "Vive-Attaque")
print(failures == 0 ? "French display: OK" : "French display: \(failures) failures")
exit(failures == 0 ? 0 : 1)
