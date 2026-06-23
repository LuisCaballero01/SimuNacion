class Ciudadano{
  method denunciarA(unCiudadano){

  }
  method esInmuneALaJusticia() = false
  method serIntervenidoPorBURRO()
}
class Civil inherits Ciudadano{
  const horasDiariasEstudio
  const horasDiariasPropaganda
  const usaIaEnExceso

  method prefierePensar() = horasDiariasEstudio>horasDiariasPropaganda*1.5
  method esAlergicoALaSinapsis() = !self.prefierePensar() && usaIaEnExceso
  override method serIntervenidoPorBURRO(){
    if (self.prefierePensar())
      burro.incomunicarA(self)
    else
      burro.detenerA(self)
  }
}
class Magnate inherits Ciudadano{
  var patrimonio = 100
  
  method deslomarse(){
    patrimonio += 10 * republica.cantidadAlergicosASinapsis()
  }
  override method serIntervenidoPorBURRO(){}
}
class Legislador inherits Ciudadano{
  method dietaQueCobra() = 3000000
  method puedeVotarPositivo(unaLey)
  
  method votarPositivo(unaLey){ unaLey.registrarVotoPositivo()}
  method votarNegativo(unaLey){ unaLey.registrarVotoNegativo()}
  method votarAbstencion(unaLey){ unaLey.registrarAbstencion()}

  method votarLey(unaLey){
    if (self.puedeVotarPositivo(unaLey))
      self.votarPositivo(unaLey)
    else
      self.votarNegativo(unaLey)
  }
  override method serIntervenidoPorBURRO(){
    burro.demorarA(self)
  }
}
class LegisladorReaccionario inherits Legislador{
  var dietaExtra = 5000000

  override method dietaQueCobra() = super() + dietaExtra
  override method esInmuneALaJusticia() = self.dietaQueCobra()>=10000000
  override method puedeVotarPositivo(unaLey) = unaLey.beneficiaAMagnate()

  override method votarPositivo(unaLey){
    super(unaLey)
    dietaExtra += unaLey.montoAdicional()
  }
}
class LegisladorModerado inherits LegisladorReaccionario{
  var networking

  override method esInmuneALaJusticia() = super() && networking>=20
  method deliberarDurante(horas){
    networking = 20.min(networking + 3*horas)
  }
}
class LegisladorVanguardista inherits Legislador{
    var estaPeleado

    override method puedeVotarPositivo(unaLey) = !unaLey.beneficiaAMagnate()
    override method votarLey(unaLey){
        if (estaPeleado)
            self.votarAbstencion(unaLey)
        else 
            super(unaLey)
    }

    method cambiarDeHumor(){
        estaPeleado = !estaPeleado
    }
    override method serIntervenidoPorBURRO(){
        burro.incomunicarA(self)
    }
}