pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Principal = {}
Principal.__nome = "main"
Principal.__índice = Elemento

defina_metatabela(Principal, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Principal

