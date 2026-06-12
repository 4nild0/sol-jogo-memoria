PáginaListaTarefas = {}
PáginaListaTarefas.__índice = PáginaListaTarefas

defina_metatabela(PáginaListaTarefas, {
  __chame = função(ego, propriedades)
    retorne defina_metatabela(propriedades ou {}, ego)
  fim
})

função PáginaListaTarefas.renderize(ego)
  se ego.listaTarefas == nulo ou ego.listaTarefas:tamanho() == 0 então
    retorne "Nenhuma tarefa cadastrada.\n"
  fim

  local saída = "=== Lista de Tarefas ===\n"
  para índice, tarefa em obtenha_pares_indexados(ego.listaTarefas.itens) faça
    saída = saída .. índice .. ". [" .. tarefa.estado .. "] "
              .. tarefa.nome .. " — " .. tarefa.descrição .. "\n"
  fim
  retorne saída
fim

retorne PáginaListaTarefas
