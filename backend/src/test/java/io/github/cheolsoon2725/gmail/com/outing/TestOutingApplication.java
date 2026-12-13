package io.github.cheolsoon2725.gmail.com.outing;

import org.springframework.boot.SpringApplication;

public class TestOutingApplication {

	public static void main(String[] args) {
		SpringApplication.from(OutingApplication::main).with(TestcontainersConfiguration.class).run(args);
	}

}
