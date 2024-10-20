import std.ast.*

main() {
    //定义包括类型模式的match表达式
    var matchExpr = (parseExpr(
        quote(
            match (12.34) {
                case value: String => "String:${value}"
                case value: Int64 => "Int64:${value}"
                case value: ToString => "ToString:${value}"
                case _: File => "File"
                case _ => ""
            }
        )
    ) as MatchExpr).getOrThrow()

    //输出表达式的所有分支
    for (matchCase in matchExpr.matchCases) {
        //输出分支的所有模式
        for (pattern in matchCase.patterns) {
            //是否类型模式
            if (pattern is TypePattern) {
                let typePattern = (pattern as TypePattern).getOrThrow()
                //输出类型模式的变量绑定对象
                println("Pattern:" + typePattern.pattern.toTokens().toString())

                //输出类型模式的类型  
                println("Type:" + typePattern.patternType.toTokens().toString())
            }
        }
    }
}
