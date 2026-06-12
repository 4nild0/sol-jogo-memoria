pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Cabeçalho = {}
Cabeçalho.__nome = "head"
Cabeçalho.__índice = Elemento

defina_metatabela(Cabeçalho, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Cabeçalho

