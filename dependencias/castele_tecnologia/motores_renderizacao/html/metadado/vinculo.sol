pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Vínculo = {}
Vínculo.__nome = "link"
Vínculo.__índice = Elemento

defina_metatabela(Vínculo, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Vínculo

