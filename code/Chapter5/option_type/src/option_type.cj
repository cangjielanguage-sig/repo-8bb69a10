import std.ast.*

main() {
    //转换为变量声明
    var varDecl = parseDecl(quote(let a: ??Float64 = 1.0 )) as VarDecl

    var varTypeOpt: ?TypeNode = None

    try {
        varTypeOpt = varDecl.getOrThrow().declType
    } catch (e: Exception) {
    }

    //变量声明的类型是否存在，如果存在就赋给变量varType
    if (let Some(varType) <- varTypeOpt) {

        //varType是不是PrefixType类型
        if (varType is PrefixType) {
            let prefixType = (varType as PrefixType).getOrThrow()

            //输出原始类型
            println("Identifier:" + prefixType.baseType.toTokens().toString())

            //输出问号数量
            println("prefix Num:" + prefixType.prefixOps.size.toString())
        }
    }
}
