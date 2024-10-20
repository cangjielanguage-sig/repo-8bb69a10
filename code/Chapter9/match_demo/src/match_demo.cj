import std.ast.*

main() {
    //定义函数声明，该函数的匹配表达式包含匹配值
    var funcDecl = (parseDecl(
        quote(
            func selectorMatch(age: Int64, score: Int64) {
                match (score) {
                    case 0 | 10 | 20 | 30 | 40 | 50 => "D"
                    case 60 where age > 18 => "D"
                    case 60 where age <= 18 => "C"
                    case 70 | 80 => "B"
                    case 90 | 100 => "A"
                    case _ => "Not a valid score"
                }
            }
        )
    ) as FuncDecl).getOrThrow()

    //打印模式匹配表达式
    if (let Some(matchExpr) <- getMatchExpr(funcDecl)) {
        printMatchExpr(matchExpr)
    }

    //定义函数声明，该函数的匹配表达式不包含匹配值
    funcDecl = (parseDecl(
        quote(
            func nonSelectorMatch() {
                let x = -1
                match {
                    case x > 0 => print("x > 0")
                    case x < 0 => print("x < 0")
                    case _ => print("x = 0")
                }
            }
        )
    ) as FuncDecl).getOrThrow()

    //打印模式匹配表达式
    if (let Some(matchExpr) <- getMatchExpr(funcDecl)) {
        printMatchExpr(matchExpr)
    }
}

//从函数声明中找到模式匹配表达式
func getMatchExpr(funcDecl: FuncDecl): Option<MatchExpr> {
    for (node in funcDecl.block.nodes) {
        if (node is MatchExpr) {
            return node as MatchExpr()
        }
    }

    return Option.None
}

func printMatchExpr(matchExpr: MatchExpr) {
    var selectOpt: ?Expr = None
    try {
        selectOpt = matchExpr.selector
    } catch (e: Exception) {
    }

    //输出匹配值
    if (let Some(select) <- selectOpt) {
        println("Selector:" + select.toTokens().toString())
    }

    //输出所有分支
    for (matchCase in matchExpr.matchCases) {

        //输出分支的所有模式
        for (pattern in matchCase.patterns) {
            println("Pattern:" + pattern.toTokens().toString())
        }

        var patternGuardOpt: ?Expr = None
        try {
            patternGuardOpt = matchCase.patternGuard
        } catch (e: Exception) {
        }

        //输出分支的PatternGuard
        if (let Some(patternGuard) <- patternGuardOpt) {
            println("PatternGuard:" + patternGuard.toTokens().toString())
        }

        var matchExprOpt: ?Expr = None
        try {
            matchExprOpt = matchCase.expr
        } catch (e: Exception) {
        }

        //输出分支的匹配值
        if (let Some(matchExpr) <- matchExprOpt) {
            println("Match Expr:" + matchExpr.toTokens().toString())
        }

        //输出分支匹配后的执行部分
        for (node in matchCase.block.nodes) {
            println("Match successful operations:" + node.toTokens().toString())
        }
        println()
    }

    println()
}
