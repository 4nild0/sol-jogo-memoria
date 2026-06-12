pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Imagem = {}
Imagem.__nome = "input type=\"image\""
Imagem.__índice = Elemento

defina_metatabela(Imagem, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Imagem

