pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Lateral = {}
Lateral.__nome = "aside"
Lateral.__índice = Elemento

defina_metatabela(Lateral, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Lateral

