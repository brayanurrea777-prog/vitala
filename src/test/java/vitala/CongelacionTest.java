package vitala;

import static org.junit.jupiter.api.Assertions.assertEquals;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import com.intuit.karate.core.MockServer;
import org.junit.jupiter.api.Test;

class CongelacionTest {

    @Test
    void ejecutarPruebas() {
        MockServer servicio = MockServer
                .feature("classpath:vitala/servicio.feature")
                .http(0)
                .build();

        Results resultados = Runner
                .path("classpath:vitala/limites.feature",
                      "classpath:vitala/lambda.feature")
                .systemProperty("urlBase", "http://localhost:" + servicio.getPort())
                .parallel(1);

        servicio.stop();
        assertEquals(0, resultados.getFailCount(), resultados.getErrorMessages());
    }
}