import std.ast.*

main() {
    //定义实现了接口的泛型class声明
    var clsDecl = (parseDecl(
        quote(
            public open class Demo<T> <: ToString where T <: ToString {
                let value: T
                var times: Int64
                init(times: Int64, value: T) {
                    this.times = times
                    this.value = value
                }

                public func toString(): String {
                    let sb = StringBuilder()
                    for (i in 0..times) {
                        sb.append(value)
                    }
                    return sb.toString()
                }
            }
        )
    ) as ClassDecl).getOrThrow()

    printClsDecl(clsDecl)
}

//输出class声明信息
func printClsDecl(clsDecl: ClassDecl) {
    //输出类的名称
    println("Class Name:" + clsDecl.identifier.value)

    //输出关键字class
    println("Keyword:" + clsDecl.keyword.value)

    //输出每一个修饰词
    for (modify in clsDecl.modifiers) {
        println("Modify:" + modify.toTokens().toString())
    }

    //如果是泛型class，就输出泛型信息
    if (clsDecl.isGenericDecl) {
        println("Generic Param:" + clsDecl.genericParam.toTokens().toString())
        for (constraint in clsDecl.genericConstraint) {
            println("Generic Constraint:" + constraint.toTokens().toString())
        }
    }

    //输出每一个父类型
    for (sType in clsDecl.superTypes) {
        println("SuperType:" + sType.toTokens().toString())
    }

    //输出class定义体的每一个定义
    for (node in clsDecl.body.decls) {
        println("Node:" + node.toTokens().toString())
    }
}
