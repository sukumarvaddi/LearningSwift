import Figlet

// @main
struct ControlFlow {
  static func main() {

    let individualScores = [75, 43, 103, 87, 12]
    var teamScore = 0
    for score in individualScores {
      if score > 50 {
        teamScore += 3
      } else {
        teamScore += 1
      }

      let scoreDecoration = if score > 50 { "high" } else { "low" }
      print("Score: \(score), which is a \(scoreDecoration) score.")
      print("Score from function: \(getDecoration(score: score)) ")
    }
    understandOptional()
    understandSwitch()
    iterateOverDictionary()
    experimentWithWhileAndRepeat()

    func getDecoration(score: Int) -> String {
      // return if score > 50 { "high" } else { "low" }
      let decoration =
        switch score {
        case 0..<50: "low"

        default: "high"

        }
      return decoration
    }

    func understandOptional() {
      let optionalName: String? = "Apple Seed"
      var greeting = "Hello!"
      if let name = optionalName {
        greeting = "Hello, \(name)"
      } else {
        greeting = "Hello, Guest"
      }
      print(greeting)
    }

    func understandSwitch() {
      let vegetable = "red pepper"
      switch vegetable {
      case "celery":
        print("Add some raisins and make ants on a log.")
      case "cucumber", "watercress":
        print("That would make a good tea sandwich.")
      case let x where x.hasSuffix("pepper"):
        print("Is it a spicy \(x)?")
      default:
        print("Everything tastes good in soup.")
      }
    }

    func iterateOverDictionary() {
      let interestingNumbers = [
        "Prime": [2, 3, 5, 7, 11, 13],
        "Fibonacci": [1, 1, 2, 3, 5, 8],
        "Square": [1, 4, 9, 16, 25],
      ]
      var largest = 0
      var largestType = ""
      for (type, numbers) in interestingNumbers {
        for number in numbers {
          if number > largest {
            largest = number
            largestType = type
          }
        }
      }
      print("\(largest) number is of type \(largestType) ")
    }

    func experimentWithWhileAndRepeat() {
      var n = 2
      while n < 0 {
        n *= 2
      }
      print("While loop result: \(n)")

      var m = 2
      repeat {
        m *= 2
      } while m < 0
      print("Repeat-while loop result: \(m)")
    }

  }
}
