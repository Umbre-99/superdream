import Foundation

// Display only. Battle logic, art lookup and animation cues keep reading the
// cartridge's English captions; these helpers change the words put on screen.
enum French {
  /// The visible part of a battle caption. `message` is the whole printed text,
  /// with form feeds between pages, so that a line can be typed out in French.
  static func caption(_ shown: String, in message: String = "") -> String {
    guard !shown.isEmpty else { return shown }
    for page in message.components(separatedBy: "\u{c}") {
      let whole = flat(page)
      guard !whole.isEmpty, let french = sentence(whole) else { continue }
      if whole.hasPrefix(shown) {
        let count = (french.count * shown.count + whole.count - 1) / whole.count
        return String(french.prefix(count))
      }
      // The first line has scrolled away.
      if whole.hasSuffix(shown) { return french }
    }
    return sentence(flat(shown)) ?? shown
  }

  static func flat(_ text: String) -> String {
    text.replacingOccurrences(of: "\n", with: " ").replacingOccurrences(of: "'", with: "’")
      .trimmingCharacters(in: .whitespaces)
  }

  /// A Pokémon, a trainer or a move, keeping the capitals of its source.
  static func name(_ text: String) -> String {
    let key = text.lowercased()
    guard let french = names[key] ?? moves[key.filter { $0.isLetter }] else { return text }
    return text == text.uppercased() ? french.uppercased() : french
  }

  static func move(_ text: String) -> String {
    guard let french = moves[text.lowercased().filter { $0.isLetter }] else { return text }
    return text == text.uppercased() ? french.uppercased() : french
  }

  static func label(_ text: String) -> String {
    guard let french = labels[text.lowercased()] else { return text }
    return text == text.uppercased() && text.count > 1 ? french.uppercased() : french
  }

  /// A battler as it appears in a sentence, with its "Wild" or "Foe" prefix.
  private static func battler(_ text: String) -> String {
    if text.hasPrefix("Wild ") { return name(String(text.dropFirst(5))) + " sauvage" }
    if text.hasPrefix("Foe ") { return name(String(text.dropFirst(4))) + " ennemi" }
    return name(text)
  }

  private static func item(_ text: String) -> String {
    labels[text.lowercased()]?.uppercased() ?? move(text)
  }

  private enum Word { case battler, item, raw, stat }
  private struct Rule {
    let pattern: NSRegularExpression?
    let words: [Word]
    let french: String
    init(_ english: String, _ words: [Word], _ french: String) {
      pattern = try? NSRegularExpression(pattern: "^" + english + "$")
      self.words = words
      self.french = french
    }
  }

  private static func sentence(_ text: String) -> String? {
    let range = NSRange(text.startIndex..., in: text)
    for rule in rules {
      guard let match = rule.pattern?.firstMatch(in: text, range: range) else { continue }
      var result = rule.french
      for (index, word) in rule.words.enumerated() {
        guard let span = Range(match.range(at: index + 1), in: text) else { return nil }
        let value = String(text[span])
        let french: String
        switch word {
        case .battler: french = battler(value)
        case .item: french = item(value)
        case .stat: french = stats[value.lowercased()] ?? value
        case .raw: french = value
        }
        result = result.replacingOccurrences(of: "$\(index + 1)", with: french)
      }
      return result
    }
    return nil
  }

