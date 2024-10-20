macro package demo.first

import std.ast.*

//生成函数头部分的宏
public macro CreateFuncHead(newTokens: Tokens, funcDecl: Tokens): Tokens {
    quote(
        $newTokens = quote(
            \$($funcDecl.modifiers) func \$($funcDecl.identifier)(\$($funcDecl.funcParams))
        )

        var retTypeOpt: ?TypeNode = None
        try {
            retTypeOpt = funcDecl.declType
        } catch (e: Exception) {
        }

        if(let Some(retType) <- retTypeOpt){
            $newTokens = $newTokens + quote(
                :\$retType
            )
        }
    )
}
