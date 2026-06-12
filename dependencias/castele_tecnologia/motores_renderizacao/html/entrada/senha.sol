pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Senha = {}
Senha.__nome = "input type=\"password\""
Senha.__índice = Elemento

defina_metatabela(Senha, {
    __chame = função(ego, propriedades)
        retorne defina_metatabela(Elemento(propriedades ou {}), ego)
    fim
})

retorne Senha

