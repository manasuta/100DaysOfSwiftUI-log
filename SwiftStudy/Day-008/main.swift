// 演習
import UIKit

func printTimesTables(for number: Int, end: Int = 12){
    for i in 1...end{
    print("\(i) x \(number) = \(i * number)")
    }
}

printTimesTables(for: 5, end: 20)
printTimesTables(for: 8)

var characters = ["A", "B", "C", "D", "E"]
print(characters.count)
characters.removeAll()
print(characters.count)

characters.removeAll(keepingCapacity: true)

func findDirections(from: String, to: String, route: String = "fastest", avoidHighways: Bool = false){
}

findDirections(from: "London", to: "Glasgow")
findDirections(from: "London", to: "Glasgow", route: "scenic")
findDirections(from: "London", to: "Glasgow", route: "scenic", avoidHighways: true)

enum PasswordError: Error {
    case short, obvious
}

func checkPassword(_ password: String) throws -> String {
    if password.count < 5{
        throw PasswordError.short
    }
    
    if password == "12345"{
        throw PasswordError.obvious
    }
    
    if password.count < 8 {
        return "OK"
    }else if password.count < 10{
        return "Good"
    } else {
        return "Excellent"
    }
}

let string = "12345"

do {
    let result = try checkPassword(string)
    print("Password rating: \(result)")
} catch PasswordError.short {
    print("Please use a longer password.")
} catch PasswordError.obvious {
    print("I have the same combination on my luggage!")
} catch {
    print("There was an error.")
}


//checkPoint4
import UIKit

enum SqrtError: Error {
    case outOfRange
    case noSqrtedNum
}

func sqrtSelf(num: Int) throws -> Int {

    if num < 1 || num > 10000 {
        throw SqrtError.outOfRange
    }

    for i in 1...100 {
        if i * i == num {
            return i
        }
    }

    throw SqrtError.noSqrtedNum
}

do {
    let result = try sqrtSelf(num: 25)
    print("平方根は\(result)です。")
} catch SqrtError.noSqrtedNum {
    print("平方根はありません。")
} catch SqrtError.outOfRange {
    print("範囲外の数字です。")
}

