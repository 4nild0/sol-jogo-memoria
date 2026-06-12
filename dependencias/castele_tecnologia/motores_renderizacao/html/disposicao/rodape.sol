pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Rodapé = {}
Rodapé.__nome = "footer"
Rodapé.__índice = Elemento

defina_metatabela(Rodapé, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Rodapé

