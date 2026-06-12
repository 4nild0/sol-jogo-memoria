pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Local = {}
Local.__nome = "input type=\"url\""
Local.__índice = Elemento

defina_metatabela(Local, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Local

