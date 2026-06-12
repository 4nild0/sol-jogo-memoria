chame_protegido(BancoDados:crie_banco_dados(credenciais))

local banco = BancoDados(credenciais):conecte()

se banco == nulo então
  exiba("Não foi possível conectar ao banco.")
  retorne
fim

banco:crie_tabela({
  nome    = "tarefas",
  esquema = "público",
  colunas = {
    { nome = "nome",      tipo = "texto" },
    { nome = "descrição", tipo = "texto" },
    { nome = "estado",    tipo = "texto" }
  }
})

local existentes = banco:busque({ tabela = "tarefas" })

se existentes == nulo ou #existentes == 0 então
  banco:insira({
    tabela = "tarefas",
    linhas = {
      { nome = "Criar Banco de Dados", descrição = "Inicializar o .nds",           estado = "Concluído" },
      { nome = "Criar Tabela",         descrição = "Tabela de tarefas",             estado = "Concluído" },
      { nome = "Implementar Busca",    descrição = "Filtros por campo e valor",     estado = "Pendente"  },
      { nome = "Implementar Rotas",    descrição = "Ligar roteador ao controlador", estado = "Pendente"  }
    }
  })
fim
