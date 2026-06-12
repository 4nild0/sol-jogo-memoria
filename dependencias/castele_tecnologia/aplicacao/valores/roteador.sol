Roteador = {}
Roteador.__índice = Roteador

defina_metatabela(Roteador, {
  __chame = função(ego, rotas, rota_inicial)

    se rotas == nulo então 
      rotas = {
        inicio = {
          nome = "inicio",
          endereço = "inicio",
          responda = função() exiba("Olá Mundo!") fim
        }
      }
    fim
    se rota_inicial == nulo então rota_inicial = "inicio" fim
    
    retorne defina_metatabela({
      rota_inicial = rota_inicial,
      rota_atual = rotas[rota_inicial].nome,
      rota_anterior = nulo,
      rotas = rotas
    }, Roteador)
  fim
})

função Roteador.adicione_rota(ego, rota)
  se rota.nome == nulo    então exiba("Campo obrigatório: nome da rota")    retorne fim
  se rota.endereço == nulo então exiba("Campo obrigatório: endereço da rota") retorne fim
  se rota.responda == nulo então exiba("Campo obrigatório: responda") retorne fim

  ego.rotas[rota.nome] = {
    endereço     = rota.endereço,
    responda = rota.responda
  }
fim

função Roteador.navegue(ego, nome_rota)
  se nome_rota == nulo então
    rota = ego.rotas[ego.rota_inicial]
    ego.rota_anterior = ego.rota_atual
    ego.rota_atual = rota.endereço
    retorne rota.responda()
  fim

  local rota = ego.rotas[nome_rota]

  se rota == nulo e nome_rota ~= nulo então
    exiba("Rota não encontrada: " .. nome_rota)
    retorne falso
  fim

  ego.rota_anterior = ego.rota_atual
  ego.rota_atual = rota.endereço

  retorne rota.responda()
fim

retorne Roteador
