@echo off

start cmd /k "cd BackendAdReserva && mvn spring-boot:run"
start cmd /k "cd BackendEspacios && mvn spring-boot:run"
start cmd /k "cd BackendHorarios && mvn spring-boot:run"
start cmd /k "cd BackendHorariosCurso && mvn spring-boot:run"
start cmd /k "cd BackendIncidencia && mvn spring-boot:run"
start cmd /k "cd BackendLogin && mvn spring-boot:run"
start cmd /k "cd BackendQR && mvn spring-boot:run"
start cmd /k "cd BackendReportes && mvn spring-boot:run"
start cmd /k "cd BackendReserva && mvn spring-boot:run"
start cmd /k "cd BackendSanciones && mvn spring-boot:run"
start cmd /k "cd BackendUsuarios && mvn spring-boot:run"
