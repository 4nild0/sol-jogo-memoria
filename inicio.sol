execute_arquivo("dependencias/autocarregamento.sol")

local Aplicação = importe("castele_tecnologia.aplicacao.aplicacao")
local Roteador = importe("castele_tecnologia.aplicacao.valores.roteador")
local Fundamento = importe("castele_tecnologia.aplicacao.elementos.disposicao.fundamento")
local Principal = importe("castele_tecnologia.aplicacao.elementos.disposicao.principal")
local Texto = importe("castele_tecnologia.aplicacao.elementos.tipografia.texto")

local Rotas = importe("configuracoes.rotas")

local MinhaAplicação = {}
MinhaAplicação.__nome = "MinhaAplicação"
MinhaAplicação.__índice = Aplicação

defina_metatabela(MinhaAplicação, {
  __chame = função(ego, propriedades)
    retorne defina_metatabela({
      idioma = "pt-br",
      título = "Castele Tecnologia",
      roteador = Roteador(
        Rotas,
        "inicio"
      ),
    }, ego)
  fim
})

retorne MinhaAplicação()
