import attr_log.*
import std.time.*
import std.collection.*
import std.fs.*
import std.io.*
import std.os.posix.*

main() {
    printHello()
    add(1, 2)
    count("Hello cangjie!")
    return 0
}

//输出日志到控制台
@LogFunc[CONSOLE]
func printHello() {
    println("hello cangjie!")
}

//输出日志到控制台和日志文件
@LogFunc[CONSOLE,LOGFILE]
func add(a: Int64, b: Int64) {
    a + b
}

//输出日志到日志文件
@LogFunc[LOGFILE]
func count(value: String) {
    value.size
}
