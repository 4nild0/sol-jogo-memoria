pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Ícone = {}
Ícone.__nome = "svg"
Ícone.__índice = Elemento

defina_metatabela(Ícone, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Ícone

