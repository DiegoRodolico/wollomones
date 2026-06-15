class Wollomon {
    const nivel = 0
    const puntosSalud = 0
    const property ataques = []

    method puedeAtacar(){
      return puntosSalud > 10
    }
    method aprenderAtaque(nuevoAtaque){
      ataques.add(nuevoAtaque)
    }
}
class Ataque{
    const danio = 0
    method danio() = danio
}
class Bicho inherits Wollomon {
    method danioEfectuado() = ataques.sum({a=>a.danio()})
}
class Dragon inherits Wollomon {
    const fuegoInterior = 0
    method fuegoInterior() = fuegoInterior
    override method puedeAtacar(){
        return super() and fuegoInterior > 20
    }
    method danioEfectuado(){
      return fuegoInterior + self.danioMejorAtaque()
    }
    method danioMejorAtaque(){
      return ataques.max({a=>a.danio()}).danio()
    }
}
class Electrico inherits Wollomon {
    method estaCargado(){
      return condicionClimatica.humedad() > 97
    }
    override method puedeAtacar(){
      return super() and self.estaCargado()
    }
    method danioEfectuado(){
      if (self.estaCargado()) ataques.first().danio() else 0
    }

}
object condicionClimatica {
  const humedad = 0
  method humedad() = humedad

}
class Legendario inherits Dragon {
    const insignia = insigniaRoja
    override method danioEfectuado() {
      return super() + insignia.bonusInsignia(self)
    }
}
object insigniaRoja{
  method bonusInsignia(unLegendario){
      if (unLegendario.fuegoInterior() >= 20) return 10 
      else return 5
  }
}
object insigniaAzul{
  method bonusInsignia(unLegendario) = 8
}
object insigniaVerde{
  method bonusInsignia(unLegendario) = 0
}