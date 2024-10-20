import std.ast.*

main() {
    let addToken = Token(TokenKind.ADD)
    let idToken = Token(TokenKind.IDENTIFIER, "cangjie")

    addToken.dump()
    idToken.dump()
}
