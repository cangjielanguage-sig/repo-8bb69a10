import std.ast.*

main() {
    //转换为变量声明
    var varDecl = parseDecl(quote(let a: collection.HashMap<Int64, String>)) as VarDecl

    //打印变量的类型
    printType(varDecl)

    varDecl = parseDecl(quote(let a: A.B.C.D)) as VarDecl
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

        //varType是不是限定类型
        if (varType is QualifiedType) {
            let qualifiedType = (varType as QualifiedType).getOrThrow()

            //输出BaseType
            println("BaseType:" + qualifiedType.baseType.toTokens().toString())
            //输出Identifier
            println("Identifier:" + qualifiedType.identifier.value)

            //如果是实例化类型，输出每一个实例化类型参数
            for (arg in qualifiedType.typeArguments) {
                println("TypeArgument:" + arg.toTokens().toString())
            }
        }
    }
}
