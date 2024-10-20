import std.ast.*

main() {
    let returnLog = "println(\"result:\${(result as ToString).getOrThrow()}\")"
    let resultTokens = quote(
        if (result is ToString) {
            $returnLog
        }

        return result
    )

    //输出生成的代码，为易于查看，这里做了换行和空格的输出处理
    for (token in resultTokens) {
        if (token.kind == TokenKind.NL) {
            println()
        } else {
            print(token.value.toString() + " ")
        }
    }
}
