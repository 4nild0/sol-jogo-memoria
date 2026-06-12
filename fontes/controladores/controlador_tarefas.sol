ControladorTarefas = {}
ControladorTarefas.__índice = ControladorTarefas

defina_metatabela(ControladorTarefas, {
  __chame = função(ego, banco)
    se banco == nulo então exiba("Controlador requer uma conexão com o banco.") fim
    retorne defina_metatabela({ banco = banco }, ego)
  fim
})

função ControladorTarefas._obtenha_lista(ego)
  local listaTarefas = ListaTarefas()

  local resultados = ego.banco:busque({
    tabela = "tarefas"
  })

  se resultados ~= nulo então
    para _, linha em obtenha_pares_indexados(resultados) faça
      listaTarefas:acrescente(Tarefa(linha.nome, linha.descrição, linha.estado))
    fim
  fim

  retorne listaTarefas
fim

função ControladorTarefas.índice(ego)
  retorne função()
    local lista = ego:_obtenha_lista()
    terminal.escreva(PáginaInicial({ listaTarefas = lista }):renderize())
    retorne verdadeiro
  fim
fim

função ControladorTarefas.liste(ego)
  retorne função()
    local lista = ego:_obtenha_lista()
    terminal.escreva(PáginaListaTarefas({ listaTarefas = lista }):renderize())
    retorne verdadeiro
  fim
fim

função ControladorTarefas.crie(ego, nome, descrição)
  retorne função()
    ego.banco:insira({
      tabela = "tarefas",
      linhas = { { nome = nome, descrição = descrição, estado = "Pendente" } }
    })
    retorne verdadeiro
  fim
fim

função ControladorTarefas.exiba(ego, nome_tarefa)
  retorne função()
    local resultados = ego.banco:busque({
      tabela = "tarefas",
      onde   = função(linha) retorne linha.nome == nome_tarefa fim
    })

    se resultados == nulo ou #resultados == 0 então
      terminal.escreva("Tarefa não encontrada: " .. nome_tarefa .. "\n")
      retorne falso
    fim

    local t = resultados[1]
    terminal.escreva(
      "Nome: "      .. t.nome      .. "\n" ..
      "Descrição: " .. t.descrição .. "\n" ..
      "Estado: "    .. t.estado    .. "\n"
    )
    retorne verdadeiro
  fim
fim

função ControladorTarefas.atualize(ego, nome_tarefa, alterações)
  retorne função()
    local quantidade = ego.banco:atualize({
      tabela     = "tarefas",
      onde       = função(linha) retorne linha.nome == nome_tarefa fim,
      alterações = alterações
    })
    retorne quantidade > 0
  fim
fim

função ControladorTarefas.exclua(ego, nome_tarefa)
  retorne função()
    local quantidade = ego.banco:exclua_linhas({
      tabela = "tarefas",
      onde   = função(linha) retorne linha.nome == nome_tarefa fim
    })
    retorne quantidade > 0
  fim
fim

retorne ControladorTarefas
