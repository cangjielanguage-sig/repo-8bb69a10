macro package demo.second

import std.ast.*
import demo.first.*

//宏定义，实现在函数的开始部分添加输出当前时间的代码
public macro LogFunc(input: Tokens): Tokens {
    //把入参转换为函数声明，这里假设该宏一定用在函数上
    let funcDecl = (parseDecl(input) as FuncDecl).getOrThrow()
    var newFuncTokens = Tokens()

    //调用宏CreateFuncHead生成新函数头部分
    @CreateFuncHead[newFuncTokens](funcDecl)

    //函数体部分，在原来的函数体前面加上了当前时间的输出代码
    newFuncTokens = newFuncTokens + quote(
        {            
            println(DateTime.now())
            $(funcDecl.block.nodes)
        }        
    )

    //返回经过宏处理后的Tokens
    return newFuncTokens
}
