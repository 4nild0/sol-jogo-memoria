pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Seleção = {}
Seleção.__nome = "select"
Seleção.__índice = Elemento

defina_metatabela(Seleção, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Seleção

