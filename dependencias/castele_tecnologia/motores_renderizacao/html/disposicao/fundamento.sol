pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Fundamento = {}
Fundamento.__nome = "body"
Fundamento.__índice = Elemento

defina_metatabela(Fundamento, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Fundamento

