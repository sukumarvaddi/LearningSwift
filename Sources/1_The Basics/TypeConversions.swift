
let anInt8: Int8 = 42
let anInt16: Int16 = 1

let anotherInt8 = anInt8 + Int8(anInt16) // If anInt16 is not converted, this line will not compile

let anotherInt16 = Int16(anInt8) + anInt16 // If anInt8 is not converted, this line will not compile


// Integer and Floating-Point Conversion
let three = 3
let pointOneFourOneFiveNine = 0.14159
let pi = Double(three) + pointOneFourOneFiveNine // If three is not converted, this line will not compile

let integerPi = Int(pi) // If pi is not converted, this line will not compile. Floating points are always truncated when converted to integers. 