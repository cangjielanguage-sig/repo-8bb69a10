import std.ast.*

main() {
    //加法
    var expr = parseExpr((quote(1 + 2))) as BinaryExpr
    printExp(expr)

    //取模
    expr = parseExpr(quote(a % b)) as BinaryExpr
    printExp(expr)

    //按位左移
    expr = parseExpr(quote(a << b)) as BinaryExpr
    printExp(expr)

    //大于
    expr = parseExpr(quote(a > b)) as BinaryExpr
    printExp(expr)

    //判不等
    expr = parseExpr(quote(a != b)) as BinaryExpr
    printExp(expr)

    //按位与
    expr = parseExpr(quote(a & b)) as BinaryExpr
    printExp(expr)

    //逻辑或
    expr = parseExpr(quote(a || b)) as BinaryExpr
    printExp(expr)

    //合并操作符
    expr = parseExpr(quote(a ?? b)) as BinaryExpr
    printExp(expr)

    //管道操作符
    expr = parseExpr(quote(funcA |> funcB)) as BinaryExpr
    printExp(expr)

    //复合操作符
    expr = parseExpr(quote(funcA ~> funcB)) as BinaryExpr
    printExp(expr)

}

func printExp(binaryExp: ?BinaryExpr) {
    //输出二元操作符的类型
    println(binaryExp.getOrThrow().op.kind)

    //输出左表达式的字面量形式
    println(binaryExp.getOrThrow().leftExpr.toTokens())

    //输出右表达式的字面量形式
    println(binaryExp.getOrThrow().rightExpr.toTokens())

    //输出空行
    println()
}
