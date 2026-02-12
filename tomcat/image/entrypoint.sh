#!/bin/bash
set -e

# Eliminamos la restricción de IP para el Manager y Host Manager
echo "Eliminando restricciones de IP para Manager y Host Manager..."
sed -i 's/<Valve//g' $CATALINA_HOME/webapps/manager/META-INF/context.xml
sed -i 's/<Valve//g' $CATALINA_HOME/webapps/host-manager/META-INF/context.xml

# Si no se pasan variables, usamos valores por defecto
TOMCAT_USER=${TOMCAT_USER:-admin}
TOMCAT_PASS=${TOMCAT_PASS:-admin}

echo "Configurando usuario Tomcat: $TOMCAT_USER"

# Generamos el archivo tomcat-users.xml dinámicamente
cat <<EOF > $CATALINA_HOME/conf/tomcat-users.xml
<?xml version="1.0" encoding="UTF-8"?>
<tomcat-users xmlns="http://tomcat.apache.org/xml"
              xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
              xsi:schemaLocation="http://tomcat.apache.org/xml tomcat-users.xsd"
              version="1.0">
  <role rolename="manager-gui"/>
  <role rolename="admin-gui"/>
  <user username="$TOMCAT_USER" password="$TOMCAT_PASS" roles="manager-gui,admin-gui"/>
</tomcat-users>
EOF

# Añadimos las librerías adicionales al classpath de Tomcat
if [ -d "$CATALINA_HOME/extra-libs" ]; then
  echo "Añadiendo librerías adicionales al classpath de Tomcat..."
  cp $CATALINA_HOME/extra-libs/*.jar $CATALINA_HOME/lib/
fi

# Ejecutamos el comando original de Tomcat
exec "$@"