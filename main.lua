require "lexer"
require "parser"

local input = "print 10"
local tokens = lex(input)

for i = 1, #tokens do
    print(string.format(
        "{ type = %s, literal = %s, lexeme = '%s' }",
        tokens[i].type,
        tokens[i].literal,
        tokens[i].lexeme
    ))
end

local statements = parse(tokens)

for i = 1, #statements do
    print(string.format("{ type = %s }", statements[i].type))
end
