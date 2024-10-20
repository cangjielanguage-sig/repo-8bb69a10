macro package in_call

import std.ast.*

//把变量输出到控制台的宏
public macro Log2Console(input: Tokens): Tokens {
    quote(
        if ($input is ToString) {
            println(($input as ToString).getOrThrow())
        }
    )
}

//在函数的开始部分添加输出当前时间代码的宏
public macro LogFunc(input: Tokens): Tokens {
    //把入参转换为函数声明，这里假设该宏一定用在函数上
    let funcDecl = (parseDecl(input) as FuncDecl).getOrThrow()

    //表示转换后的新函数Tokens，这里先生成函数返回值类型前的部分
    var newFuncTokens = quote(
        $(funcDecl.modifiers) func $(funcDecl.identifier)($(funcDecl.funcParams))
    )

    var retTypeOpt: ?TypeNode = None
    try {
        retTypeOpt = funcDecl.declType
    } catch (e: Exception) {
    }

    //根据原函数是否定义了返回值类型确定是否在新函数也加上返回值类型
    if (let Some(retType) <- retTypeOpt) {
        newFuncTokens = newFuncTokens + quote(
            :$retType
        )
    }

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
