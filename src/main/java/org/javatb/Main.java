package org.javatb;

import io.quarkus.runtime.Quarkus;
import io.quarkus.runtime.QuarkusApplication;
import io.quarkus.runtime.annotations.QuarkusMain;

@QuarkusMain
public class Main implements QuarkusApplication {
    @Override
    public int run(String... args) {
        System.out.println("Quarkus application started. Args: " + String.join(", ", args));
        // TODO: Integrate your Search logic here
        Quarkus.waitForExit();
        return 0;
    }

    public static void main(String... args) {
        Quarkus.run(Main.class, args);
    }
}
