Menu = {}
Menu.__índice = Menu

defina_metatabela(Menu, {
  __chame = função(ego, característica)
    se característica == nulo então
      retorne defina_metatabela({}, ego)
    fim
    retorne defina_metatabela(característica, ego)
  fim
})

retorne Menu
