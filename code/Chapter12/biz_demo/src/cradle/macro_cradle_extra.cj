macro package cradle

import std.collection.*
import std.ast.*

//输出到控制台标志
let OUT_PUT_CONSOLE = "CONSOLE"

//输出到日志文件标志
let OUT_PUT_LOGFILE = "LOGFILE"

//日志文件名称格式
let LOGFILE_NAME_FORMAT = "yyyyMMdd"

//构造函数名称
let INIT_FUNC_NAME = "init"

//创建调用原函数前的日志记录tokens
func buildPreExecOriFuncLogTokens(funcName: Token, funcParamList: ArrayList<FuncParam>) {
    let funcLog = "----------------Function Name : " + funcName.value + " --------------\\r\\n"
    let callLog = "Call time :\${DateTime.now()} \\r\\n"
    var macroPreLog = quote(
        let macro_log_item_list = StringBuilder()
        macro_log_item_list.append($funcLog)
        macro_log_item_list.append($callLog)        
    )

    if (funcParamList.size > 0) {
        let paramListLog = "Parameter list: \\r\\n"
        macroPreLog = macroPreLog + quote(
            macro_log_item_list.append($paramListLog)
        )
    }

    for (funcParam in funcParamList) {
        let paramName = funcParam.identifier
        let paramLog = paramName.value + ":\${(" + paramName.value + " as ToString).getOrThrow()}\\r\\n"
        let macroParam = quote(
            if ($paramName is ToString) {
               macro_log_item_list.append($paramLog) 
            }
        )
        macroPreLog = macroPreLog + macroParam
    }

    return macroPreLog
}

//创建调用原函数的tokens
func buildCallOriFuncTokens(funcName: Token, funcParamList: ArrayList<FuncParam>) {
    var callOriFunc = quote(let result = $funcName\( )

    var firstParam = true
    for (funcParam in funcParamList) {
        let paramName = funcParam.identifier
        if (firstParam) {
            callOriFunc = callOriFunc + quote($paramName)
            firstParam = false
        } else {
            callOriFunc = callOriFunc + quote(,$paramName)
        }
    }
    callOriFunc = callOriFunc + quote(\))

    return callOriFunc
}

//创建调用原函数后的日志记录tokens
func buildAfterExecOriFuncLogTokens() {
    let endCallLog = "End Call time :\${DateTime.now()} \\r\\n"
    let returnLog = "result:\${(result as ToString).getOrThrow()} \\r\\n"
    let endLine = "---------------------------------------------\\r\\n"
    return quote(
        if (result is ToString) {
            macro_log_item_list.append($returnLog) 
        }
        macro_log_item_list.append($endCallLog) 
        macro_log_item_list.append($endLine) 
    )
}

//创建新函数的定义部分
func buildNewFuncDefine(
    funcModify: Tokens,
    funcName: Token,
    funcParamList: ArrayList<FuncParam>,
    funcReturn: Option<TypeNode>
) {
    if (let Some(value) <- funcReturn) {
        quote(
        $funcModify func $funcName ($funcParamList):$value)
    } else {
        quote(
        $funcModify func $funcName ($funcParamList))
    }
}

//判断输出类型
func checkOutputType(attrs: Tokens): OutPutType {
    var isConsole = false
    var isLogFile = false

    for (item in attrs) {
        if (item.value.toAsciiUpper() == OUT_PUT_CONSOLE) {
            isConsole = true
        } else if (item.value.toAsciiUpper() == OUT_PUT_LOGFILE) {
            isLogFile = true
        }
    }

    if (isConsole && isLogFile) {
        return OutPutType.ALL
    } else if (isConsole) {
        return OutPutType.CONSOLE
    } else {
        return OutPutType.LOGFILE
    }
}

//创建输出到文件的tokens
func buildOutPutFileTokens(): Tokens {
    return quote(
                let fileName = getWorkingDirectory().toString() + "/" + DateTime.now().format($(LOGFILE_NAME_FORMAT)) +".log"
                let sw = StringWriter(File(fileName,OpenMode.Append))
                sw.write(macro_log_item_list)
                sw.flush()
            )
}

//根据输出类型配置创建输出tokens
func buildOutPutTokens(outPutType: OutPutType): Tokens {
    match (outPutType) {
        case OutPutType.ALL => return buildOutPutFileTokens() + quote(
                println(macro_log_item_list)
            )

        case OutPutType.LOGFILE => return buildOutPutFileTokens()

        case _ => return quote(
                println(macro_log_item_list)
            )
    }
}

//非属性宏
public macro Cradle(oriTokens: Tokens): Tokens {
    replaceOriTokens(OutPutType.LOGFILE, oriTokens)
}

//属性宏
public macro Cradle(attrs: Tokens, oriTokens: Tokens): Tokens {
    let outPutType = checkOutputType(attrs)
    replaceOriTokens(outPutType, oriTokens)
}

