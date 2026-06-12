pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Data = {}
Data.__nome = "input type=\"date\""
Data.__índice = Elemento

defina_metatabela(Data, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Data

