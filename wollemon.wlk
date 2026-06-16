class Ataque{
    var valorDanio 
    method danio() = valorDanio 
}
class Wollomon {
    var nivel
    var puntosSalud
    const ataques = []

    method puedeAtacar() = puntosSalud > 10
    method aprendeAtaque(nuevoAtaque) {
      ataques.add(nuevoAtaque)
    }
    method danio()

}
class Bicho inherits Wollomon {
    override method danio() = ataques.sum({a=>a.danio()}) 
}
class Dragon inherits Wollomon {
    const fuegoInterior
    method fuegoInterior() = fuegoInterior
    override method puedeAtacar(){
        return 
            super() and
            fuegoInterior > 20
    }
    override method danio() = fuegoInterior + ataques.max({a=>a.danio()}).danio()
}
class Electrico inherits Wollomon{
    const condicionClimatica
    method estaCargado() = clima.humedad() > 97
    override method puedeAtacar(){
        return
            super() and
            self.estaCargado()
    } 
    override method danio() {
        if (self.estaCargado()) {
        return ataques.first().danio()
        }
        else {return 0}
    }
}
object clima {
    var humedad = 0
    method setearHumedad(nuevoValor){
        humedad = nuevoValor
    }
    method humedad() = humedad
}
class Legendario inherits Dragon{
    const insignia = insigniaRoja
    override method danio(){
        return
            super() + insignia.potenciadorDeInsignia(self)
    }
}
object insigniaRoja {
    method potenciadorDeInsignia(unLengendario){
        if (unLengendario.fuegoInterior() > 20){
             unLengendario.danio() + 10
        }
        else {unLengendario.danio() + 5}
    }
}
object insigniaAzul {
    method potenciadorDeInsignia(unLengendario){
        unLengendario.danio() + 8
    }
}
object insigniaVerde {
    method potenciadorDeInsignia(unLengendario){}
}
