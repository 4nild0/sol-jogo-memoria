BancoDados = {}
BancoDados.__índice = BancoDados

defina_metatabela(BancoDados, {
  __chame = função(ego, credenciais)
    retorne defina_metatabela(credenciais, BancoDados)
  fim
})

função BancoDados.crie_banco_dados(ego, credenciais)
  local arquivo = credenciais.hospedagem .. credenciais.nome_banco .. ".nds"

  se terminal.abra(arquivo, "r") então
    exiba("Catálogo já existe: " .. credenciais.nome_banco)
    retorne verdadeiro
  fim

  local dados = {
    usuários_banco_nds = {},
    esquema_informação = {
      esquemas = {},
      tabelas  = {},
      colunas  = {}
    },
    público = {}
  }

  tabela.insira(dados.usuários_banco_nds, {
    usuário = credenciais.usuário,
    senha   = credenciais.senha,
    papel   = "administrador"
  })

  local função registre_esquema(nome)
    tabela.insira(dados.esquema_informação.esquemas, {
      nome_catálogo = credenciais.nome_banco,
      nome_esquema  = nome
    })
  fim

  registre_esquema("esquema_informação")
  registre_esquema("público")

  local função registre_tabela_sistema(nome)
    tabela.insira(dados.esquema_informação.tabelas, {
      esquema_tabela = "esquema_informação",
      nome_tabela    = nome,
      tipo_tabela    = "VISÃO DE SISTEMA"
    })
  fim

  registre_tabela_sistema("esquemas")
  registre_tabela_sistema("tabelas")
  registre_tabela_sistema("colunas")
  registre_tabela_sistema("usuários_banco_nds")

  local função registre_coluna(nome_tabela, nome_coluna, tipo_dado, posição)
    tabela.insira(dados.esquema_informação.colunas, {
      esquema_tabela  = "esquema_informação",
      nome_tabela     = nome_tabela,
      nome_coluna     = nome_coluna,
      tipo_dado       = tipo_dado,
      posição_ordinal = posição
    })
  fim

  registre_coluna("esquemas", "nome_catálogo", "texto",   1)
  registre_coluna("esquemas", "nome_esquema",  "texto",   2)

  registre_coluna("tabelas", "esquema_tabela", "texto",   1)
  registre_coluna("tabelas", "nome_tabela",    "texto",   2)
  registre_coluna("tabelas", "tipo_tabela",    "texto",   3)

  registre_coluna("colunas", "esquema_tabela",  "texto",  1)
  registre_coluna("colunas", "nome_tabela",     "texto",  2)
  registre_coluna("colunas", "nome_coluna",     "texto",  3)
  registre_coluna("colunas", "tipo_dado",       "texto",  4)
  registre_coluna("colunas", "posição_ordinal", "número", 5)

  registre_coluna("usuários_banco_nds", "usuário", "texto", 1)
  registre_coluna("usuários_banco_nds", "senha",   "texto", 2)
  registre_coluna("usuários_banco_nds", "papel",   "texto", 3)

  se nds.salve(arquivo, dados) então
    exiba("Banco '" .. credenciais.nome_banco .. "' criado com sucesso.")
    retorne verdadeiro
  fim

  exiba("Erro ao criar o banco de dados.")
  retorne falso
fim

função BancoDados.conecte(ego)
  local arquivo = ego.hospedagem .. ego.nome_banco .. ".nds"

  se não terminal.abra(arquivo, "r") então
    exiba("Banco não encontrado: " .. ego.nome_banco)
    retorne nulo
  fim

  local dados = nds.carregue_arquivo(arquivo)

  para _, registro em obtenha_pares_indexados(dados.usuários_banco_nds) faça
    se registro.usuário == ego.usuário e registro.senha == ego.senha então
      ego.dados   = dados
      ego.arquivo = arquivo
      exiba("Conectado ao banco '" .. ego.nome_banco .. "' como '" .. ego.usuário .. "'.")
      retorne ego
    fim
  fim

  exiba("Credenciais inválidas.")
  retorne nulo
fim

função BancoDados.desconecte(ego)
  ego.dados   = {}
  ego.arquivo = nulo
  exiba("Desconectado.")
  retorne verdadeiro
fim

função BancoDados.persista(ego)
  se ego.arquivo == nulo então
    exiba("Erro: sem conexão ativa para persistir.")
    retorne falso
  fim
  retorne nds.salve(ego.arquivo, ego.dados)
fim

função BancoDados.crie_tabela(ego, definição)
  se ego.dados == nulo então
    exiba("Erro: sem conexão ativa.")
    retorne falso
  fim

  local nome_tabela = definição.nome
  local esquema     = definição.esquema ou "público"

  para _, t em obtenha_pares_indexados(ego.dados.esquema_informação.tabelas) faça
    se t.nome_tabela == nome_tabela e t.esquema_tabela == esquema então
      exiba("Tabela já existe: " .. esquema .. "." .. nome_tabela)
      retorne falso
    fim
  fim

  tabela.insira(ego.dados.esquema_informação.tabelas, {
    esquema_tabela = esquema,
    nome_tabela    = nome_tabela,
    tipo_tabela    = "TABELA BASE"
  })

  para posição, coluna em obtenha_pares_indexados(definição.colunas) faça
    tabela.insira(ego.dados.esquema_informação.colunas, {
      esquema_tabela  = esquema,
      nome_tabela     = nome_tabela,
      nome_coluna     = coluna.nome,
      tipo_dado       = coluna.tipo,
      posição_ordinal = posição
    })
  fim

  ego.dados[esquema][nome_tabela] = {}

  ego:persista()
  exiba("Tabela '" .. esquema .. "." .. nome_tabela .. "' criada com sucesso.")
  retorne verdadeiro
