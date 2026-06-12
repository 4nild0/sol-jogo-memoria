pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Identificador = {}
Identificador.__nome = "label"
Identificador.__índice = Elemento

defina_metatabela(Identificador, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Identificador