  private static let rules: [Rule] = [
    // Openings and switches
    Rule("Wild (.+) appeared!", [.battler], "Un $1 sauvage apparaît !"),
    Rule("(.+) would like to battle!", [.battler], "$1 veut se battre !"),
    Rule("(.+) sent out (.+)!", [.battler, .battler], "$1 envoie $2 !"),
    Rule("Go! (.+)!", [.battler], "$1 ! Go !"),
    Rule("Do it! (.+)!", [.battler], "$1 ! À toi !"),
    Rule("Go for it, (.+)!", [.battler], "Vas-y, $1 !"),
    Rule("Your foe’s weak! Get ’em, (.+)!", [.battler], "L’ennemi faiblit ! Fonce, $1 !"),
    Rule("(.+), that’s enough! Come back!", [.battler], "$1, ça suffit ! Reviens !"),
    Rule("(.+), come back!", [.battler], "$1, reviens !"),
    Rule("(.+), OK! Come back!", [.battler], "$1, c’est bon ! Reviens !"),
    Rule("(.+), good! Come back!", [.battler], "$1, bien joué ! Reviens !"),
    Rule("What will (.+) do\\?", [.battler], "Que doit faire $1 ?"),
    Rule("(.+) is about to use (.+)\\. Will (.+) change POK[éÉ]?MON\\?",
         [.battler, .battler, .raw], "$1 va envoyer $2. Changer de POKéMON ?"),
    Rule("Will (.+) change POK[éÉ]?MON\\?", [.raw], "Changer de POKéMON ?"),
    Rule("Use next POK[éÉ]?MON\\?", [], "Utiliser le POKéMON suivant ?"),
    // Blows. Keep these ahead of the general "used" rule.
    Rule("(.+) used (.+)!", [.battler, .item], "$1 utilise $2 !"),
    Rule("(.+)’s attack missed!", [.battler], "$1 rate son attaque !"),
    Rule("(.+) avoided the attack!", [.battler], "$1 évite l’attaque !"),
    Rule("(.+) evaded the attack!", [.battler], "$1 esquive l’attaque !"),
    Rule("A critical hit!", [], "Coup critique !"),
    Rule("Critical hit!?", [], "Coup critique !"),
    Rule("It’s super effective!", [], "C’est super efficace !"),
    Rule("It’s not very effective…", [], "Ce n’est pas très efficace…"),
    Rule("It doesn’t affect (.+)…", [.battler], "Ça n’a aucun effet sur $1…"),
    Rule("(.+) is unaffected!", [.battler], "$1 n’est pas affecté !"),
    Rule("But it failed!", [], "Mais ça échoue !"),
    Rule("But nothing happened!", [], "Mais rien ne se passe !"),
    Rule("Hit (.+) time\\(s\\)!", [.raw], "Touché $1 fois !"),
    Rule("(.+) flinched!", [.battler], "$1 a peur et n’attaque pas !"),
    Rule("(.+) fainted!", [.battler], "$1 est K.O. !"),
    Rule("(.+) is hit with recoil!", [.battler], "$1 est blessé par le contrecoup !"),
    // Stats
    Rule("(.+)’s ([A-Z. ]+|accuracy|evasiveness) sharply rose!", [.battler, .stat], "$1 : $2 augmente beaucoup !"),
    Rule("(.+)’s ([A-Z. ]+|accuracy|evasiveness) rose!", [.battler, .stat], "$1 : $2 augmente !"),
    Rule("(.+)’s ([A-Z. ]+|accuracy|evasiveness) harshly fell!", [.battler, .stat], "$1 : $2 baisse beaucoup !"),
    Rule("(.+)’s ([A-Z. ]+|accuracy|evasiveness) fell!", [.battler, .stat], "$1 : $2 baisse !"),
    Rule("(.+)’s stats won’t go any higher!", [.battler], "Les stats de $1 sont au maximum !"),
    Rule("(.+)’s stats won’t go any lower!", [.battler], "Les stats de $1 sont au minimum !"),
    // Conditions
    Rule("(.+) was poisoned!", [.battler], "$1 est empoisonné !"),
    Rule("(.+) is hurt by poison!", [.battler], "$1 souffre du poison !"),
    Rule("(.+) was burned!", [.battler], "$1 est brûlé !"),
    Rule("(.+) is hurt by its burn!", [.battler], "$1 souffre de sa brûlure !"),
    Rule("(.+) is paralyzed! It may be unable to move!", [.battler], "$1 est paralysé ! Il pourra rester bloqué !"),
    Rule("(.+) is paralyzed! It can’t move!", [.battler], "$1 est paralysé ! Il ne peut pas attaquer !"),
    Rule("(.+) fell asleep!", [.battler], "$1 s’endort !"),
    Rule("(.+) is fast asleep\\.", [.battler], "$1 dort profondément."),
    Rule("(.+) woke up!", [.battler], "$1 se réveille !"),
    Rule("(.+) became confused!", [.battler], "$1 devient confus !"),
    Rule("(.+) is confused!", [.battler], "$1 est confus !"),
    Rule("It hurt itself in its confusion!", [], "Il se blesse dans sa confusion !"),
    Rule("(.+) snapped out of confusion!", [.battler], "$1 n’est plus confus !"),
    Rule("(.+) was seeded!", [.battler], "$1 est infecté !"),
    // Experience and the end of a battle
    Rule("(.+) gained a boosted (\\d+) EXP\\. Points!", [.battler, .raw], "$1 gagne $2 points EXP. en bonus !"),
    Rule("(.+) gained (\\d+) EXP\\. Points!", [.battler, .raw], "$1 gagne $2 points EXP. !"),
    Rule("(.+) grew to LV\\. ?(\\d+)!", [.battler, .raw], "$1 monte au N. $2 !"),
    Rule("(.+) learned (.+)!", [.battler, .item], "$1 apprend $2 !"),
    Rule("Got away safely!", [], "Tu prends la fuite !"),
    Rule("Can’t escape!", [], "Impossible de fuir !"),
    Rule("No! There’s no running from a TRAINER battle!", [], "Non ! On ne fuit pas un combat de DRESSEURS !"),
    Rule("Player defeated (.+)!", [.battler], "Tu as battu $1 !"),
    Rule("(.+) got (.+) for winning!", [.raw, .raw], "$1 remporte $2 !"),
    Rule("(.+) is out of usable POK[éÉ]?MON!", [.raw], "$1 n’a plus de POKéMON en forme !"),
    Rule("(.+) whited out!", [.raw], "$1 perd connaissance !"),
    // Capture
    Rule("Oh, no! The POK[éÉ]?MON broke free!", [], "Oh, non ! Le POKéMON s’est libéré !"),
    Rule("Aww! It appeared to be caught!", [], "Zut ! On aurait dit qu’il était pris !"),
    Rule("Aargh! Almost had it!", [], "Aaah ! Presque !"),
    Rule("Shoot! It was so close, too!", [], "Mince ! C’était moins une !"),
    Rule("Gotcha! (.+) was caught!", [.battler], "Et hop ! $1 est attrapé !"),
    Rule("(.+)’s data was added to the POK[éÉ]?DEX\\.", [.battler], "$1 est ajouté au POKéDEX."),
    Rule("Give a nickname to the captured (.+)\\?", [.battler], "Donner un surnom à $1 ?"),
  ]

