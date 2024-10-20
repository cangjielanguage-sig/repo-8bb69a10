import in_call.*
import std.time.*

main() {
    println(add(10, 24))
}

@LogFunc
func add(a: Int64, b: Int64) {
    @Log2Console(a)
    @Log2Console(b)
    a + b
}
