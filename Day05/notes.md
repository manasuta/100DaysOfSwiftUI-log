# Day 05 振り返り
## 学んだこと
- IntとDoubleを組み合わせたい場合は明示的に型変換する
  ```swift
  let c = a + Int(b)   // 切り捨て
  let c = Double(a) + b
  ```
- `Int(b)`のような変換は切り捨てになるため、四捨五入したい場合は`.rounded()`を使ってから変換する
  ```swift
  let value = 3.5555
  let rounded = Int(value.rounded())   // 4
  ```

## つまずいた点・理解が曖昧な点
- 「切り捨てされる」という挙動を知らずに使うと意図しない結果になりそうなので要注意ポイントとして記録
