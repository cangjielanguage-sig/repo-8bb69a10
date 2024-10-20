import std.ast.*

main() {
    //定义包含参数的函数声明
    var funcDecl = (parseDecl(
        quote(
            func add(a: Int64, b: Int64): Int64 {
                return a + b
            }
        )) as FuncDecl).
        getOrThrow()

    //得到参数日志tokens
    let logParamsToken = buildParamsLogFaram(funcDecl)

    //输出生成的参数日志，为易于查看生成的代码，这里做了换行和空格的输出处理
    for (token in logParamsToken) {
        if (token.kind == TokenKind.NL) {
            println()
        } else {
            print(token.value + " ")
        }
    }
}

//生成函数定义声明的参数日志
func buildParamsLogFaram(funcDecl: FuncDecl): Tokens {
    var paramsLogToken = Tokens()
    let funcParamList = funcDecl.funcParams

    //遍历函数参数
    for (funcParam in funcParamList) {
        //参数名称
        let paramName = funcParam.identifier

        //参数名称和对应的参数值输出模版
        let paramLog = "println(\"" + paramName.value + ":\${(" + paramName.value + " as ToString).getOrThrow()}\")"

        //构造该参数输出对应的tokens
        let macroParam = quote(
            if ($paramName is ToString) {
                $paramLog
            }
        )
        paramsLogToken = paramsLogToken + macroParam
    }

    return paramsLogToken
}

func name(a: Int64, b: Int64) {
    if (a is ToString) {
        println("a:${(a as ToString).getOrThrow()}")
    }

    if (b is ToString) {
        println("b:${(b as ToString).getOrThrow()}")
    }
}
