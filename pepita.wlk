object pepita {
  var energia = 100
  
  method volar(distancia) {
    energia = energia - 10 - distancia / 10
  }

  method descansar() {
    energia = energia + 10
  }

  method cansada() {
    return energia < 30
  }

  method comer(alimento) {
    energia = energia + alimento.energiaQueAporta()
  }
}

object alpiste {
  method energiaQueAporta() {
    return 25
  }
}

object manzana {
  const base = 20
  var madurez = 1

  method madurar() {
    madurez = madurez + 1
  }

  method energiaQueAporta() {
    return base * self._multiplicador()
  }

  method _multiplicador() { 
    return if (madurez < 3) madurez else 0
  }
  }

  object pepon {
  var energia = 30
  
  method volar(kilometros) {
    energia = energia - 20 - kilometros * 2
  }

  method descansar() {
    energia = energia + 10
  }

  method cansado() {
    return energia < 34
  }

  method comer(alimento) {
    energia = energia + alimento.energiaQueAporta()/2
  }
  }

object rebeca {
  var ave = pepita

  var cenas = 0

  method alimentar(alimento) {
    ave.comer(alimento)
    cenas = cenas + 1
  }

  method entrenar(_ave) {
    ave = _ave
    cenas = 0
  }

  method cenas() {
    return cenas
  }
}

/*
Ejercicio 6:

1. 
  Metodos de consulta:
    - cansada()
    - cansado()
    - cenas()
    - energiaQueAporta()
    - _multiplicador()

  Metodos de orden:
    - volar()
    - comer(alimento)
    - descansar()
    - madurar()
    - alimentar(alimento)
    - entrenar(_ave)

2. 
  a) 
    - energiaQueAporta() (emisor pepita() o pepon())
    - alimentar(alimento) (emisor rebeca())
    - ave.comer(alimento) (emisor rebeca())
  
  b)
    Tipo alimento: alpiste y manzana
    Tipo ave: pepita() y pepon()

  c) 
    El tipo alimento es implementado por los objetos pepita() y pepon() y el tipo
    ave es implementado por el objeto rebeca().
*/