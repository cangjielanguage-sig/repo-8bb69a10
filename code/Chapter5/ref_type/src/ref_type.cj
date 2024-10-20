import std.ast.*

main() {
    //转换为变量声明
    var varDecl = parseDecl(quote(let a: String = "cangjie" )) as VarDecl

    //打印变量的类型
    printType(varDecl)

    varDecl = parseDecl(quote(let a: Range<Int64> = 0..1 )) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let a: Option<Int64>)) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let a: StringBuilder = StringBuilder() )) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let a: HashMap<Int64, String>)) as VarDecl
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

        //varType是不是引用类型
        if (varType is RefType) {
            let refType = (varType as RefType).getOrThrow()

            //输出类型标识
            println("Identifier:" + refType.identifier.value)
            //输出每一个参数类型
            for (arg in refType.typeArguments) {
                println("Arg:" + arg.toTokens().toString())
            }
        }
    }
}