  private static let stats = [
    "attack": "Attaque", "defense": "Défense", "speed": "Vitesse", "sp. atk": "Atq. Spé.",
    "sp. def": "Déf. Spé.", "accuracy": "précision", "evasiveness": "esquive",
  ]

  private static let labels = [
    "fight": "Attaque", "bag": "Sac", "pokémon": "Pokémon", "run": "Fuite", "yes": "Oui", "no": "Non",
    "continue": "Continuer", "cancel": "Retour", "close": "Fermer", "use": "Utiliser", "items": "Objets",
    "poké balls": "Poké Balls", "back": "Retour", "boy": "Garçon", "girl": "Fille",
    "press start": "Appuie sur Start", "new game": "Nouvelle partie", "save": "Sauver",
    "option": "Options", "exit": "Quitter", "confirm": "Valider", "now": "Maintenant",
    "turn the hands": "Tourne les aiguilles", "setting hands…": "Réglage…", "bedroom clock": "Horloge",
    "auto move": "Auto", "potion": "Potion", "antidote": "Antidote", "poké ball": "Poké Ball",
  ]

  // Species and rivals met up to the first towns.
  private static let names = [
    "treecko": "Arcko", "grovyle": "Massko", "torchic": "Poussifeu", "combusken": "Galifeu",
    "mudkip": "Gobou", "marshtomp": "Flobio", "poochyena": "Medhyèna", "mightyena": "Grahyèna",
    "zigzagoon": "Zigzaton", "linoone": "Linéon", "wurmple": "Chenipotte", "silcoon": "Armulys",
    "beautifly": "Charmillon", "cascoon": "Blindalys", "dustox": "Papinox", "lotad": "Nénupiot",
    "lombre": "Lombre", "seedot": "Grainipiot", "nuzleaf": "Pifeuil", "taillow": "Nirondelle",
    "swellow": "Hélédelle", "wingull": "Goélise", "pelipper": "Bekipan", "ralts": "Tarsal",
    "kirlia": "Kirlia", "surskit": "Arakdo", "shroomish": "Balignon", "slakoth": "Parecool",
    "nincada": "Ningale", "whismur": "Chuchmur", "makuhita": "Makuhita", "azurill": "Azurill",
    "marill": "Marill", "magikarp": "Magicarpe", "geodude": "Racaillou", "nosepass": "Tarinor",
    "zubat": "Nosferapti", "abra": "Abra", "skitty": "Skitty",
    "may": "Flora", "brendan": "Brice", "youngster": "Gamin", "lass": "Fillette",
  ]

  // The moves those Pokémon know early on. Keys have no spaces.
  private static let moves = [
    "pound": "Écras’Face", "leer": "Groz’Yeux", "absorb": "Vol-Vie", "quickattack": "Vive-Attaque",
    "scratch": "Griffe", "growl": "Rugissement", "focusenergy": "Puissance", "ember": "Flammèche",
    "peck": "Picpic", "tackle": "Charge", "mudslap": "Coud’Boue", "watergun": "Pistolet à O",
    "bide": "Patience", "howl": "Grondement", "sandattack": "Jet de Sable", "bite": "Morsure",
    "tailwhip": "Mimi-Queue", "headbutt": "Coup d’Boule", "stringshot": "Sécrétion",
    "poisonsting": "Dard-Venin", "harden": "Armure", "astonish": "Étonnement", "growth": "Croissance",
    "naturepower": "Force-Nature", "gust": "Tornade", "wingattack": "Cru-Aile", "supersonic": "Ultrason",
    "confusion": "Choc Mental", "doubleteam": "Reflet", "teleport": "Téléport", "bubble": "Écume",
    "stunspore": "Para-Spore", "leechseed": "Vampigraine", "yawn": "Bâillement", "encore": "Encore",
    "slackoff": "Paresse", "leechlife": "Vampirisme", "uproar": "Brouhaha", "splash": "Trempette",
    "defensecurl": "Boul’Armure", "rockthrow": "Jet-Pierres", "struggle": "Lutte", "pursuit": "Poursuite",
    "sing": "Berceuse", "foresight": "Clairvoyance", "armthrust": "Cogne", "razorleaf": "Tranch’Herbe",
    "vinewhip": "Fouet Lianes",
  ]
}
