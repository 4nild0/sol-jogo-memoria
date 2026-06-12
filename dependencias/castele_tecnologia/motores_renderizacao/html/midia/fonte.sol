pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Fonte = {}
Fonte.__nome = "source"
Fonte.__índice = Elemento

defina_metatabela(Fonte, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Fonte

