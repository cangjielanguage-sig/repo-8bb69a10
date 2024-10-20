import std.ast.*

main() {
    //自增表达式
    var expr = parseExpr(quote(a++)) as IncOrDecExpr
    printExp(expr)

    //自减表达式
    expr = parseExpr(quote(a--)) as IncOrDecExpr
    printExp(expr)
}

func printExp(incOrDecExp: ?IncOrDecExpr) {
    //输出自增自减操作符的类型
    println(incOrDecExp.getOrThrow().op.kind)

    //输出表达式的字面量形式
    println(incOrDecExp.getOrThrow().expr.toTokens())
}
