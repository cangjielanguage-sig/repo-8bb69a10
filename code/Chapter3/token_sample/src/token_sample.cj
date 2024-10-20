import std.ast.*

main() {
    //创建表示加号的令牌
    let addToken = Token(TokenKind.ADD)

    //创建名称为cangjie的标识符
    let idToken = Token(TokenKind.IDENTIFIER, "cangjie")

    println(addToken.value)
    println(idToken.value)
}