import std.ast.*

main() {
    //定义包含主构造函数的class声明
    var clsDecl = (parseDecl(
        quote(
            class Demo {
                private var height: Float64 = 1.82

                Demo(height: Float64, let name: String, var age!: Int64 = 18) {
                    this.height = height
                }
            }
        )
    ) as ClassDecl).getOrThrow()

    //遍历类定义体的声明项
    for (decl in clsDecl.body.decls) {
        //如果是主构造函数，就打印主构造函数信息
        if (decl is PrimaryCtorDecl) {
            let primaryCtorDecl = (decl as PrimaryCtorDecl).getOrThrow()
            printPrimaryDecl(primaryCtorDecl)
        }
    }

    //定义class声明，它的主构造函数函数体不包含内容
    clsDecl = (parseDecl(
        quote(
            class DemoSimple {
                DemoSimple(let name: String, var age: Int64) {}
            }
        )
    ) as ClassDecl).getOrThrow()

    //遍历类定义体的声明项
    for (decl in clsDecl.body.decls) {
        //如果是主构造函数，就打印主构造函数信息
        if (decl is PrimaryCtorDecl) {
            let primaryCtorDecl = (decl as PrimaryCtorDecl).getOrThrow()
            printPrimaryDecl(primaryCtorDecl)
        }
    }
}

//打印主构造函数信息
func printPrimaryDecl(primaryCtorDecl: PrimaryCtorDecl) {
    //构造函数名称
    println("Function Name:" + primaryCtorDecl.identifier.value)

    //遍历参数
    for (param in primaryCtorDecl.funcParams) {
        //打印参数名称
        print("Param Name:" + param.identifier.value)

        //打印参数类型
        print("  Param Type:" + param.paramType.toTokens().toString())

        //打印参数是否命名参数
        if (!param.not.value.isEmpty()) {
            print("  Named Param:Yes")
        }

        var initExpOPt: ?Expr = None
        try {
            initExpOPt = param.expr
        } catch (e: Exception) {
        }

        //打印如果参数有初始化表达式，打印表达式
        if (let Some(assign) <- initExpOPt) {
            print("  Assignment:" + assign.toTokens().toString())
        }
        println()
    }

    //打印函数体的每一个节点内容
    for (node in primaryCtorDecl.block.nodes) {
        println(node.toTokens().toString())
    }

    println()
}
