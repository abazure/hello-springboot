APP_NAME=hello

.PHONY: clean test package run native docker-build

clean:
	./mvnw clean

test:
	./mvnw test

package:
	./mvnw clean package -DskipTests

run:
	./mvnw spring-boot:run

native:
	./mvnw clean -Pnative native:compile -DskipTests