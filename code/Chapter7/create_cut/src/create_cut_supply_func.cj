import std.ast.*
import std.collection.*

main() {
    //定义包含参数的函数声明
    var funcDecl = (parseDecl(
        quote(
            func add(a: Int64, b: Int64): Int64 {
                return a + b
            }
        )) as FuncDecl).
        getOrThrow()

    //函数的参数数组
    let funcParamList = funcDecl.funcParams

    //函数参数输出到控制台的tokens
    let paramsLogTokens = buildParamsLogTokens(funcParamList)

    //函数名称
    let funcName = funcDecl.identifier

    //调用原始函数的tokens
    var callOriFuncTokens = buildCallOriFuncTokens(funcName, funcParamList)

    //函数修饰词
    let funcModify = funcDecl.modifiers

    //函数返回值类型
    var returnTypeOpt: ?TypeNode = None
    try {
        returnTypeOpt = funcDecl.declType
    } catch (e: Exception) {
    }

    //输出返回值的格式化字符串
    let returnLog = "println(\"result:\${(result as ToString).getOrThrow()}\")"

    //表示转换后函数的tokens，这一部分生成函数的定义部分
    var newFuncTokens = if (let Some(value) <- returnTypeOpt) {
        quote(
            $funcModify func $funcName ($funcParamList):$value)
    } else {
        quote(
            $funcModify func $funcName ($funcParamList))
    }

    //加上函数体部分
    newFuncTokens = newFuncTokens + quote(
        {
            func $funcName($funcParamList)
            $(funcDecl.block)

            $paramsLogTokens
            $callOriFuncTokens
            if (result is ToString) {
                $returnLog
            }

            return result  
        }
    )

    //输出变换后的函数代码，为易于查看，这里做了换行和空格的输出处理
    for (token in newFuncTokens) {
        if (token.kind == TokenKind.NL) {
            println()
        } else {
            print(token.value + " ")
        }
    }
}

//生成调用原始函数的tokens
func buildCallOriFuncTokens(funcName: Token, funcParamList: ArrayList<FuncParam>) {
    var callFuncTokens = quote(let result = $funcName\( )

    //是否第一个参数
    var firstParam = true
    for (funcParam in funcParamList) {
        let paramName = funcParam.identifier

        //如果是第一个参数，后面不加逗号
        if (firstParam) {
            callFuncTokens = callFuncTokens + quote($paramName)
            firstParam = false
        } else { //不是第一个参数，参数前面加逗号
            callFuncTokens = callFuncTokens + quote(,$paramName)
        }
    }
    callFuncTokens = callFuncTokens + quote(\))
    return callFuncTokens
}

//生成函数参数输出到控制台的tokens
func buildParamsLogTokens(funcParamList: ArrayList<FuncParam>) {
    //表示参数输出的tokens
    var paramsLogTokens = Tokens()

    //遍历每一个函数参数，把参数输出的token添加到paramsLogTokens中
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
        paramsLogTokens = paramsLogTokens + macroParam
    }
    return paramsLogTokens
}
