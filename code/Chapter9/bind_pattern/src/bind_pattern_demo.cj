import std.ast.*

main() {
    //定义包括绑定模式的match表达式
    var matchExpr = (parseExpr(
        quote(
            match (a) {
                case 0 | 10 | 20 | 30 | 40 | 50 => "D"
                case n => "You passed with a score of ${n}"
            }
        )
    ) as MatchExpr).getOrThrow()

    //输出表达式的所有分支
    for (matchCase in matchExpr.matchCases) {
        //输出分支的所有模式
        for (pattern in matchCase.patterns) {
            //是否绑定模式
            if (pattern is VarOrEnumPattern) {
                let varOrEnumPattern = (pattern as VarOrEnumPattern).getOrThrow()
                //输出绑定模式绑定变量的名称
                println("Var Name:" + varOrEnumPattern.identifier.value)
            }
        }
    }
}
