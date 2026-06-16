class Wollomon {
    var nivel = 0
    var puntosSalud = 0
    const property ataques = []
    method consultarPuntosSalud() = puntosSalud
    method curar(unaCantidad){puntosSalud += unaCantidad}
    method consultarNivel() = nivel
    method puedeAtacar(){
      return puntosSalud > 10
    }
    method aprenderAtaque(nuevoAtaque){
      ataques.add(nuevoAtaque)
    }
    method atacar(unWollomon){
      if (self.puedeAtacar())
      unWollomon.recibeDanio(self)
      self.efectosPostCombate()
    } 
    method recibeDanio(unWollomon){
       puntosSalud -= unWollomon.danioEfectuado()
    }
    method efectosPostCombate()
    method pocaVida() = puntosSalud < 50
}
class Ataque{
    const danio = 0
    method danio() = danio
}
class Bicho inherits Wollomon {
    method danioEfectuado() = ataques.sum({a=>a.danio()})
    override method efectosPostCombate(){nivel += 10}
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
    override method efectosPostCombate(){nivel += (fuegoInterior/2)}
}
class Electrico inherits Wollomon {
    method estaCargado(){
      return condicionClimatica.humedad() > 97
    }
    override method puedeAtacar(){
      return super() and self.estaCargado()
    }
    method danioEfectuado(){
      if (self.estaCargado()) return ataques.first().danio() else return 0
    }
    override method recibeDanio(unWollomon){
       super(unWollomon)
       nivel -= 1
    }
    override method efectosPostCombate(){
      if (self.estaCargado()){nivel += 20}
    }

}
object condicionClimatica {
  var humedad = 0
  method humedad() = humedad
  method setearHumedad(nuevaHumedad){
      humedad = nuevaHumedad
  }

}
class Legendario inherits Dragon {
    const insignia = insigniaRoja
    override method danioEfectuado() {
      return super() + insignia.bonusInsignia(self)
    }
    override method efectosPostCombate(){}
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