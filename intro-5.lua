require "modules/helper"

local lpeg = require "lpeg"
local io = require "io"
local loc = lpeg.locale()

local name = loc.alpha^1
local spaces = loc.space^0
local g = {
    [1] = "sexp",
    sexp = name + "(" * lpeg.V"list" * ")",
    list = (lpeg.V"sexp" * spaces)^0
}

local p = lpeg.P(g)
p = p * -1
print(p:match("a (() (a (b c)))"))