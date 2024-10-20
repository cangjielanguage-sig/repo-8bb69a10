main() {
    let sum = add(1, 2)
    println("The sum is ${sum}")
}

func add(a: Int64, b: Int64): Int64 {
    //原始函数去掉修饰词做为内部函数
    func add(a: Int64, b: Int64): Int64 {
        a + b
    }

    //前切点，输出第一个参数的名称和实参值
    if (a is ToString) {
        println("a:${(a as ToString).getOrThrow()}")
    }

    //前切点，输出第二个参数的名称和实参值
    if (b is ToString) {
        println("b:${(b as ToString).getOrThrow()}")
    }

    //调用内部函数add，这里相当于调用原始函数
    let result = add(a, b)

    //后切点，输出返回值到控制台
    if (result is ToString) {
        println("result:${(result as ToString).getOrThrow()}")
    }

    //返回
    return result
}
