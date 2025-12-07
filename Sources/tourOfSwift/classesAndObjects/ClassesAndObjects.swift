class Shape {
  var numberOfSides = 0
  let name: String
  func simpleDescription() -> String {
    return "A shape with \(numberOfSides) sides."
  }
  init(name: String) {
    self.name = name
  }
  func addSides(_ sides: Int) {
    numberOfSides += sides
  }
  // static func main() {
  //   let shape = Shape(name: "myShape")
  //   shape.addSides(7)
  //   shape.numberOfSides += 1
  //   print("Shape Name: \(shape.name)")
  //   print("Number of sides: \(shape.numberOfSides)")
  //   print(shape.simpleDescription())
  // }
}

class NamedShape: Shape {
  override func simpleDescription() -> String {
    return "A shape named \(name) with \(numberOfSides) sides."
  }

  init(name: String, sides: Int) {
    super.init(name: name)
    numberOfSides = sides
  }
  static func main() {
    let namedShape = NamedShape(name: "myNamedShape", sides: 10)
    print(namedShape.simpleDescription())
  }
}
