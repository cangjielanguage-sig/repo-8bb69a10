import std.ast.*

main() {
    //转换为变量声明
    var varDecl = parseDecl(quote(let a: Int64 = 0)) as VarDecl

    //打印变量的类型
    printType(varDecl)

    varDecl = parseDecl(quote(let a: UInt8 = 0)) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let a: Float32 = 3.14)) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let a: Bool = true)) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let a: Char = 'A')) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let a:Unit = ())) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let a:String = "cangjie")) as VarDecl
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

        //varType是不是基础类型
        if (varType is PrimitiveType) {
            let primitiveType = (varType as PrimitiveType).getOrThrow()

            //打印基础类型的字面量形式
            println(primitiveType.keyword.value)
        }
    }
}
