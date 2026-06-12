pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Meta = {}
Meta.__nome = "meter"
Meta.__índice = Elemento

defina_metatabela(Meta, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Meta

