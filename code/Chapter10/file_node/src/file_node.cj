import std.ast.*

main() {
    let fileTokens = quote(
    package demo.com

    import std.random.*
    import std.fs.*

    public let display = "hello cangjie!"
    main() {
        println(display)
    })

    //生成文件节点
    let fileNode: Program = parseProgram(fileTokens)

    //输出包部分
    let packSpec = fileNode.packageHeader
    println(packSpec.toTokens().toString())

    //输出导入包部分
    for (imp in fileNode.importLists) {
        println(imp.toTokens().toString())
    }

    //输出声明部分
    for (decl in fileNode.decls) {
        println(decl.toTokens().toString())
    }
}
