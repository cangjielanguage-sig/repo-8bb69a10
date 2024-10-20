import std.ast.*

main() {
    let tokens = quote(
    class pos {
        pos(let x: Int64, let y: Int64) {}
    }
    )

    for (token in tokens) {
        token.dump()
    }
}