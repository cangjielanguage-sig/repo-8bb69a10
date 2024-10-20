import std.ast.*

main() {
    var fileTokens = quote(
        package demo.com
    )

    //获取普通包
    var packSpec = parseProgram(fileTokens).packageHeader

    //输出包信息
    showPackageInfo(packSpec)

    fileTokens = quote(
        macro package cradle
    )

    //获取宏定义包
    packSpec = parseProgram(fileTokens).packageHeader

    //输出包信息
    showPackageInfo(packSpec)
}

func showPackageInfo(packInfo: PackageHeader) {
    //是否是宏定义包
    if (packInfo.keywordM.pos.line > 0) {
        let pos: Position = packInfo.keywordM.pos
        println(
            "This is a macro definition package,The position of macro keyword " +
            "is line ${pos.line} and column ${pos.column}.")
    }

    let packPos = packInfo.keywordP.pos
    println(
        "Package name is ${packInfo.packageIdentifier.value}, " +
        "location is line ${packPos.line} and column ${packPos.column}.")
}
