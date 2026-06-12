pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Dado = {}
Dado.__nome = "meta"
Dado.__índice = Elemento

defina_metatabela(Dado, {
    __chame = função(ego, propriedades)
        se propriedades então  
            se propriedades.autocontida == nulo então
                propriedades.autocontida = verdadeiro
            fim
            retorne defina_metatabela(Elemento(propriedades), ego)
        fim
        
        local propriedades = {}
        propriedades.autocontida = verdadeiro
        retorne defina_metatabela(Elemento(propriedades), ego)
    fim
})

retorne Dado

