pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local DataHora = {}
DataHora.__nome = "input type=\"datetime-local\""
DataHora.__índice = Elemento

defina_metatabela(DataHora, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne DataHora

