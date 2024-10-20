import std.ast.*

main() {
    //转换为变量声明
    var varDecl = parseDecl(quote(let a: (Int64, String) -> String )) as VarDecl

    //打印变量的类型
    printType(varDecl)
}

func printType(varDecl: ?VarDecl) {
    var varTypeOpt: ?TypeNode = None
    try {
        varTypeOpt = varDecl.getOrThrow().declType
    } catch (e: Exception) {
    }

    //变量声明的类型是否存在，如果存在就赋给变量varType
    if (let Some(varType) <- varTypeOpt) {

        //varType是不是函数类型
        if (varType is FuncType) {
            let funcType = (varType as FuncType).getOrThrow()

            //输出每一个参数类型
            for (arg in funcType.types) {
                println("ParamType:" + arg.toTokens().toString())
            }

            //输出返回值类型
            println("ReturnType:" + funcType.returnType.toTokens().toString())
        }
    }
}
