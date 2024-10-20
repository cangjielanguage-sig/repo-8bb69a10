import std.ast.*

main() {
    //定义包含属性的class声明
    var clsDecl = (parseDecl(
        quote(
            class Demo {
                private var salary: Float64 = 2000.0

                public mut prop PublicSalary: Float64 {
                    get() {
                        salary
                    }
                    set(value) {
                        if (value < 2100.0) {
                            salary = 2100.0
                        } else {
                            salary = value
                        }
                    }
                }
            }
        )
    ) as ClassDecl).getOrThrow()

    //遍历类定义体声明项
    for (decl in clsDecl.body.decls) {
        //如果是属性声明，就打印属性声明信息
        if (decl is PropDecl) {
            printPropDecl((decl as PropDecl).getOrThrow())
        }
    }
}

//打印属性信息
func printPropDecl(propDecl: PropDecl) {
    //构造属性名称
    println("Prop Name:" + propDecl.identifier.value)

    //打印属性类型
    println("Prop Type:" + propDecl.declType.toTokens().toString())

    //输出每一个修饰词
    for (modify in propDecl.modifiers) {
        println("Modify:" + modify.toTokens().toString())
    }

    var getFuncOpt: ?FuncDecl = None
    try {
        getFuncOpt = propDecl.getter
    } catch (e: Exception) {
    }

    //如果包含getter，就输出get函数信息
    if (let Some(value) <- getFuncOpt) {
        println("Getter Function:" + value.toTokens().toString())
    }

    var setFuncOpt: ?FuncDecl = None
    try {
        setFuncOpt = propDecl.setter
    } catch (e: Exception) {
    }

    //如果包含setter，就输出set函数信息
    if (let Some(value) <- setFuncOpt) {
        println("Setter Function:" + value.toTokens().toString())
    }
}
