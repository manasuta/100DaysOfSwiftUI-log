import UIKit

//演習
//let sayHello = {
//    print("Hi there!")
//}

let sayHello = {(name: String) -> String in "Hi \(name)!"}

func greetUser(){
    print("Hi there!")
}
var greetCopy: () -> Void = greetUser
 
func getUserdata(for id: Int) -> String{
    if id == 1989 {
        return "Taylor Swift"
    }else {
        return "Anonymous"
    }
}

let data: (Int) -> String = getUserdata
let user = data(1989)
print(user)

//let names = ["Charlie", "Tom", "Alexander", "Bob"]
//
//let result = names.sorted{
//    $0.count < $1.count
//}
//print(result)


//let numbers = [5, 8, 2, 9, 1]
//
//let result = numbers.sorted{ a, b in
//    return a > b
//}
//
//print(result)

let luckyNumbers = [7, 4, 38, 21, 16, 15, 12, 33, 31, 49]

let result = luckyNumbers.filter{$0 % 2 != 0}
                         .sorted{$0 < $1}
                         .map{"\($0) is a lucky number"}

for num in result{
    print(num)
}

//sortedの理解
var numbers = [5, 2, 8, 1]

for m in numbers{
    if numbers[0] > numbers[1]{
        let a = numbers[1]
        numbers[1] = numbers[0]
        numbers[0] = a
    }
}
print(numbers)
