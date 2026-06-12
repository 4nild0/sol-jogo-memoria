pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Demilitador = {}
Demilitador.__nome = "div"
Demilitador.__índice = Elemento

defina_metatabela(Demilitador, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Demilitador

