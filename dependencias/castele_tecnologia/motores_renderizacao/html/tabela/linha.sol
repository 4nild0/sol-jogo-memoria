pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Linha = {}
Linha.__nome = "tr"
Linha.__índice = Elemento

defina_metatabela(Linha, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Linha

