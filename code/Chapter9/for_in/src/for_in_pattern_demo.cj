import std.ast.*

main() {
    //定义for in表达式
    var forInExpr = (parseExpr(
        quote(
            for(i in 0..10 where i % 2 == 0){
                println(i)
            }
        )) as ForInExpr).
        getOrThrow()

    //是否变量模式
    if (forInExpr.pattern is VarPattern) {
        let varPattern = (forInExpr.pattern as VarPattern).getOrThrow()

        //输出变量声明的名称
        println("Var Name:" + varPattern.identifier.value)
    }
}
