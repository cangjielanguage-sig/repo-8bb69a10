import std.ast.*

main() {
    //带看护条件的for in表达式
    var exprOpt = parseExpr(quote(
        for (a in 1..5 where a % 2 == 0) {
            count++
        })) as ForInExpr

    if (let Some(expr) <- exprOpt) {
        printForInExp(expr)
    }

    //通配符模式的表达式
    exprOpt = parseExpr(quote(
        for (_ in 1..5) {
        println("cangjie!")
        })) as ForInExpr

    if (let Some(expr) <- exprOpt) {
        printForInExp(expr)
    }

    //元组模式的表达式
    exprOpt = parseExpr(quote(
        for ((a, b) in [(1, 2), (3, 4)]) {
        println("${a}:${b}")
        })) as ForInExpr

    if (let Some(expr) <- exprOpt) {
        printForInExp(expr)
    }
}

//输出for in表达式的信息
func printForInExp(forInExpr: ForInExpr) {
    //输出in表达式内容
    println(forInExpr.expr.toTokens())

    //获取模式
    let patten = forInExpr.pattern

    //是否是通配符模式
    if (patten is WildcardPattern) {
        println(patten.toTokens().toString() + " is wildcard pattern ")
    } else if (patten is VarPattern) { //是否是变量模式
        println(patten.toTokens().toString() + " is var pattern ")
    } else if (patten is TuplePattern) { //是否是元组模式
        println(patten.toTokens().toString() + " is tuple pattern ")
    } else { //其他模式
        println(patten.toTokens().toString())
    }

    //输出模式的字面量形式
    println(patten.toTokens())

    var patternGuardOpt: ?Expr = None
    try {
        patternGuardOpt = forInExpr.patternGuard
    } catch (e: Exception) {
    }

    //是否存在看护条件，如果存在就解构到guard变量中
    if (let Some(guard) <- patternGuardOpt) {
        //输出看守条件的字面量形式
        println(guard.toTokens())
    }

    //输出body部分每一个节点的字面量形式
    for (item in forInExpr.block.nodes) {
        println(item.toTokens())
    }

    println()
}
