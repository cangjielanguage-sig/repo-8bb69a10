import std.ast.*

main() {
    var fileTokens = quote(
        import module_name.package1.foo;
        import module_name.package1.{foo, bar, fuzz};
        import module_name.package1.*;
        import module1.p2.f3 as f;
        import pkg1.C1;
    )

    //获取导入包列表
    var importList = parseProgram(fileTokens).importLists

    //输出导入包信息
    for (imp in importList) {
        showImportInfo(imp)
    }
}

//输出导入包信息
func showImportInfo(importInfo: ImportList) {
    //输出对应的import代码
    println(importInfo.toTokens().toString())

    //输出前缀
    println("The prefixPaths is:${importInfo.content.prefixPaths.toString()} ")

    //输出import关键字及其位置
    println(
        "The \"import\" Keyword is:${importInfo.keywordI.value} and " +
        "location is line ${importInfo.keywordI.pos.line} and column ${importInfo.keywordI.pos.column}.")

    //输出导入项目名称
    println("The identifier is:${importInfo.content.identifier.value.toString()}")

    //输出是否导入多个项目，并输出项目名称
    if (importInfo.isImportMulti()) {
        for (content in importInfo.content.items) {
            println("Multi Import: The identifier is:${content.identifier.value.toString()}")
        }
    }

    //输出是否使用别名
    if (importInfo.content.isImportAlias()) {
        //输出as关键字位置和后面的标识符及其位置
        println(
            "\"as\" location is line ${importInfo.content.importAlias[0].pos.line} and column ${importInfo.content.importAlias[0].pos.column}."
        )

        println(
            "The name of as identifier is:${importInfo.content.importAlias[1].value} and " +
            "location is line ${importInfo.content.importAlias[1].pos.line} and column ${importInfo.content.importAlias[1].pos.column}."
        )
    }

    println("---------------------------")
}
