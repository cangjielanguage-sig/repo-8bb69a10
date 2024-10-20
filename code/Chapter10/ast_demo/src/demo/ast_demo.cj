package demo

import std.ast.*
import std.io.*
import std.fs.*
import std.collection.*

main() {
    let codeFilePath: String = "./com/demo.cj"

    //获取文件节点
    let fileNode = getFileNode(codeFilePath)
    let decls = fileNode.decls

    //遍历文件节点每一个声明，输出对应的接口
    for (decl in decls) {
        print(getDeclInterface(decl))
    }
}

//获取表示声明接口的字符串，这里只处理函数和类
func getDeclInterface(decl: Decl): String {
    if (decl is FuncDecl) {
        return getFuncDeclInterface((decl as FuncDecl).getOrThrow())
    } else if (decl is ClassDecl) {
        return getClsDeclInterface((decl as ClassDecl).getOrThrow())
    }
    return ""
}

//获取表示类接口的字符串
func getClsDeclInterface(clsDecl: ClassDecl): String {
    //如果不是public修饰，直接返回
    if (!isPublic(clsDecl.modifiers.toTokens())) {
        return ""
    }

    let sb = StringBuilder("public class ")

    sb.append(clsDecl.identifier.value)

    //获取所有的父类型
    let supList = clsDecl.superTypes
    if (supList.size != 0) {
        sb.append(" <: ")
        var firstSuper = true

        //输出每一个父类型，多个父类型之间使用&符号连接
        for (superType in supList) {
            if (firstSuper) {
                firstSuper = false
            } else {
                sb.append(" & ")
            }
            sb.append(getTypeString(superType))
        }
    }

    sb.append("{ \r\n")

    for (decl in clsDecl.body.decls) {
        sb.append(getDeclInterface(decl))
    }

    sb.append("} \r\n")

    return sb.toString()
}

//获取表示函数接口的字符串
func getFuncDeclInterface(funcDecl: FuncDecl): String {
    //如果不是public修饰，直接返回
    if (!isPublic(funcDecl.modifiers.toTokens())) {
        return ""
    }

    let sb = StringBuilder("public ")
    let funcName = funcDecl.identifier.value

    //如果是构造函数，就不生成func关键字，否则就生成
    if (funcName != "init") {
        sb.append("func ")
    }
    sb.append(funcName)
    sb.append("(")
    let paramList = funcDecl.funcParams
    var firstParam = true

    //遍历每一个参数
    for (param in paramList) {
        if (firstParam) {
            firstParam = false
        } else {
            sb.append(",")
        }
        sb.append(param.identifier.value)
        sb.append(": ")
        sb.append(getTypeString(param.paramType))
    }
    sb.append(")")

    var funcTypeOpt: ?TypeNode = None

    try {
        funcTypeOpt = funcDecl.declType
    } catch (e: Exception) {
    }
    //如果有返回值类型
    if (let Some(funcType) <- funcTypeOpt) {
        sb.append(": ")
        sb.append(getTypeString(funcType))
    }

    sb.append("\r\n")
    sb.toString()
}

//获取表示类型的字符串。这里只处理基本数据类型和引用类型
func getTypeString(objType: TypeNode): String {
    if (objType is PrimitiveType) {
        let primitiveType = (objType as PrimitiveType).getOrThrow()
        return primitiveType.keyword.value
    } else if (objType is RefType) {
        let refType = (objType as RefType).getOrThrow()
        var typeString = refType.identifier.value
        let args = refType.typeArguments
        if (args.size != 0) {
            typeString = typeString + "<"
            var firstArg = true
            for (arg in args) {
                if (firstArg) {
                    firstArg = false
                } else {
                    typeString = typeString + ", "
                }
                typeString = typeString + getTypeString(arg)
            }
            typeString = typeString + ">"
        }
        return typeString
    } else {
        objType.toTokens().toString()
    }
}

//修饰词中是否包含public
func isPublic(modifyList: Tokens) {
    for (modify in modifyList) {
        if (modify.value == "public") {
            return true
        }
    }
    return false
}

//根据给定的源文件路径，获取该源文件代码表示的文件节点
func getFileNode(codeFilePath: String) {
    //文件对象
    let file: File = File(codeFilePath, OpenOption.Open(true, false))

    //按照字符串格式读取文件内容的对象
    let reader: StringReader<File> = StringReader(file)

    //读取文件内容
    let srcCode = reader.readToEnd()

    //生成文件内容对应的tokens
    let tokens: Tokens = cangjieLex(srcCode)

    //生成文件节点对象
    return parseProgram(tokens)
}
