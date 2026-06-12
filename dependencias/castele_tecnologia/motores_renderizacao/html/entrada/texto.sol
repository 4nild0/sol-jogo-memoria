pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Texto = {}
Texto.__nome = "input type=\"text\""
Texto.__índice = Elemento

defina_metatabela(Texto, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Texto

