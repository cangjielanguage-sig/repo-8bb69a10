import std.ast.*

main() {
    //定义泛型函数声明，为演示注解功能，该函数被加上了注解@When
    var decl = (parseDecl(
        quote(
            @When[os=="windows"]
            public func demoFunc<T>(count: Int64, content: T): Unit where T <: ToString {
                for (i in 0..count) {
                    println(content)
                }
            }
        )
    ) as FuncDecl).getOrThrow()

    printFuncDeclare(decl)

    //定义重定义的静态函数声明
    decl = (parseDecl(
        quote(
            public redef static func demoFunc(count: Int64): String {
                let content = "cangjie"
                for (i in 0..count) {
                    println(content)
                }
                return content
            }
        )
    ) as FuncDecl).getOrThrow()

    printFuncDeclare(decl)
}

//输出函数的组成部分
func printFuncDeclare(funcDel: FuncDecl): Unit {
    //输出函数名称
    println("Func Id:" + funcDel.identifier.value)

    //输出关键字
    println("Keyword:" + funcDel.keyword.value)

    //输出每一个函数修饰词
    for (modify in funcDel.modifiers) {
        println("Modify:" + modify.keyword.value)
    }

    //输出每一个注解
    for (anno in funcDel.annotations) {
        println("Anno:" + anno.toTokens().toString())
    }

    //输出每一个函数参数
    for (param in funcDel.funcParams) {
        println("Param:" + param.toTokens().toString())
    }

    var funcTypeOpt: ?TypeNode = None
    try {
        funcTypeOpt = funcDel.declType
    } catch (e: Exception) {
    }

    //输出函数返回值类型
    if (let Some(varType) <- funcTypeOpt) {
        println("Func type:" + varType.toTokens().toString())
    }

    //输出函数体的每一个节点
    for (node in funcDel.block.nodes) {
        //输出声明节点
        if (node is Decl) {
            println("Decl Node:" + node.toTokens().toString())
        } else if (node is Expr) { //输出表达式节点
            println("Expr Node:" + node.toTokens().toString())
        } else { //输出其他节点
            println("Other Node:" + node.toTokens().toString())
        }
    }

    //输出是否Const函数
    println("Const:" + funcDel.isConst().toString())

    //输出操作符重载函数的符号
    let overloadSign = funcDel.overloadOp.toTokens().toString()
    if (!overloadSign.isEmpty()) {
        println("OperatorFunc Sign:" + overloadSign)
    }

    //对于泛型函数，输出泛型
    if (funcDel.isGenericDecl) {
        println("Generic Param:" + funcDel.genericParam.toTokens().toString())
        for (constraint in funcDel.genericConstraint) {
            println("Generic Constraint:" + constraint.toTokens().toString())
        }
    }

    println()
}
