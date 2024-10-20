import std.ast.*

main() {
    let ifTokens = quote(
    if (num > 0) {
        positiveCount++
        println("The num ${num} is positive number.")
    } else if (num < 0) {
        negativeCount++
        println("The num ${num} is negative number.")
    } else {
        zeroCount++
        println("The num  is zero.")
    }
    )

    //把Tokens转换为表达式
    var exprOpt = parseExpr(ifTokens) as IfExpr

    //判断表达式是否是条件表达式
    if (let Some(expr) <- exprOpt) {
        printIfExp(expr)
    }
}

//输出条件表达式的详细信息
func printIfExp(ifExpr: IfExpr): Unit {
    //获取条件表达式if分支中每一行的内容并输出
    for (item in ifExpr.ifBlock.nodes) {
        println(item.toTokens().toString())
    }

    var branchOpt: ?Expr = None

    try {
        branchOpt = ifExpr.elseExpr
    } catch (e: Exception) {
    }

    //判断是否有else分支，如果有就解构分支内容到branch变量中
    if (let Some(branch) <- branchOpt) {
        //branch是否是表达式

        let newExprOpt = branch as IfExpr
        if (let Some(newExpr) <- newExprOpt) {
            printIfExp(newExpr)
        } else {
            //如果不是条件表达式就直接输出内容
            println(branch.toTokens())
        }
    }
}
