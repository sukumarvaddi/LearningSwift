import Figlet

// @main
struct FunctionAndClosures {
  static func main() {
    Figlet.say("Functions & Closures")
    print(greet("Sukumar", day: "Tuesday", todayLunchSpecial: "Tilapia Fish"))

    let statistics = calculateStatisticsScors(scores: [5, 3, 100, 3, 9])
    print("Min: \(statistics.min), Max: \(statistics.max), Sum: \(statistics.sum)")
    print("\(funcReturningAnotherFunc()(7))")

    func conditionFunction(score: Int) -> Bool {
      if score == 10 { return true }
      return false
    }

    print(
      "Function Taking another function result: \(functionTakingAnotherFunc(scores:[10,20,30,40], condition:conditionFunction))"
    )

    func greet(_ person: String, day: String, todayLunchSpecial lunchSpecial: String) -> String {
      return "Hello \(person), today is \(day). Today's lunch special is \(lunchSpecial)."
    }

    func calculateStatisticsScors(scores: [Int]) -> (min: Int, max: Int, sum: Int) {
      var min = scores[0]
      var max = scores[0]
      var sum = 0

      for score in scores {
        if score > max {
          max = score
        } else if score < min {
          min = score
        }
        sum += score
      }
      return (min, max, sum)
    }

    func funcReturningAnotherFunc() -> ((Int) -> Int) {

      func addOne(number: Int) -> Int {
        return number + 1
      }
      return addOne

    }

    func functionTakingAnotherFunc(scores: [Int], condition: (Int) -> Bool) -> Bool {

      for score in scores {
        if condition(score) { return true }
      }
      return false

    }

    let scores = [20, 19, 7, 12]



    let mappedValues: [Int] = scores.map({ (number: Int) -> Int in
      if number % 2 == 1 {
        return 0
      } else {
        return number
      }
    })
    print("Mapped Values: \(mappedValues)")

    // Single statement Closures
    print("Single Statement Closures:\(scores.map({ number in number * 2 }))")

    // Referring argument with numbers
    print("Referring argument with numbers: \(scores.map({  $0 * 3 }))")

  }
}
