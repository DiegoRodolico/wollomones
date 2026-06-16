import wollomones.*
class Torneo{
    const wollomones = []
    method aprenderAtaqueMasivo(nuevoAtaque){
        wollomones.forEach({w=>w.aprenderAtaque(nuevoAtaque)})
    }
    method batallar(wollomon1,wollomon2){
        if ((!wollomones.contains(wollomon1)) || (!wollomones.contains(wollomon2))) { 
            self.error("alguno de los dos wollomones no participa del torneo")} else
            wollomon1.atacar(wollomon2)
    }
    method batallarAutomaticamente(){
        if (wollomones.wollomonConMayorNivel() == wollomones.wollomonConMayorPS()) {
            self.batallar(wollomones.wollomonConMayorNivel(), wollomones.segundoWollomonConMayorPS()) }
        else{
            self.batallar(wollomones.wollomonConMayorNivel(), wollomones.wollomonConMayorPS())
        }
    }
    method wollomonConMayorNivel(){
        return wollomones.max({w=>w.consultarNivel()})
    }
    method wollomonConMayorPS(){
        return wollomones.max({w=>w.consultarPuntosSalud()})
    }
    method segundoWollomonConMayorPS(){
        const wolomonMayorPS = wollomones.max({w=>w.consultarPuntosSalud()}) //guardo al primero en una variable
        return wollomones.filter({w=>w!=wolomonMayorPS}).max({w=>w.consultarPuntosSalud()}) //aca filtro la lista sin esa variable del primero y le pido nuevamente el maximo
    }
    method darPocion(){
        self.wollomonesConPocaVida().forEach({w=>w.curar(20)})
    }
    method wollomonesConPocaVida(){
        return wollomones.filter({w=>w.consultarPuntosSalud() < 50})
    }
}