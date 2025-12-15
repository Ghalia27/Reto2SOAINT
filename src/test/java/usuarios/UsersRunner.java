package usuarios;

import com.intuit.karate.junit5.Karate;

class UsuariosRunner {

    @Karate.Test
    Karate testAll() {
        // Va a ejecutar TODOS los .feature dentro del paquete usuarios
        return Karate.run().relativeTo(getClass());
    }
}
