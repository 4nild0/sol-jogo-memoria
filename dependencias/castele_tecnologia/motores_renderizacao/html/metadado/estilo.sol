pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Estilo = {}
Estilo.__nome = "style"
Estilo.__índice = Elemento

defina_metatabela(Estilo, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Estilo

