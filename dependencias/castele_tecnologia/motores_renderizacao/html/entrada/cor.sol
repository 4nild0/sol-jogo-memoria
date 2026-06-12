pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Cor = {}
Cor.__nome = "input type=\"color\""
Cor.__índice = Elemento

defina_metatabela(Cor, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Cor

