package com.citasalud.agendamiento.acceptance;

import com.intuit.karate.junit5.Karate;

/**
 * Runner de Karate.
 *
 * Ejecuta todos los escenarios definidos en los archivos .feature.
 */
public class AppointmentTest {

    @Karate.Test
    Karate testAll() {
        return Karate.run("classpath:features");
    }

}
