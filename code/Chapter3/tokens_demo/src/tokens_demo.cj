import std.ast.*
import std.collection.*

main() {
    //标识符a
    let tokenA = Token(TokenKind.IDENTIFIER, "a")

    //标识符b
    let tokenB = Token(TokenKind.IDENTIFIER, "b")

    //操作符+
    let tokenAdd = Token(TokenKind.ADD)

    //创建Token数组
    let tokenArray = [tokenA, tokenAdd, tokenB]

    //使用Token数组创建tokens
    let tokenExpList = Tokens(tokenArray)

    //打印tokens的字符串形式，也就是a + b
    println(tokenExpList.toString())

    //输出tokens的的详细信息
    tokenExpList.dump()

    //关键字let
    let tokenLet = Token(TokenKind.LET)

    //标识符c
    let tokenC = Token(TokenKind.IDENTIFIER, "c")

    //操作符=
    let tokenAssign = Token(TokenKind.ASSIGN)

    //创建Token数组列表，然后加入tokenLet、tokenC、tokenAssign
    let tokenArrayList = ArrayList<Token>()
    tokenArrayList.append(tokenLet)
    tokenArrayList.append(tokenC)
    tokenArrayList.append(tokenAssign)

    //使用Token数组列表创建tokensDef
    let tokensDef = Tokens(tokenArrayList)

    //打印tokensDef的字符串形式，也就是let c = 
    println(tokensDef.toString())

    //拼接tokensDef和tokenExpList
    let newTokens = tokensDef.concat(tokenExpList)

    //输出拼接后的newTokens字符串表示形式，也就是let c = a + b
    println(newTokens.toString())
}
