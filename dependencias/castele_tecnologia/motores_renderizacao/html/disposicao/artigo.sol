pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Artigo = {}
Artigo.__nome = "article"
Artigo.__índice = Elemento

defina_metatabela(Artigo, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Artigo

