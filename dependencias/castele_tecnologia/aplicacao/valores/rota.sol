Rota = {}
Rota.__índice = Rota

defina_metatabela(Rota, {
  __chame = função(ego, nome, diretório, retorno)
    retorne defina_metatabela({
        nome = nome,
        diretório = diretório,
        retorno
    }, ego)
  fim
})

retorne Rota
