import std.ast.*

main() {
    //表示类名称的令牌
    let tokenName = Token(TokenKind.IDENTIFIER, "pos")

    //使用插值表达式创建表示类的Tokens
    let tokens = quote(class $tokenName {
        $tokenName(let x: Int64, let y: Int64) {}
    }
    )

    //输出每一个令牌，如果令牌是换行就输出换行
    for (token in tokens) {
        if (token.kind == TokenKind.NL) {
            println()
        } else {
            print(token.value)
            print(" ")
        }
    }
}
