pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Progresso = {}
Progresso.__nome = "progress"
Progresso.__índice = Elemento

defina_metatabela(Progresso, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Progresso

