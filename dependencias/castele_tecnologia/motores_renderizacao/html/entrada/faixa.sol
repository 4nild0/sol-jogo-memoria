pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Faixa = {}
Faixa.__nome = "input type=\"range\""
Faixa.__índice = Elemento

defina_metatabela(Faixa, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Faixa

