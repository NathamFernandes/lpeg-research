require "modules/helper"

local lpeg = require "lpeg"
local locale = lpeg.locale()

print(">>> Capture (lpeg.C)\n")
print("> Captura de primeira palavra em texto ")

local first_p = locale.space^0 * locale.alpha^1
local first_s = io.read()

testar(anchored_match(first_p, first_s), anchored_match(first_p, first_s))

print("> Captura de índices que iniciam as palavras em um texto")

local space = locale.space^0
local word = locale.alpha^1
local second_p = (space * lpeg.Cp() * word)^0
local second_s = io.read()
local resultados = { anchored_match(second_p, second_s) }
local saida = table.concat(resultados, ", ")

testar(#resultados > 0, saida)
