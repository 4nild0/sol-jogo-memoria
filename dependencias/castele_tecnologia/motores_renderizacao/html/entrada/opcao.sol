pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Opção = {}
Opção.__nome = "option"
Opção.__índice = Elemento

defina_metatabela(Opção, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Opção

