pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Vídeo = {}
Vídeo.__nome = "video"
Vídeo.__índice = Elemento

defina_metatabela(Vídeo, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Vídeo

