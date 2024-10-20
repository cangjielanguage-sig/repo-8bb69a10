import std.ast.*

main() {
    //定义包含修饰词、参数和返回值类型的函数声明
    var funcDecl = (parseDecl(
        quote(
            protected func add(a: Int64, b: Int64): Int64 {
                return a + b
            }
        )
    ) as FuncDecl).getOrThrow()

    //函数重建
    var newFunc = rebuildFunc(funcDecl)

    //输出原始函数
    println(funcDecl.toTokens().toString())

    //输出重建后的函数
    println(newFunc.toTokens().toString())

    //定义不包含修饰词、参数和返回值类型的函数声明
    funcDecl = (parseDecl(
        quote(
            func helloCangjie(){
                "hello cangjie"
            }
        )) as FuncDecl).
        getOrThrow()

    //函数重建
    newFunc = rebuildFunc(funcDecl)

    //输出原始函数
    println(funcDecl.toTokens().toString())

    //输出重建后的函数
    println(newFunc.toTokens().toString())
}

//重建原始函数为不包含修饰词的函数
func rebuildFunc(funcDecl: FuncDecl): FuncDecl {
    //函数名称的token
    let funcName = funcDecl.identifier

    //函数参数数组
    let funcParamList = funcDecl.funcParams

    //函数返回值类型
    var returnTypeOpt: ?TypeNode = None
    try {
        returnTypeOpt = funcDecl.declType
    } catch (e: Exception) {
    }

    //函数体
    let funcBody = funcDecl.block

    //重新构造不带修饰词的函数
    //如果函数显式定义了返回值类型
    if (let Some(returnType) <- returnTypeOpt) {
        (parseDecl(
            quote(
                    func $funcName($funcParamList):$returnType
                    $funcBody
                )
        ) as FuncDecl).getOrThrow()
    } else { //如果函数没有定义返回值类型
        (parseDecl(
            quote(
                    func $funcName($funcParamList)
                    $funcBody
                )) as FuncDecl).
            getOrThrow()
    }
}
