import nave.*

object neo  {
    var energia = 100

    method esElElegido() = true
    method saltar() {
        energia = energia / 2
    }
    method vitalidad() {
        return energia / 10
    }
    method subirseALaNave() {   
        nave.subirALaNave(self) //Otra forma de hacerlo
    }
    
}
object morfeo {
    var vitalidad = 8
    var estaCansado = false

    method esElElegido() = false
    method saltar() {
        estaCansado = not estaCansado
        vitalidad = 0.max(vitalidad - 1) //Nunca va a ser menos que 0.
    }
    method vitalidad() {
        return vitalidad
    }
    method subirseALaNave() {
        nave.subirALaNave(self) //Otra forma de hacerlo
    }
}
object trinity {
    method esElElegido() = false
    method vitalidad(){ 
        return 0
    }
    method saltar(){} //Tengo que ponerlo vacia porque si salta pero no le afecta. 
    
    method subirseALaNave() {
        nave.subirALaNave(self)//Otra forma de hacerlo
    }
}
