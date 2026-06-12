pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Robusto = {}
Robusto.__nome = "strong"
Robusto.__índice = Elemento

defina_metatabela(Robusto, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Robusto

