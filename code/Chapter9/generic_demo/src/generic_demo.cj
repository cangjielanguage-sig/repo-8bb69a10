import std.ast.*

main() {
    //定义包含泛型及约束的class声明
    var clsDecl = (parseDecl(
        quote(
            public open class Demo<T, K, M> where T <: ToString, K <: Collection<M> & ToString, M <: ToString {
                Demo(let key: T, let values: K) {}
                func printItem() {
                    for (item in values.iterator()) {
                        println(item)
                    }
                }
            }
        )
    ) as ClassDecl).getOrThrow()

    //class声明是否包含泛型
    if (clsDecl.isGenericDecl) {

        //输出泛型类型形参
        for (typeParam in clsDecl.genericParam.parameters) {
            println("Type Parameter:" + typeParam.value)
        }

        //遍历约束
        for (item in clsDecl.genericConstraint) {
            //约束针对的类型
            println("Constraint Type:" + item.typeArgument.toTokens().toString())

            //输出子类型或者接口约束
            for (bound in item.upperBounds) {
                println("Constraint UpperBound:" + bound.toTokens().toString())
            }
        }
    }
}
