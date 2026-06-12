pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Índice = {}
Índice.__nome = "ol"
Índice.__índice = Elemento

defina_metatabela(Índice, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Índice

