macro package attr_log

import std.ast.*
import std.collection.*

//添加调用日志的属性宏
public macro LogFunc(attrs: Tokens, input: Tokens): Tokens {
    //把入参转换为函数声明，这里假设该宏一定用在函数上
    let funcDecl = (parseDecl(input) as FuncDecl).getOrThrow()

    //表示转换后新函数的Tokens，这里先生成函数返回值类型前的部分
    var newFuncTokens = quote(
        $(funcDecl.modifiers) func $(funcDecl.identifier)($(funcDecl.funcParams))
    )

    var retTypeOpt: ?TypeNode = None
    try {
        retTypeOpt = funcDecl.declType
    } catch (e: Exception) {
    }

    //根据原函数是否定义了返回值类型确定是否在新函数中也加上返回值类型
    if (let Some(retType) <- retTypeOpt) {
        newFuncTokens = newFuncTokens + quote(
            :$retType
        )
    }

    //根据属性判断输出类型
    let outputType = checkOutputType(attrs)

    //根据输出类型创建输出日志的Tokens
    let outPutTokens = buildOutPutTokens(outputType, funcDecl.identifier, funcDecl.funcParams)

    //函数体部分，在原来的函数体前面加上了输出日志的Tokens
    newFuncTokens = newFuncTokens + quote(
        {            
            $outPutTokens
            $(funcDecl.block.nodes)
        }        
    )

    //返回经过宏处理后的Tokens
    return newFuncTokens
}

//生成输出日志到控制台的tokens
func buildLog2ConsoleTokens(funcName: Token, funcParamList: ArrayList<FuncParam>): Tokens {
    //表示日志输出的tokens
    var logTokens = Tokens()

    //调用函数名称的日志模版
    let logFuncName = "Function:" + funcName.value

    //把函数名称和调用时间的日志加入到logTokens
    logTokens = logTokens + quote(
        println($logFuncName)
        println("Call Time:" + DateTime.now().toString())        
    )

    //遍历函数参数，把参数输出的token添加到logTokens中
    for (funcParam in funcParamList) {
        //参数名称
        let paramName = funcParam.identifier

        //参数名称和对应的参数值输出模版
        let paramLog = paramName.value + ":\${(" + paramName.value + " as ToString).getOrThrow()}"

        //构造该参数输出对应的tokens
        let macroParam = quote(
            if ($paramName is ToString) {
                println($paramLog)
            }
        )
        logTokens = logTokens + macroParam
    }
    return logTokens
}

//生成输出日志到文件的tokens
func buildLog2FileTokens(funcName: Token, funcParamList: ArrayList<FuncParam>) {
    //表示日志输出的tokens
    var logTokens = Tokens()

    //调用函数名称的日志模版，注意最后的回车换行，这里是两个反斜线
    let logFuncName = "Function:" + funcName.value + "\\r\\n"

    //把函数名称和时间的日志添加到StringBuilder，然后加入到logTokens
    logTokens = logTokens + quote(
        let  sbLog = StringBuilder()
        sbLog.append($logFuncName)
        sbLog.append("Call Time:" + DateTime.now().toString() + "\r\n")        
    )

    //遍历函数参数，把参数输出的日志添加到StringBuilder，然后加入到logTokens
    for (funcParam in funcParamList) {
        //参数名称
        let paramName = funcParam.identifier

        //参数名称和对应的参数值输出模版
        let paramLog = paramName.value + ":\${(" + paramName.value + " as ToString).getOrThrow()}\\r\\n"

        //构造该参数输出对应的tokens
        let macroParam = quote(
            if ($paramName is ToString) {
                sbLog.append($paramLog)
            }
        )
        logTokens = logTokens + macroParam
    }

    //把StringBuilder的内容输出到当前目录下的日志文件中，日志文件名称为当前日期
    logTokens = logTokens + quote(
        let fileName = getWorkingDirectory().toString() + "/" + DateTime.now().format("yyyyMMdd") +".log"
        let sw = StringWriter(File(fileName,OpenMode.Append))
        sw.write(sbLog)
        sw.flush()
    )

    return logTokens
}

//根据输出类型配置创建输出tokens
func buildOutPutTokens(outPutType: OutPutType, funcName: Token, funcParamList: ArrayList<FuncParam>): Tokens {
    match (outPutType) {
        case OutPutType.ALL =>
            //输出类型为ALl，就同时输出到控制台和日志文件
            return buildLog2ConsoleTokens(funcName, funcParamList) + buildLog2FileTokens(funcName,
            funcParamList)
        case OutPutType.LOGFILE => return buildLog2FileTokens(funcName, funcParamList)
        case _ => return buildLog2ConsoleTokens(funcName, funcParamList)
    }
}

//判断输出类型
func checkOutputType(attrs: Tokens): OutPutType {
    var isConsole = false
    var isLogFile = false

    for (item in attrs) {
        //如果包含字符串CONSOLE就设置isConsole为true
        if (item.value.toAsciiUpper() == "CONSOLE") {
            isConsole = true
        } else if (item.value.toAsciiUpper() == "LOGFILE") { //如果包含字符串LOGFILE就设置isLogFile为true
            isLogFile = true
        }
    }

    //同时输出到控制台和日志文件
    if (isConsole && isLogFile) {
        return OutPutType.ALL
    } else if (isConsole) { //输出到控制台
        return OutPutType.CONSOLE
    } else { //输出到日志文件
        return OutPutType.LOGFILE
    }
}

//输出类型
enum OutPutType {
    CONSOLE | LOGFILE | ALL
}
