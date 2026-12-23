Feature: Servicio simulado de congelaciones

  Background:
    * def LocalDate = Java.type('java.time.LocalDate')
    * def afiliado  = { vencimiento: '2027-03-01' }
    * def congelacion  = { dias: 0, estado: 'NINGUNO' }

Scenario: pathMatches('/congelaciones') && methodIs('post')
    * def dias = request.dias
    * def permitidos = dias >= 7 && dias <= 60
    * def responseStatus = permitidos ? 201 : 422
    * def response = { estado: '#(permitidos ? "PROGRAMADA" : "RECHAZADA")' }
    * if (permitidos) congelacion.dias = dias
    * if (permitidos) congelacion.estado = 'PROGRAMADA'

Scenario: pathMatches('/lambda') && methodIs('post')
    * def pendiente = congelacion.estado == 'PROGRAMADA'
    * if (pendiente) afiliado.vencimiento = LocalDate.parse(afiliado.vencimiento).plusDays(congelacion.dias).toString()
    * if (pendiente) congelacion.estado = 'ACTIVA'
    * def responseStatus = 200
    

Scenario: pathMatches('/afiliado') && methodIs('get')
    * def response = afiliado