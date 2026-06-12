pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Marcação = {}
Marcação.__nome = "input type=\"checkbox\""
Marcação.__índice = Elemento

defina_metatabela(Marcação, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Marcação

