STYLE AND POWER v1.3.0 — VERSIÓN WEB CONECTADA

IMPORTANTE:
No abras index.html con doble clic. El registro, inicio de sesión, IA, base de datos
e investigaciones programadas necesitan que el servidor esté ejecutándose.

INSTALACIÓN EN WINDOWS
1. Instala Node.js LTS desde https://nodejs.org/ (si aún no está instalado).
2. Extrae toda esta carpeta ZIP en una ubicación normal, por ejemplo:
   C:\\STYLE_AND_POWER
3. Entra en la carpeta style_and_power_v2.
4. Haz doble clic en INICIAR_STYLE_AND_POWER.bat.
5. Espera a que se instalen las dependencias y aparezca el mensaje de servidor activo.
6. Abre http://localhost:3000 en Chrome o Edge.
7. Selecciona "Crear cuenta". La cuenta se guardará en la base SQLite del servidor.
   Luego podrás cerrar sesión e iniciar sesión con ese correo y contraseña.

CONEXIÓN:
- index.html es la interfaz web.
- server.js es el backend Express y expone /api/auth/register, /api/auth/login y el resto de APIs.
- El backend sirve index.html desde el mismo origen, por lo que las llamadas /api quedan conectadas
  automáticamente y no requieren configurar CORS.
- La base de datos se crea en la carpeta data/ al iniciar el servidor.
- Mantén abierta la ventana de PowerShell/terminal mientras uses la aplicación.

OPENAI:
1. Copia .env.example y renombra la copia a .env.
2. Completa OPENAI_API_KEY y, si corresponde, ajusta OPENAI_MODEL.
3. Usa una clave API propia y mantenla únicamente en .env; nunca la pegues en index.html.
4. Reinicia el servidor después de modificar .env.

ACCESO DESDE OTROS DISPOSITIVOS:
http://localhost:3000 solo funciona en el mismo equipo. Para acceder desde internet,
despliega el servidor en un hosting Node.js y configura HTTPS, variables de entorno,
almacenamiento persistente para data/ y un JWT_SECRET seguro.

NOTA DE SEGURIDAD:
El modo local del HTML abierto como archivo es solo un respaldo de demostración.
Para cuentas reales, abre la aplicación desde http://localhost:3000 como se indica arriba.
