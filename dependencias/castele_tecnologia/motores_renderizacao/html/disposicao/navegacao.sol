pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Navegação = {}
Navegação.__nome = "nav"
Navegação.__índice = Elemento

defina_metatabela(Navegação, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Navegação

