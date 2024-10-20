import std.ast.*

main() {
    //定义变量，假设是class的静态成员变量
    var decl = parseDecl(quote(static  protected let var_a: Int64 = 5))
    printVarDecl(decl)
    //定义不直接指定类型的变量
    decl = parseDecl(quote(public var var_a = "cangjie"))
    printVarDecl(decl)

    //定义无初始化值的变量
    decl = parseDecl(quote(var var_a :Int64))
    printVarDecl(decl)
}

func printVarDecl(decl: Decl) {
    //声明是否变量声明
    if (decl is VarDecl) {
        let varDecl = (decl as VarDecl).getOrThrow()

        //输出变量名称
        println("var name:" + varDecl.identifier.value)

        var initExpOpt: ?Expr = None
        try {
            initExpOpt = varDecl.expr
        } catch (e: Exception) {
        }

        //如果存在，输出初始化表达式
        if (let Some(varInit) <- initExpOpt) {
            println("Initializer:" + varInit.toTokens().toString())
        }

        //输出关键字
        println("keyword:" + varDecl.keyword.value)

        //输出每一个修饰符
        for (modify in varDecl.modifiers) {
            println("modify:" + modify.toTokens().toString())
        }

        var decTypeOpt: ?TypeNode = None
        try {
            decTypeOpt = varDecl.declType
        } catch (e: Exception) {
        }

        //如果显式指定，输出变量类型
        if (let Some(varType) <- decTypeOpt) {
            println("Type:" + varType.toTokens().toString())
        }

        println()
    }
}
