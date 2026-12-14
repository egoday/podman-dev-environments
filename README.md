# podman-dev-environments
"Plantillas de Podman-Compose para servidores de desarrollo

## WebLogic 15.1.1

La imagen se basa en WebLogic Server 15.1.1.0 con JDK 21 y Oracle Linux 9.

Desde la raíz del repositorio:

```sh
./weblogic-15.1.1/image/build.sh
cd weblogic-15.1.1/compose
cp env.example .env
```

Edita las tres rutas de `.env`: deben apuntar a directorios existentes,
legibles por el usuario `oracle` del contenedor. Los directorios de librerías
adicionales (`.jar`) y datasources (scripts WLST `.py`) pueden estar vacíos.
Si necesitas un almacén de confianza para las aplicaciones, configura
`JKS_ARGS`. El dominio genera sus propios almacenes de demostración PKCS#12.
En cada arranque, la identidad de demostración se regenera para el hostname
actual del contenedor, conservando la CA del dominio para evitar el aviso
`BEA-090504` causado por el hostname temporal de construcción de la imagen;
puedes sustituirlos con `DemoIdentity.p12` y `DemoTrust.p12` en
`$SHARED/trust`.
Si aportas `DemoIdentity.p12`, no se regenera: su certificado debe incluir el
hostname utilizado para las conexiones SSL.

```sh
podman-compose up -d
podman-compose logs -f weblogic
```

Si ya tenías el contenedor construido con JDK 17, vuelve a ejecutar `build.sh`
y usa `podman-compose up -d --force-recreate` para recrearlo con la nueva imagen.

Conecta [WebLogic Remote Console](https://github.com/oracle/weblogic-remote-console)
a `https://localhost:9002` con las credenciales de desarrollo de
[`domain.properties`](weblogic-15.1.1/image/domain.properties). Si usas el
certificado de demostración, selecciona **Make Insecure Connection** en el
perfil de conexión local. El AdminServer se publica solo en localhost. Si tienes
otro entorno WebLogic levantado, libera los puertos compartidos o cambia los
puertos de host en el Compose.
