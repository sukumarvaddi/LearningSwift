enum Rank: Int {
  case ace = 1
  case two, three, four, five, six, seven, eight, nine, ten
  case jack, queen, king

  func simpleDescription() -> String {
    switch self {
    case .ace:
      return "ace"
    case .jack:
      return "jack"
    case .queen:
      return "queen"
    case .king:
      return "king"
    default:
      return String(self.rawValue)
    }
  }

  func compare(other: Rank) -> String {
    if self.rawValue < other.rawValue {

      return "\(self.simpleDescription()) is less than \(other.simpleDescription())"
    } else if self.rawValue > other.rawValue {
      return "\(self.simpleDescription()) is greater than \(other.simpleDescription())"
    } else {
      return "\(self.simpleDescription()) is equal to \(other.simpleDescription())"
    }
  }

}

enum Suit: Int {
  case spades, hearts, diamonds, clubs

  func simpleDescription() -> String {
    switch self {
    case .spades:
      return "spades"
    case .hearts:
      return "hearts"
    case .diamonds:
      return "diamonds"
    case .clubs:
      return "clubs"
    }
  }

  func color() -> String {
    switch self {
    case .spades, .clubs:
      return "black"
    case .hearts, .diamonds:
      return "red"
    }
  }
}

enum ServerResponse {
  case result(String, String)
  case failure(String)
  case waiting(Suit)
  case none
}

struct Card {
  var rank: Rank
  var suit: Suit
  func simpleDescription() -> String {
    return "The \(rank.simpleDescription()) of \(suit.simpleDescription())"
  }
}

func getCards() -> [Card] {

  var cards: [Card] = []
  for rankValue in 1...13 {
    if let rank = Rank(rawValue: rankValue) {
      for suitValue in 0...3 {
        if let suit = Suit(rawValue: suitValue) {
          let card = Card(rank: rank, suit: suit)
          cards.append(card)
        }
      }
    }
  }
  return cards
}

@main
struct EnumsTester {
  static func main() {
    let ace = Rank.ace
    let king = Rank.king

    print("Ace raw value: \(ace.rawValue)")
    print("Ace description: \(ace.simpleDescription())")
    print("Comparison: \(ace.compare(other: king))")

    if let convertedRank = Rank(rawValue: 15) {
      print("Rank with raw value 15: \(convertedRank.simpleDescription())")
    } else {
      print("No rank found with raw value 15")
    }
    let hearts: Suit = .hearts
    print("Hearts description: \(hearts.simpleDescription())")
    print("Hearts color: \(hearts.color())")

    // let success = ServerResponse.result("6:00 am", "8:09 pm")
    // let failure = ServerResponse.failure("Out of cheese.")
    let wait = ServerResponse.waiting(.clubs)
    switch wait {
    case .result(let sunrise, let sunset):
      print("Sunrise is at \(sunrise) and sunset is at \(sunset).")
    case .failure(let message):
      print("Failure...  \(message)")
    case .waiting(let suit):
      print("Waiting...  \(String(suit.rawValue))")
    case .none:
      print("No response")
    }
  }
}

func anyCommonElements<T: Sequence, U: Sequence>(_ lhs: T, _ rhs: U) -> U.Element? where T.Element: Equatable, T.Element == U.Element {
  for lhsItem in lhs {
    for rhsItem in rhs {
      if lhsItem == rhsItem {
        return rhsItem
      }
    }
  }
  return nil
}