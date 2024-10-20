import std.ast.*

main() {
    //定义包括枚举模式的match表达式
    var matchExpr = (parseExpr(
        quote(
            match (Some(10)) {
                case Option<Int64>.Some(num) => "The number is ${num}."
                case Option<Int64>.None => "This is not a number!"
            }
        )
    ) as MatchExpr).getOrThrow()

    //输出表达式的所有分支
    for (matchCase in matchExpr.matchCases) {
        //输出分支的所有模式
        for (pattern in matchCase.patterns) {
            //是否枚举模式
            if (pattern is EnumPattern) {
                let enmuPattern = (pattern as EnumPattern).getOrThrow()

                //输出枚举类型
                println("Enum Type:" + enmuPattern.constructor.toTokens().toString())

                //如果枚举模式本身包括绑定模式
                for (pat in enmuPattern.patterns) {
                    //输出每一个绑定模式的信息
                    println("Pattern:" + pat.toTokens().toString())
                }
            }
        }
    }
}
