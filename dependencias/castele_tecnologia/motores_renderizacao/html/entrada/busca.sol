pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Busca = {}
Busca.__nome = "input type=\"search\""
Busca.__índice = Elemento

defina_metatabela(Busca, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Busca

