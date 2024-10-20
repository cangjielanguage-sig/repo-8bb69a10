import std.ast.*

main() {
    //定义包括常量模式和通配符模式的match表达式
    var matchExpr = (parseExpr(
        quote(
            match (10) {
                case 0 | 10 | 20 | 30 | 40 | 50 => "D"
                case _ => "Not a valid score"
            }
        )
    ) as MatchExpr).getOrThrow()
    printPattern(matchExpr)
}

func printPattern(matchExpr: MatchExpr) {
    //输出表达式的所有分支
    for (matchCase in matchExpr.matchCases) {
        //输出分支的所有模式
        for (pattern in matchCase.patterns) {
            //是否常量模式
            if (pattern is ConstPattern) {
                let constPattern = (pattern as ConstPattern).getOrThrow()
                println("Const Pattern:" + constPattern.litConstExpr.literal.toTokens().toString())
            } else if (pattern is WildcardPattern) { //是否通配符模式
                let wildcardPattern = (pattern as WildcardPattern).getOrThrow()
                println("Wildcard Pattern:" + wildcardPattern.toTokens().toString())
            }
        }
    }
}
