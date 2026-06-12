pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Parágrafo = {}
Parágrafo.__nome = "p"
Parágrafo.__índice = Elemento

defina_metatabela(Parágrafo, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Parágrafo

