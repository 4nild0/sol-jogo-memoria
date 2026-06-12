pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Título = {}
Título.__nome = "h1"
Título.__índice = Elemento

defina_metatabela(Título, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Título

