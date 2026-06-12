pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Célula = {}
Célula.__nome = "td"
Célula.__índice = Elemento

defina_metatabela(Célula, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Célula

