pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Avanço = {}
Avanço.__nome = "input type=\"submit\""
Avanço.__índice = Elemento

defina_metatabela(Avanço, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Avanço

