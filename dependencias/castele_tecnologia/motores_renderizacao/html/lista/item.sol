pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Item = {}
Item.__nome = "li"
Item.__índice = Elemento

defina_metatabela(Item, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Item

