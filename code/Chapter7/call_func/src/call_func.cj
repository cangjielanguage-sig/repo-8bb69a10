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

    //得到函数调用的tokens
    let callFuncToken = callFunc(funcDecl)

    //把callFuncToken生成变量定义
    let resultDec = parseDecl(callFuncToken)

    //输出变量定义的代码
    println(resultDec.toTokens().toString())
}

//生成函数调用并赋值给result变量的Tokens
func callFunc(funcDecl: FuncDecl): Tokens {
    //获取函数名称
    let funcName = funcDecl.identifier
    var callFuncTokens = quote(let result = $funcName\( )

    //是否第一个参数
    var firstParam = true
    for (funcParam in funcDecl.funcParams) {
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
