pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Arquivo = {}
Arquivo.__nome = "input type=\"file\""
Arquivo.__índice = Elemento

defina_metatabela(Arquivo, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Arquivo

