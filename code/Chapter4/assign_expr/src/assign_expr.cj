import std.ast.*

main() {
    //赋值
    var expr = parseExpr((quote(a = 1))) as AssignExpr
    printExp(expr)

    //复合赋值
    expr = parseExpr(quote(a+=b)) as AssignExpr
    printExp(expr)

    //复合赋值
    expr = parseExpr(quote(a>>=2)) as AssignExpr
    printExp(expr)
}

func printExp(assignExpr: ?AssignExpr) {
    //输出左值表达式的字面量形式
    println(assignExpr.getOrThrow().leftExpr.toTokens())

    //输出右表达式的字面量形式
    println(assignExpr.getOrThrow().rightExpr.toTokens())

    //输出空行
    println()
}
