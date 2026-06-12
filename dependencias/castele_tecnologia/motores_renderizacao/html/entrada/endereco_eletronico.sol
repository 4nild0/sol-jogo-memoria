pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local EndereçoEletrônico = {}
EndereçoEletrônico.__nome = "input type=\"email\""
EndereçoEletrônico.__índice = Elemento

defina_metatabela(EndereçoEletrônico, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne EndereçoEletrônico

