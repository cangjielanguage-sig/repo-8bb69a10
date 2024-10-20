import std.ast.*

main() {
    //字符字面量表达式
    var expr = parseExpr(quote('a')) as LitConstExpr
    printExp(expr)

    //整形字面量表达式
    expr = parseExpr(quote(1)) as LitConstExpr
    printExp(expr)

    //字符串字面量表达式
    expr = parseExpr(quote("cangjie")) as LitConstExpr
    printExp(expr)

    //浮点字面量表达式
    expr = parseExpr(quote(2.2)) as LitConstExpr
    printExp(expr)

    //布尔字面量表达式
    expr = parseExpr(quote(true)) as LitConstExpr
    printExp(expr)

    //Unit字面量表达式
    expr = parseExpr(quote(())) as LitConstExpr
    printExp(expr)

    //字符字节字面量表达式
    expr = parseExpr(quote(b'x')) as LitConstExpr
    printExp(expr)
}

func printExp(litExp: ?LitConstExpr) {

    //输出字面量的值
    println(litExp.getOrThrow().literal.value)

    //输出字面量的类型
    println(litExp.getOrThrow().literal.kind.toString())
}
