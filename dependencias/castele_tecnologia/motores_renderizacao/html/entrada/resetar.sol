pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Resetar = {}
Resetar.__nome = "input type=\"reset\""
Resetar.__índice = Elemento

defina_metatabela(Resetar, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Resetar

