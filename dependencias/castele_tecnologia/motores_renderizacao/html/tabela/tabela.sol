pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Tabela = {}
Tabela.__nome = "table"
Tabela.__índice = Elemento

defina_metatabela(Tabela, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Tabela

