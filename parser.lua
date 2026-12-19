local tokens
local current = 1

local function eof()
    return current > #tokens
end

local function peek()
    if not eof() then
        return tokens[current]
    end
end

local function advance()
    if current + 1 <= #tokens then
        current = current + 1
    end
end

local function match(type)
    local token = peek()

    if token.type == type then
        advance()
        return token
    end
end

local function identifier()
    return match("identifier")
end

local function number()
    return match("number")
end

local function assignment()
    local lhs = identifier() or number()

    if lhs and match("equal") then
        local rhs = number()

        if rhs then
            return { type = "assignment", key = lhs.literal, value = rhs.literal }
        end
    end
end

local function _print()
    if match("print") then
        local token = identifier() or number()
        return { type = "print", value = token.literal }
    end
end

local function statement()
    return assignment() or _print()
end

function parse(_tokens)
    tokens = _tokens

    local statements = {}

    while current < #tokens
    do
        table.insert(statements, statement())
    end

    return statements
end
