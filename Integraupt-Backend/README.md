# Integraupt Backend

## Inicio simultáneo de servicios

Ejecuta todos los módulos backend de Spring Boot al mismo tiempo con el script `start-all-backends.sh`.

```bash
cd Integraupt-Backend
./start-all-backends.sh
```

El script:

- Detecta automáticamente todos los directorios que empiezan con `Backend` y contienen un `pom.xml`.
- Inicia cada servicio con `mvn -DskipTests spring-boot:run` en segundo plano.
- Guarda los logs individuales en `Integraupt-Backend/.logs/<SERVICIO>.log`.
- Detiene el resto de servicios si alguno finaliza o si presionas `Ctrl+C`.

Para revisar los logs en vivo de un servicio específico:

```bash
tail -f .logs/BackendUsuarios.log
```