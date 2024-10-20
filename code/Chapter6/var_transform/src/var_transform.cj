import std.ast.*

main() {

    //定义变量，假设是class的静态成员变量
    var decl = parseDecl(quote(static  protected let var_a: Int64 = 5))
    if (decl is VarDecl) {
        let newDecl = transform((decl as VarDecl).getOrThrow())

        //打印原始代码
        println("Original code:")
        println(decl.toTokens().toString())

        //打印转换后的代码
        println("Transformed code:")
        println(newDecl.toTokens().toString())
    }

    //定义不直接指定类型的变量
    decl = parseDecl(quote(public var var_a = "cangjie"))
    if (decl is VarDecl) {
        let newDecl = transform((decl as VarDecl).getOrThrow())

        //打印原始代码
        println("Original code:")
        println(decl.toTokens().toString())

        //打印转换后的代码
        println("Transformed code:")
        println(newDecl.toTokens().toString())
    }

    //定义无初始化值的变量
    decl = parseDecl(quote(var var_a :Int64))
    if (decl is VarDecl) {
        let newDecl = transform((decl as VarDecl).getOrThrow())

        //打印原始代码
        println("Original code:")
        println(decl.toTokens().toString())

        //打印转换后的代码
        println("Transformed code:")
        println(newDecl.toTokens().toString())
    }
}

//把变量声明转换为public修饰的变量声明
func transform(varDecl: VarDecl) {
    //遍历变量修饰符，如果包含public就直接返回varDecl对象
    for (modify in varDecl.modifiers) {
        if (modify.keyword.value == "public") {
            return varDecl
        }
    }

    //构造新的修饰符列表
    var modifyList = Tokens()

    for (modify in varDecl.modifiers) {
        if (modify.keyword.value == "private" || modify.keyword.value == "protected") {
            continue
        }
        modifyList.append(modify)
    }

    //关键字
    let key = varDecl.keyword

    //变量名称
    let varName = varDecl.identifier

    //组合修饰符、关键字、变量名到newDecl对象
    var newDecl = quote(
        public $modifyList $key $varName
    )

    var decTypeOpt: ?TypeNode = None
    try {
        decTypeOpt = varDecl.declType
    } catch (e: Exception) {
    }

    //如果原始变量定义包括类型就加上类型
    if (let Some(varType) <- decTypeOpt) {
        newDecl = newDecl + quote(:$varType)
    }

    var initExpOpt: ?Expr = None
    try {
        initExpOpt = varDecl.expr
    } catch (e: Exception) {
    }

    //如果原始变量定义包括初始化表达式就加上该表达式
    if (let Some(varInit) <- initExpOpt) {
        newDecl = newDecl + quote(= $varInit)
    }

    //返回转换后的变量定义
    return parseDecl(newDecl)
}
