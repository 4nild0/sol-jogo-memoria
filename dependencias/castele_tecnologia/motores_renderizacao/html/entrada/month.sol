pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Mês = {}
Mês.__nome = "input type=\"month\""
Mês.__índice = Elemento

defina_metatabela(Mês, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Mês

