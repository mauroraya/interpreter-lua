require "lexer"
require "parser"
require "interpreter"

local input = "print 10"
local tokens = lex(input)
local statements = parse(tokens)
interpret(statements)
