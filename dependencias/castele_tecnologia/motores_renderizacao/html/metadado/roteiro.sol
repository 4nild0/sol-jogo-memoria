pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Roteiro = {}
Roteiro.__nome = "script"
Roteiro.__índice = Elemento

defina_metatabela(Roteiro, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Roteiro

