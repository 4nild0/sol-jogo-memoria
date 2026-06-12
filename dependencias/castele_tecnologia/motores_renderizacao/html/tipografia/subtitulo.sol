pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Subtítulo = {}
Subtítulo.__nome = "h2"
Subtítulo.__índice = Elemento

defina_metatabela(Subtítulo, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Subtítulo

