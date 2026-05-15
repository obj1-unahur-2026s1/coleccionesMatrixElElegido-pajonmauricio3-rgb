import pasajeros.*

object nave {
    const property pasajeros = [neo, morfeo, trinity]
    
    method subirALaNave(unPasajero){ //"Sale de cuantos pasajeros hay...tengo que averiguar subiendome a la nave"
        if(self.estaEnLaNave(unPasajero)) {
            self.error("El pasajero ya esta en la nave")
        } 
        pasajeros.add(unPasajero)
    }
    method bajarseDeLaNave(unPasajero){
        if(not self.estaEnLaNave(unPasajero)) {
            self.error("El pasajero NO esta en la nave")
        }
        pasajeros.remove(unPasajero)
    }
    method estaEnLaNave(unPasajero){
        return pasajeros.contains(unPasajero)
    }
    method cantidadDePasajeros(){
        return pasajeros.size()
    }
    method pasajeroDeMayorVitalidad(){
        return pasajeros.max({p => p.vitalidad()})
    }
    method estaEquilibrada() {
        return pasajeros.all({p => self.estaEquilibradoConTodos(p)})
    }
    method estaEquilibradoConTodos(unPasajero) {
        return pasajeros.all({otroPasajero => self.estaEquilibrado(unPasajero, otroPasajero)})
    }   
    method estaEquilibrado(unPasajero, otroPasajero) {
        return unPasajero.vitalidad() <= otroPasajero.vitalidad() * 2
    }
    method estaElElegido(){
        return pasajeros.any({p => p.esElElegido()})
    }
    method chocar() {
        pasajeros.forEach({p => p.saltar()}) 
        pasajeros.clear()
    }
    method acelerar() {
        pasajeros.filter({p => not p.esElElegido()}).forEach({p => p.saltar()})
    }
}
