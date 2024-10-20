import std.ast.*

main() {
    //标识符a
    let tokenA = Token(TokenKind.IDENTIFIER, "a")

    //构造tokensExp对象
    var tokensExp = Tokens([tokenA])

    //tokens对象加上token对象
    tokensExp = tokensExp + Token(TokenKind.ADD)

    //构造tokens对象
    let tokens = Tokens([Token(TokenKind.IDENTIFIER, "b")])

    //两个Tokens对象相加
    tokensExp = tokensExp + tokens

    //打印tokensExp中第二个Token字面量
    println(tokensExp[1].value)

    //打印tokensExp字符串表示形式
    println(tokensExp.toString())
}