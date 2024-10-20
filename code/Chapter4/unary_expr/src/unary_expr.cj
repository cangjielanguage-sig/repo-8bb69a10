import std.ast.*

main() {
    //取非一元表达式
    var expr = parseExpr(quote(!a)) as UnaryExpr
    printExp(expr)

    //一元负号表达式
    expr = parseExpr(quote(-(a+b))) as UnaryExpr
    printExp(expr)
}

func printExp(unaryExp: ?UnaryExpr) {
    //输出一元操作符的类型
    println(unaryExp.getOrThrow().op.kind)

    //输出表达式的字面量形式
    println(unaryExp.getOrThrow().expr.toTokens())
}
