pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Seção = {}
Seção.__nome = "section"
Seção.__índice = Elemento

defina_metatabela(Seção, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Seção

