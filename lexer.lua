local input
local start = 1
local current = 1

function lex(_input)
    input = _input

    local tokens = {}

    while current <= string.len(input)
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

function peek()
    return input:sub(current, current)
end

function isdigit()
    return tonumber(peek(), 10) ~= nil
end

function number()
    while isdigit() do current = current + 1 end

    local slice = input:sub(start, current)
    local number = tonumber(slice, 10)

    start = current

    return { type = "number", literal = number, lexeme = nil }
end

function _print()
    if current + string.len("print") - 1 < string.len(input) then
        local slice = input:sub(start, current + string.len("print") - 1)

        if slice == "print" then
            current = current + string.len("print")
            start = current

            return { type = "print", literal = nil, lexeme = "print" }
        end
    end
end

function equal()
    if peek() == "=" then
        current = current + 1
        start = current
        return { type = "equal", literal = nil, lexeme = "=" }
    end
end

function identifier()
    while peek() ~= " " do current = current + 1 end
    local slice = input:sub(start, current - 1)
    start = current
    return { type = "identifier", literal = slice, lexeme = nil }
end
