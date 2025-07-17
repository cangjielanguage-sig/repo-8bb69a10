import std.time.*
import std.collection.*
import std.fs.*
import std.io.*
import std.env.*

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
func login(userName: String, password: String): Bool {
    
    let callTime = DateTime.now()
    let user = User.getUserByUserName(userName)
    let result = user.passwd == password
    let endCallTime = DateTime.now()
    let paramNameValueList = HashMap<String, ToString>([("userName", userName), ("password", password)])
    log2File("login", paramNameValueList, callTime, endCallTime, result)
    return result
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

    public init(bookName: String) {
        this.bookName = bookName
        this.stock = 0
    }

    //入库
    public func input(count: Int64) {
        let callTime = DateTime.now()
        this.stock += count
        let endCallTime = DateTime.now()
        let paramNameValueList = HashMap<String, ToString>([("count", count)])
        log2File("input", paramNameValueList, callTime, endCallTime, stock)
        return stock
    }

    //出库
    public func output(count: Int64) {
        let callTime = DateTime.now()
        this.stock -= count
        let endCallTime = DateTime.now()
        let paramNameValueList = HashMap<String, ToString>([("count", count)])
        log2File("output", paramNameValueList, callTime, endCallTime, stock)
        return stock
    }
}

//创建日志内容
func buildLogContent(
    funName: String,
    paramNameValueList: HashMap<String, ToString>,
    callTime: DateTime,
    endTime: DateTime,
    result: Any
): String {
    let log_item_list = StringBuilder()

    //日志
    log_item_list.append("----------------Function Name :${funName}------------------\r\n")
    log_item_list.append("Call Time:${callTime}\r\n")

    for ((paramName, paramValue) in paramNameValueList) {
        log_item_list.append("Param Name:${paramName} Param Value:${paramValue}\r\n")
    }

    log_item_list.append("End Call Time:${endTime}\r\n")
    if (result is ToString) {
        log_item_list.append("result:${(result as ToString).getOrThrow()} \r\n")
    }

    log_item_list.append("---------------------------------------------\r\n")

    return log_item_list.toString()
}

//输出到控制台
public func log2Console(
    funName: String,
    paramNameValueList: HashMap<String, ToString>,
    callTime: DateTime,
    endTime: DateTime,
    result: Any
) {
    let logContent = buildLogContent(funName, paramNameValueList, callTime, endTime, result)
    println(logContent)
}

//输出到日志文件
public func log2File(
    funName: String,
    paramNameValueList: HashMap<String, ToString>,
    callTime: DateTime,
    endTime: DateTime,
    result: Any
) {
    //要输出的内容
    let logContent = buildLogContent(funName, paramNameValueList, callTime, endTime, result)

    //日志文件名称，使用当前时间命名
    let fileName = getWorkingDirectory().toString() + "/" + DateTime.now().format("yyyyMMdd") + ".log"

    //写入到日志文件
    let sw = StringWriter(File(fileName, OpenMode.Append))
    sw.write(logContent)
    sw.flush()
}
