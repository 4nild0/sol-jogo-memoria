pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Hora = {}
Hora.__nome = "input type=\"hora\""
Hora.__índice = Elemento

defina_metatabela(Hora, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Hora

