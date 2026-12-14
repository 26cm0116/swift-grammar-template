// week04: 構造体とクラス
// このプログラムは、名前と点数のような「いくつかの値」を1つにまとめて扱う書き方を練習します。
//
// 使い方
//   1. week04 のプロジェクト Swift_week04 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - ここから下に、授業で打つコードを足していきます

let record = (name: "電子太郎", score: 82) // ダブルの宣言
print(record.name)
print(record.score)

let record2 = (name: "電子花子", scor: 55)
print(record2.scor)


// STEP 2：形を決める
struct Student {
    var name: String
    var score: Int
}

// 今日の着地点（確認テストは再来週(12/21)）
// STEP3:
let taro = Student(name:"電子太郎", score: 82)
print("\(taro.name)は \(taro.score) 点です")


// STEP4 :
let students = [
    Student(name:"山田一郎", score: 91),
    Student(name:"電子花子", score: 55),
]
// students は何型(型が調べたい時)
print(type(of: students))

for student in students {
    print("\(student.name)は \(student.score) 点です")
}

// 練習1
struct Subject {
    var titile: String
    var hours: Int
}
let grammar = Subject(titile: "Swift", hours: 120)
print(grammar.titile)

// 練習2
struct Item {
    var name: String
    var price: Int
}
let pen = Item(name: "ボールペン", price: 120)
print("\(pen.name)は \(pen.price) 円です")   // ボールペンは 120 円です

// 練習3:
struct Book {
    var title: String
    var pages: Int
}
let book = Book(title: "Swift入門", pages: 320)
print("\(book.title)は \(book.pages) ページです。")   


let scoreOf: [String: Int] = [
    "山田一郎": 91,
    // 以下4人分は省略しても動く
    ]

func describe(name: String) -> String {
    guard let score = scoreOf[name] else {
        return "\(name)は名簿にありません"
    }
    return "\(name)は \(score) 点です"
}
print(describe(name: "山田一郎"))   // 山田一郎は 91 点です


// STEP1:
struct Drink {
    var name: String
    var price: Int
}
var tea = Drink(name: "お茶", price: 150)
tea.price = 120
print(tea.price)   // 120


// STEP2:
let coffee = Drink(name: "コーヒー", price: 200)
var iceCoffee = coffee
iceCoffee.name = "アイスコーヒー"
print(coffee.name)   // コーヒー
print(iceCoffee.name)   // アイスコーヒー


// STEP3:
class Card {
    var name: String
    var score: Int
    init(name: String, score: Int) {
        self.name = name
        self.score = score
    }
}


// STEP 4：今日の着地点
let card = Card(name:"電子太郎", score: 82)
print("\(card.name)は \(card.score) 点です")



// 12/14
let sameCard = card
sameCard.score = 90
print(card.score)   // 90




class Room {
    var name: String
    var seats: Int
    init(name: String, seats: Int) {
        self.name = name
        self.seats = seats
    }
}
let room = Room(name: "301教室", seats: 40)
let sameRoom = room
sameRoom.seats = 42
print(room.seats)   // 42



// 12/14 練習4
class Club {
    var name: String
    var members: Int
    init(name: String, members: Int) {
        self.name = name
        self.members = members
    }
}
let club = Club(name: "軽音部", members: 12)
print("\(club.name)は \(club.members) 人です")   // 軽音部は 12 人です
