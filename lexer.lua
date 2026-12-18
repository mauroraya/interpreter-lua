local input
local start = 1
local current = 1

local function peek()
    return input:sub(current, current)
end

local function isdigit()
    return tonumber(peek(), 10) ~= nil
end

local function number()
    while isdigit() do current = current + 1 end

    local slice = input:sub(start, current)
    local number = tonumber(slice, 10)

    start = current

    return { type = "number", literal = number, lexeme = nil }
end

local function _print()
    if current + #"print" - 1 < #input then
        local slice = input:sub(start, current + #"print" - 1)

        if slice == "print" then
            current = current + #"print"
            start = current

            return { type = "print", literal = nil, lexeme = "print" }
        end
    end
end

local function equal()
    if peek() == "=" then
        current = current + 1
        start = current
        return { type = "equal", literal = nil, lexeme = "=" }
    end
end

local function identifier()
    while peek() ~= " " and current <= #input do current = current + 1 end
    local slice = input:sub(start, current - 1)
    start = current
    return { type = "identifier", literal = slice, lexeme = nil }
end

function lex(_input)
    input = _input

    local tokens = {}

    while current <= #input
    do
        if peek() ~= " " then
            if   isdigit() then table.insert(tokens, number())
            else table.insert(tokens, _print() or equal() or identifier()) end
        else
            current = current + 1
            start = current
        end
    end

    return tokens
end
