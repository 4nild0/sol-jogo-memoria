CredenciaisBancoDados = {}
CredenciaisBancoDados.__índice = CredenciaisBancoDados

defina_metatabela(CredenciaisBancoDados, {
  __chame = função(ego, hospedagem, usuário, senha, nome_banco)
    retorne defina_metatabela({
      hospedagem   = hospedagem,
      usuário      = usuário,
      senha        = senha,
      nome_banco   = nome_banco
    }, CredenciaisBancoDados)
  fim
})

retorne CredenciaisBancoDados
