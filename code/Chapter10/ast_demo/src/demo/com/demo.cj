package demo.com

import std.random.*
import std.collection.*

public let UpperInt: Int64 = 10000

public func demoDict(dict: HashMap<Int64, String>) {
    for (key in dict.keys()) {
        println("key:${key} value:${dict.get(key).getOrThrow()}")
    }
}

public func getRandomInt(upper: Int64): Int64 {
    let rand = Random()
    rand.nextInt64(upper)
}

public func getRandomInt(): Int64 {
    getRandomInt(UpperInt)
}

public class ClsAdd <: ToString & Hashable {
    public var x: Int64
    public var y: Int64

    public init(x: Int64, y: Int64) {
        this.x = x
        this.y = y
    }

    public func sum() {
        return x + y
    }

    public func toString() {
        return "x:${x},y${y}"
    }

    public func hashCode() {
        x.hashCode() + y.hashCode()
    }
}
