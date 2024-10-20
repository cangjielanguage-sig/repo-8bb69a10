import std.ast.*

main() {
    //定义包括Tuple模式的match表达式
    var matchExpr = (parseExpr(
        quote(
            match (("小明", 5)) {
                case ("小王", grade) => "小王是${grade}年级的学生"
                case (name, grade) => "${name}是${grade}年级的学生"
            }
        )
    ) as MatchExpr).getOrThrow()

    //输出表达式的所有分支
    for (matchCase in matchExpr.matchCases) {
        //输出分支的所有模式
        for (pattern in matchCase.patterns) {
            //是否Tuple模式
            if (pattern is TuplePattern) {
                let tuplePattern = (pattern as TuplePattern).getOrThrow()
                //遍历Tuple模式包含的子模式                
                for (pat in tuplePattern.patterns) {
                    //输出每一个子模式的信息
                    println("Pattern:" + pat.toTokens().toString())
                }
            }
        }
    }
}
