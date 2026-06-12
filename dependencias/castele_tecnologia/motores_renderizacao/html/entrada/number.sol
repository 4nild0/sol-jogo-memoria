pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Número = {}
Número.__nome = "input type=\"number\""
Número.__índice = Elemento

defina_metatabela(Número, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Número