fim

função BancoDados.exclua_tabela(ego, nome_tabela, esquema)
  se ego.dados == nulo então retorne falso fim
  esquema = esquema ou "público"

  para índice, t em obtenha_pares_indexados(ego.dados.esquema_informação.tabelas) faça
    se t.nome_tabela == nome_tabela e t.esquema_tabela == esquema então
      tabela.remova(ego.dados.esquema_informação.tabelas, índice)
    fim
  fim

  local sobreviventes = {}
  para _, c em obtenha_pares_indexados(ego.dados.esquema_informação.colunas) faça
    se não (c.nome_tabela == nome_tabela e c.esquema_tabela == esquema) então
      tabela.insira(sobreviventes, c)
    fim
  fim
  ego.dados.esquema_informação.colunas = sobreviventes

  ego.dados[esquema][nome_tabela] = nulo

  ego:persista()
  exiba("Tabela '" .. esquema .. "." .. nome_tabela .. "' excluída.")
  retorne verdadeiro
fim

função BancoDados.insira(ego, requisição)
  se ego.dados == nulo então retorne falso fim

  local esquema     = requisição.esquema ou "público"
  local nome_tabela = requisição.tabela
  local destino     = ego.dados[esquema][nome_tabela]

  se destino == nulo então
    exiba("Tabela não encontrada: " .. esquema .. "." .. nome_tabela)
    retorne falso
  fim

  para _, linha em obtenha_pares_indexados(requisição.linhas) faça
    tabela.insira(destino, linha)
  fim

  ego:persista()
  exiba(#requisição.linhas .. " linha(s) inserida(s) em '" .. nome_tabela .. "'.")
  retorne verdadeiro
fim

função BancoDados.busque(ego, consulta)
  se ego.dados == nulo então retorne nulo fim

  local esquema     = consulta.esquema ou "público"
  local nome_tabela = consulta.tabela
  local fonte       = ego.dados[esquema][nome_tabela]

  se fonte == nulo então
    exiba("Tabela não encontrada: " .. esquema .. "." .. nome_tabela)
    retorne nulo
  fim

  local resultados = {}

  para _, linha em obtenha_pares_indexados(fonte) faça
    local aprovada = verdadeiro
    se consulta.onde ~= nulo então
      aprovada = consulta.onde(linha)
    fim

    se aprovada então
      se consulta.colunas ~= nulo então
        local projeção = {}
        para _, nome_coluna em obtenha_pares_indexados(consulta.colunas) faça
          projeção[nome_coluna] = linha[nome_coluna]
        fim
        tabela.insira(resultados, projeção)
      fim
      se consulta.colunas == nulo então
        tabela.insira(resultados, linha)
      fim
    fim
  fim

  retorne resultados
fim

função BancoDados.atualize(ego, requisição)
  se ego.dados == nulo então retorne falso fim

  local esquema     = requisição.esquema ou "público"
  local nome_tabela = requisição.tabela
  local destino     = ego.dados[esquema][nome_tabela]

  se destino == nulo então
    exiba("Tabela não encontrada: " .. esquema .. "." .. nome_tabela)
    retorne falso
  fim

  local contador = 0
  para _, linha em obtenha_pares_indexados(destino) faça
    se requisição.onde(linha) então
      se requisição.alterações.nome      ~= nulo então linha.nome      = requisição.alterações.nome      fim
      se requisição.alterações.descrição ~= nulo então linha.descrição = requisição.alterações.descrição fim
      se requisição.alterações.estado    ~= nulo então linha.estado    = requisição.alterações.estado    fim
      contador = contador + 1
    fim
  fim

  ego:persista()
  exiba(contador .. " linha(s) atualizada(s) em '" .. nome_tabela .. "'.")
  retorne contador
fim

função BancoDados.exclua_linhas(ego, requisição)
  se ego.dados == nulo então retorne falso fim

  local esquema     = requisição.esquema ou "público"
  local nome_tabela = requisição.tabela
  local destino     = ego.dados[esquema][nome_tabela]

  se destino == nulo então
    exiba("Tabela não encontrada: " .. esquema .. "." .. nome_tabela)
    retorne falso
  fim

  local sobreviventes = {}
  local contador      = 0

  para _, linha em obtenha_pares_indexados(destino) faça
    se requisição.onde(linha) então
      contador = contador + 1
    fim
    se não requisição.onde(linha) então
      tabela.insira(sobreviventes, linha)
    fim
  fim

  ego.dados[esquema][nome_tabela] = sobreviventes

  ego:persista()
  exiba(contador .. " linha(s) excluída(s) de '" .. nome_tabela .. "'.")
  retorne contador
fim

retorne BancoDados
