main() {
    //定义Unit变量
    var result: Unit

    //把循环语句赋值给result变量
    result = for (i in 0..10) {
        println(i)
    }

    var a = 0

    //把赋值语句赋值给result变量
    result = (a = 1)
}
