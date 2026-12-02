# Day 008

[公式教材](https://www.hackingwithswift.com/100/swiftui/8)

- コード: `main.swift`
- 実行結果: `result.json`

## 学習メモ

わかったこと
初めてエラー処理を実装した。
エラー処理はまずenumでエラーの列挙型を作成する。
次にそのエラーがどんなところで実装されるのかをコードに書く。またこの時全ての定義されたエラーが書かれている必要はない。
その関数を実行し、もしもエラーが出たときはどんな処理をするのかを書くのがdo/try/catch文。
do{
 let result = try func()
 print(\(result))
}catch exError.exmample{
print("エラーが発生した")
}
こんな感じで翔


つまずき
