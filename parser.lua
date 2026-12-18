local tokens
local current = 1

function parse(_tokens)
    tokens = _tokens

    local statements = {}

    while current < #tokens
    do
        table.insert(statements, statement())
    end

    return statements
end

function eof()
    return current > #tokens
end

function peek()
    if not eof() then
        return tokens[current]
    end
end

function advance()
    if current + 1 <= #tokens then
        current = current + 1
    end
end

function match(type)
    local token = peek()

    if token.type == type then
        advance()
        return token
    end
end

function statement()
    return assignment() or _print()
end

function assignment()
    local lhs = identifier() or number()

    if lhs and match("equal") then
        local rhs = number()

        if rhs then
            return { type = "assignment", key = lhs.literal, value = rhs.literal }
        end
    end
end

function _print()
    if match("print") then
        local token = identifier() or number()
        return { type = "print", key = token.literal }
    end
end

function identifier()
    return match("identifier")
end

function number()
    return match("number")
end
