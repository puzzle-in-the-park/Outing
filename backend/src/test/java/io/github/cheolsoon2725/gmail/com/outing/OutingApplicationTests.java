package io.github.cheolsoon2725.gmail.com.outing;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.context.annotation.Import;

@Import(TestcontainersConfiguration.class)
@SpringBootTest
class OutingApplicationTests {

	@Test
	void contextLoads() {
	}

}
