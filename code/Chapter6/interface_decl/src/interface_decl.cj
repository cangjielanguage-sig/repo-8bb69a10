import std.ast.*

main() {
    //定义接口声明
    var decl = parseDecl(
        quote(
        public open interface demo<T> <: ToString & DemoParent {
            func demoFunc(value: T): Unit

            static func staticFunc(): Int64
        }
    )
    )

    //声明是否接口声明
    if (decl is InterfaceDecl) {
        let iDecl = (decl as InterfaceDecl).getOrThrow()

        //输出接口名称
        println("Interface name:" + iDecl.identifier.value)

        //输出关键字
        println("Keyword:" + iDecl.keyword.value)

        //输出每一个父类型
        for (superType in iDecl.superTypes) {
            println("SuperType:" + superType.toTokens().toString())
        }

        //输出每一个修饰词
        for (modify in iDecl.modifiers) {
            println("Modify:" + modify.toTokens().toString())
        }

        //输出接口的成员
        for (item in iDecl.body.decls) {
            println("Interface member:" + item.toTokens().toString())
        }
        //如果是泛型接口，输出泛型信息
        if (iDecl.isGenericDecl) {
            println("Generic Param:" + iDecl.genericParam.toTokens().toString())
            for (constraint in iDecl.genericConstraint) {
                println("Generic Constraint:" + constraint.toTokens().toString())
            }
        }

        println()
    }
}
