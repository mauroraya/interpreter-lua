require "lexer"

local input = "1 = 10 print 1"
local tokens = lex(input)

for i = 1, #tokens, 1 do
    print(string.format(
        "{ type = %s, literal = %s, lexeme = '%s' }",
        tokens[i].type,
        tokens[i].literal,
        tokens[i].lexeme
    ))
end
