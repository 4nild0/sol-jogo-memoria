pacote.caminho = pacote.caminho .. ";../?.sol"

local Elemento = importe("elemento")
local Atributo = {}
Atributo.__nome = "atributo"
Atributo.__índice = Elemento

defina_metatabela(Atributo, {
    __chame = função(ego, nome, valor)
        retorne defina_metatabela({
            nome = nome,
            valor = valor
        }, ego)
    fim
})

função Atributo.renderize(ego)
    local limpo = Elemento:limpe_html(ego.valor)
    retorne " " .. converta_para_texto(ego.nome) .. "=\"" .. limpo .. "\""
fim

retorne Atributo

