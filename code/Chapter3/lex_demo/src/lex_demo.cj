import std.ast.*

main(): Unit {
    //定义变量code，code中保存表示类Point定义的字符串
    let code = """
        class Point {
            Point(let x: Int64, let y: Int64) {}
        }"""

    //对code中的字符串进行解析，得到解析后的Tokens
    let tokens = cangjieLex(code)

    //输出tokens的内容
    for (token in tokens) {
        token.dump()
    }
}
