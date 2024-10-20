import demo.second.*
import std.time.*

main() {
    println(add(10, 24))
}

@LogFunc
func add(a: Int64, b: Int64) {
    a + b
}
