import loga.*
import std.time.*

main() {
    printHello()
    println(getContent("仓颉"))
}

//给函数printHello添加宏标记LogFunc，该函数没有参数也没有明确定义返回值类型
@LogFunc(
func printHello() {
    println("hello cangjie!")
})


//给函数getContent添加宏标记LogFunc,该函数包括参数和返回值类型
@LogFunc
func getContent(name: String): String {
    "hello ${name}!"
}
