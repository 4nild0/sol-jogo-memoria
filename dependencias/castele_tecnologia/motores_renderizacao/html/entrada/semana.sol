pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Semana = {}
Semana.__nome = "input type=\"week\""
Semana.__índice = Elemento

defina_metatabela(Semana, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Semana

