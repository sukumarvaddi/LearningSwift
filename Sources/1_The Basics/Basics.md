# The Basics

## Constants and Variables

### Types

1. `Int`
2. `Double`
3. `Bool`
4. `String`
5. Collection types such as `Array`, `Set` and `Dictionary`
6. Advanced types such as `tuples1`
7. Handles absence of values using optional types. Optionals say either "There is a value X" or "There is not a value at all"

Swift performs most of its safety checks while building your code, and in some cases perform additional checks while your code is running.

### Declaring Constants and Variables

Declare constants with `let` keyword and variables with `var` keyword.

## Integers

8 bits unsized integer : `UInt8`
32 bits signed integer is of  type `Int32`
When you do not need to specify exact integer size you can just use `Int`
Although integers do not have fractional parts, you can use integers to represent quantities with fractions by counting a fractional part. For example, you can represent $1.23 in an integer by storing 123 in an integer that counts cents.  This approach is known as `fixed-point-math` because the decimal point is at a fixed position in the number. In the example above, the number 123 is understood to have a decimal point before the last two digits.

### Integer Bounds
`let minValue = UInt8.min // 0`
`let maxValue = Unit8.max // 255`

In most cases you do not need to pick a specific size of integer to use in your code.  Swift provides an additional integer type `Int` which has same size as the current platform's native word size.

### Uint

Use Uint type only when you specifically need it with the same size of the platform's native word size.



### Floating-Point Numbers:
Swift provides a variety of floating  point types that support different sizes of numbers. If you do not need to specify a specific size, use `Double`. Otherwise use the type that includes the needed size in its name such as `FLoat16` or `Float80`. 

`Float` uses 32 bit  where as `Double` uses 64 bits. You can also write these types as `Float32`  or `Float64`.  Some floating types are supported only by certain platforms, but `Float` and `Double` are available on all platforms.

Floating point math rounds results to be nearest representable number. For eg. when storing the number 10,000 as a `Float`, the next larges number you can represent is `10,000.001`. Values between these two numbers round to one or the other. The space between numbers is also variable; There are larger spaces between larger number than between small numbers.

Floating point number have values for negative zero, Infinity  and negative Infinity, which represent overflow and underflow in calculations. They also have included `NaN`, Not a Number, to represent an invalid or undefined result such as dividing by zero. This behavior is different from integers, which stop the program if they cannot represent the result.

## Type Safety and Type Inference

Every Value in a swift program has a type. Every place you store a value. You might write the type annotation or swift might infer the type from an initial value. When building code, swift checks the code for type safety and flags any mismatched types as errors.

If you do not specify the type of value you need, swift uses type inference to work out the appropriate type. Because of type inference, Swift requires far fewere type declarations than languages such as C or Objective-C. 

Type inference is particularly useful when you declare a constant or variable with an initial value.

Swift always chooses `Double` when inferring the type of floating-point numbers.

If you combine integer and floating-point literals in an expression, a type of `Double` will be inferred from the context:

`let anotherPI = 3 + 0.14159  // anotherPi is also inferred to be of type Double`
The literal value of 3 has no explicit type in and of itself, and so an appropriate output type of `Double` is inferred from the presence of floating-point as part of the addition.

## Numeric Literals

Integer literals can be written as 

1 A *decimal* number with no prefix
2 A *binary* number with 0b prefix
3 An *Octal* number with 0o prefix
4 A *hexadecimal* number with 0x prefix

Numeric literals can contain extra formatting to make them easier to read. Both integers and floats can be padded with extra zeros and can contain underscores to help with readability. Nothing of this sort affects the underlying value of the literal.

`let paddedDouble = 000123.456`
`let oneMillion = 1_000_000`

## Numeric Type Conversion

Use `Int` for all general purpose integer constants and variables even if they are known to be non negative. Using this default integer means that constants and variables declared in your code immediately interoperate in your code and will match any inferred types for integer literal values.

Use other integer types only when they are specifically needed for the task at hand. The situations when you use explicit type are when the explicitly sized data comes from an external source or for performance, memory usage or other necessary optimizations. Using explicitly sized types in these situations helps to catch any accidental value overflows and implicitly documents  the nature of the data being used. 

### Integer conversion:

Trying to  store a value greater than 127 in a `Int8` constant or variable results in error. When you want to store a value of variable or constant declared  as `Int16` in `Int8`, you should explicitly cast it to `Int8` and the value should should be with in the range supported by `Int8` and vice versa. Check the examples in the source code *TypeConversions.swift*.


## Type Aliases

Type Aliases define an alternative name for an existing type. You define type alias with the `typealias` keyword.

`typealias AudioSample = UInt16`

Once you define a type alias, you can use it as mentioned in the below example:

`const maxAmplitudeFound = AudioSample.min`

## Booleans

`true` and `false` are the only boolean values in swift.  Swift prevents non boolean values from being substituted for `Bool`.

## Tuples

Tuples group multiple values into a single compound value. The values in the tuple can be of any type and do not have to be of the same type as each other. 

`let http404Error = (404, "Not Found")`. This is a tuple of type `(int, String)`

You can create tuples from any permutation of types, and they can contain as many different types as you like.

You can decompose a tuple's contents into separate constants or variables, which you then access as usual:
`let(statusCode, statusMessage) = http404Error`

If you need only some of the tuple's values, ignore parts of the tuple with an `_` when you decompose the tuple:
`let(justTheStatusCode, _) = http404Error`

Access the individual element values in a tuple using index numbers starting at zero:
`print("The status code is \(http404Error.0)")`
`print("The status message is \(http404Error.1)")`

You can name the individual elements in the tuple when the tuple is defined
`let http200Status=(statusCode:200, description: "OK")`

If you name the elements in the tuple, you can use the names to access the values of these elements
`print("The status code is \(http200Status.statusCode)")`
`print("The Status message is \(http200Status.message)")`

Tuples are particularly useful as the return values of the functions.

Tuples are useful for simple groups of related values. They are not suited to the creating of complex data structures. If your data structure is likely to be more complex, model it as a class or structure.
