pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Telefone = {}
Telefone.__nome = "input type=\"tel\""
Telefone.__índice = Elemento

defina_metatabela(Telefone, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Telefone

