import std.ast.*

main() {
    //转换为变量声明
    var varDecl = parseDecl(quote(let a: (Bool, Float64) = (true, 1.82))) as VarDecl

    //打印变量的类型
    printType(varDecl)

    varDecl = parseDecl(quote(let b: (String, String) = ("小王", "山东"))) as VarDecl
    printType(varDecl)

    varDecl = parseDecl(quote(let b: (String) = ("小王"))) as VarDecl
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

        //varType是不是TupleType类型
        if (varType is TupleType) {
            let tupleType = (varType as TupleType).getOrThrow()

            //打印基础类型的字面量形式
            println(tupleType.types.toTokens())
        } else if (varType is ParenType) { //varType是不是ParenType类型
            let parenType = (varType as ParenType).getOrThrow()

            println("ParenType:" + parenType.toTokens().toString())
        }
    }
}
