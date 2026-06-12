pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Botão = {}
Botão.__nome = "button"
Botão.__índice = Elemento

defina_metatabela(Botão, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Botão

