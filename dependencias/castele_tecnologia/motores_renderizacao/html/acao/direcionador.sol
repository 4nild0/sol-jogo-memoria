pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Direcionador = {}
Direcionador.__nome = "a"
Direcionador.__índice = Elemento

defina_metatabela(Direcionador, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Direcionador

