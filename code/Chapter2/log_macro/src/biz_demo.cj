import cradle.*
import std.time.*
import std.collection.*
import std.fs.*
import std.io.*
import std.os.posix.*

main(): Unit {
    //模拟登录
    if (!login("admin", "qD@0532")) {
        println("用户名或者密码错误！")
        return
    }

    //添加图书
    let book = Book("仓颉语言实战")

    //模拟入库
    book.input(88)

    //模拟出库
    book.output(66)

    //查看库存
    println(book.stock)
}

//登录
@Cradle[logfile]
func login(userName: String, password: String): Bool {
    let user = User.getUserByUserName(userName)
    return user.passwd == password
}

//用户
public class User {
    public User(var userId: Int64, var userName: String, var passwd: String) {}

    //根据用户名称查找用户信息
    public static func getUserByUserName(userName: String) {
        return User(1, userName, "qD@0532")
    }
}

//图书
public class Book {
    public Book(let bookName: String, var stock: Int64) {}

    @Cradle
    public init(bookName: String) {
        this.bookName = bookName
        this.stock = 0
    }

    //入库
    @Cradle[console|logfile]
    public func input(count: Int64) {
        this.stock += count
        return stock
    }

    //出库
    @Cradle[console|logfile]
    public func output(count: Int64) {
        this.stock -= count
        return stock
    }
}
