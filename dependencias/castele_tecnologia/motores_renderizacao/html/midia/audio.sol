pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Áudio = {}
Áudio.__nome = "audio"
Áudio.__índice = Elemento

defina_metatabela(Áudio, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Áudio

