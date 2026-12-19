local statements
local current = 1
local epoch
local variables = {}

local function eof()
    return current > #statements
end

local function peek()
    if not eof() then
        return statements[current]
    end
end

local function assignment()
    local fake_key = peek().key

    if type(peek().key) == "number" then
        epoch = os.time()
        fake_key = string.format("%s_%s", epoch, peek().key)
    end

    variables[fake_key] = {
        key = peek().key,
        value = peek().value
    }
end

local function _print()
    local fake_key = peek().value

    if type(peek().value) == "number" then
        fake_key = string.format("%s_%s", epoch, peek().value)
    end

    local item = variables[fake_key]

    if item ~= nil then print(item.value)
    else print(peek().value) end
end

function interpret(_statements)
    statements = _statements

    while current <= #statements
    do
        if peek().type == "assignment" then assignment()
        elseif peek().type == "print" then _print() end

        current = current + 1
    end

    return statements
end