//替换原始代码的函数
func replaceOriTokens(outPutType: OutPutType, oriTokens: Tokens): Tokens {
    let decl = parseDecl(oriTokens)
    if (decl is FuncDecl) {
        replaceOriFunction(outPutType, oriTokens)
    } else if (decl is MainDecl) {
        replaceOriMainFunction(outPutType, oriTokens)
    } else if (decl is ClassDecl) {
        replaceClass(outPutType, oriTokens)
    } else if (decl is StructDecl) {
        replaceStruct(outPutType, oriTokens)
    } else {
        return oriTokens
    }
}

//替换原始Class
func replaceClass(outPutType: OutPutType, oriTokens: Tokens): Tokens {
    let clsDel = (parseDecl(oriTokens) as ClassDecl).getOrThrow()

    var newBody = Tokens()

    for (nodeDec in clsDel.body.decls) {
        if (nodeDec is FuncDecl) {
            newBody = newBody + replaceOriFunction(outPutType, nodeDec.toTokens())
        } else {
            newBody = newBody + nodeDec.toTokens()
        }
    }

    let newClass = quote(
        $(clsDel.modifiers) class $(clsDel.identifier) {
            $newBody
        }
    )

    return newClass
}

//替换原始Struct
func replaceStruct(outPutType: OutPutType, oriTokens: Tokens): Tokens {
    let structDel = (parseDecl(oriTokens) as StructDecl).getOrThrow()

    var newBody = Tokens()

    for (nodeDec in structDel.body.decls) {
        if (nodeDec is FuncDecl) {
            newBody = newBody + replaceOriFunction(outPutType, nodeDec.toTokens())
        } else {
            newBody = newBody + nodeDec.toTokens()
        }
    }

    let newStruct = quote(
        $(structDel.modifiers) struct $(structDel.identifier) {
            $newBody
        }
    )

    return newStruct
}

//替换main函数
func replaceOriMainFunction(outPutType: OutPutType, oriFunc: Tokens): Tokens {
    let funcMainDel = (parseDecl(oriFunc) as MainDecl).getOrThrow()
    let innerFuncName = Token(TokenKind.IDENTIFIER, "innerMain")

    let funcParamList = funcMainDel.funcParams
    var macroPreLog = buildPreExecOriFuncLogTokens(Token(TokenKind.IDENTIFIER, "main"), funcParamList)

    var callOriFunc = buildCallOriFuncTokens(innerFuncName, funcParamList)

    var macroAfterLog = buildAfterExecOriFuncLogTokens()

    let outPutToken = buildOutPutTokens(outPutType)

    return quote(
        main($funcParamList)
        {
            func $innerFuncName($funcParamList)
            $(funcMainDel.block)

            $macroPreLog
            $callOriFunc
            $macroAfterLog
            $outPutToken          
            return result  
        }
    )
}

//替换普通构造函数
func replaceInitFunc(outPutType: OutPutType, funcDel: FuncDecl, funcName: Token): Tokens {
    let funcParamList = funcDel.funcParams
    var macroPreLog = buildPreExecOriFuncLogTokens(funcName, funcParamList)

    let outPutToken = buildOutPutTokens(outPutType)

    let funcModify = funcDel.modifiers
    let funcBody = funcDel.block.nodes

    return quote(
        $funcModify init ($funcParamList)
        {
            $macroPreLog
            $outPutToken   
            $funcBody
        }
    )
}

//替换普通函数
func replaceCommonFunc(outPutType: OutPutType, funcDel: FuncDecl, funcName: Token): Tokens {
    let funcParamList = funcDel.funcParams

    var macroPreLog = buildPreExecOriFuncLogTokens(funcName, funcParamList)

    var callOriFunc = buildCallOriFuncTokens(funcName, funcParamList)

    var macroAfterLog = buildAfterExecOriFuncLogTokens()

    let outPutToken = buildOutPutTokens(outPutType)

    let funcModify = funcDel.modifiers.toTokens()

    var funcReturn: ?TypeNode = None
    try {
        funcReturn = funcDel.declType
    } catch (e: Exception) {
    }

    let newFuncDef = buildNewFuncDefine(funcModify, funcName, funcParamList, funcReturn)
    return quote(
        $newFuncDef
        {
            func $funcName($funcParamList)
            $(funcDel.block)

            $macroPreLog
            $callOriFunc
            $macroAfterLog
            $outPutToken          
            return result  
        }
    )
}

//替换原始函数
func replaceOriFunction(outPutType: OutPutType, oriFunc: Tokens): Tokens {
    let funcDel = (parseDecl(oriFunc) as FuncDecl).getOrThrow()
    let funcName = funcDel.identifier

    if (funcName.value == INIT_FUNC_NAME) {
        replaceInitFunc(outPutType, funcDel, funcName)
    } else {
        replaceCommonFunc(outPutType, funcDel, funcName)
    }
}

//输出类型
enum OutPutType {
    CONSOLE | LOGFILE | ALL
}
