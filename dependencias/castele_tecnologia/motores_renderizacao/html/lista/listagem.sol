pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Listagem = {}
Listagem.__nome = "ul"
Listagem.__índice = Elemento

defina_metatabela(Listagem, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Listagem

