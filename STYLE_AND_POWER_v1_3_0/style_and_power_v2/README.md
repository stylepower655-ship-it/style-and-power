# STYLE AND POWER MARKET INTELLIGENCE v1.3.0

Aplicación web y de escritorio para administrar el negocio STYLE AND POWER: catálogo, inventario, ventas, clientes, campañas, asesor IA y reportes.

## Módulos incluidos
- Dashboard con indicadores reales de la cuenta y alertas de inventario.
- Autenticación por correo y contraseña (bcrypt + JWT).
- Catálogo de productos con SKU, precio, costo, color, talla y stock inicial.
- Competidores: consulta de referencias iniciales y registros propios.
- Inventario: entradas, salidas, ajustes y bitácora de movimientos.
- Ventas: registro de pedidos, asociación opcional de clientes y descuento automático de stock en una transacción.
- CRM: registro de clientes y datos de contacto.
- Tendencias: registro manual de señales con fuente y estado de validación.
- Marketing: planificación y presupuesto de campañas.
- Pricing y simulador empresarial.
- Asesor OpenAI: consulta el catálogo, costos, stock, ventas, clientes y competidores guardados de la cuenta.
- AI Design Studio: generación de conceptos visuales mediante OpenAI Images API (requiere acceso y créditos del proyecto).
- Informes: resumen comercial, valoración de inventario y exportación de ventas CSV.
- Centro de Inteligencia Autónoma: tareas persistentes diarias, cada 3 días, semanales y mensuales; investigación con búsqueda web pública cuando está disponible; historial, propuestas pendientes de aprobación y registro de resultados.
- Aprendizaje operativo: los resultados evaluados de estrategias y diseños se incorporan al contexto de futuras consultas y ejecuciones autónomas.
- Proyecto Electron y configuración para instalador Windows.

## Autonomía (v1.3.0)
- El programador vive en el proceso Node.js. Continúa con el navegador cerrado, pero solo mientras el servidor/hosting esté encendido. Si el hosting suspende el proceso, las tareas se reanudan cuando vuelva a estar activo.
- Frecuencias iniciales: investigación diaria, competencia cada 3 días, estrategias semanales, conceptos de diseño semanales e informe mensual. Se pueden pausar/reactivar desde el Centro de Inteligencia Autónoma.
- La ejecución requiere `OPENAI_API_KEY` en el backend y puede generar consumo/cargos. La búsqueda web depende de que el modelo/proyecto tenga habilitada la herramienta `web_search_preview`; si no está disponible, el sistema genera un informe limitado y declara que no pudo navegar.
- La investigación solo consulta fuentes web públicas. No existe conexión automática a TikTok, Instagram, Facebook ni escucha social privada. Las integraciones requieren OAuth y permisos oficiales.
- Las propuestas se guardan como pendientes. Aprobar una propuesta no publica, compra, paga ni cambia precios: solo registra la aprobación; cualquier ejecución externa necesita una integración y una confirmación separada.
- El aprendizaje utiliza el feedback que el propietario registra. No aprende de ventas que no estén guardadas en la aplicación ni mide automáticamente campañas externas.
- El motor genera conceptos de diseño en texto. Para imágenes, utiliza AI Design Studio, que requiere acceso al modelo de imágenes y puede consumir créditos. Los conceptos no son patrones ni fichas técnicas de producción.

## Límites importantes
- TikTok, Instagram, Facebook, YouTube y Pinterest no están conectados. No existe escucha social ni monitoreo automático de tendencias.
- Las tendencias y competidores deben registrarse con fuentes y fechas verificables. Las referencias incluidas son semillas de trabajo, no una medición en vivo.
- AI Design Studio genera conceptos visuales, no patrones, fichas técnicas ni archivos listos para producción.
- La rentabilidad informada usa el costo unitario registrado y no sustituye la contabilidad; no incluye automáticamente impuestos, gastos fijos, comisiones o devoluciones.
- OpenAI puede generar cargos. La clave se configura solo en el backend.

## Ejecutar en Windows (modo web local)
1. Instala Node.js LTS.
2. Extrae el ZIP.
3. Ejecuta `INICIAR_STYLE_AND_POWER.bat`.
4. La primera ejecución instala dependencias y prepara un secreto JWT local.
5. Abre `http://localhost:3000` y crea tu cuenta.
6. Para activar el asesor IA y el generador de diseños, ejecuta `CONFIGURAR_OPENAI.bat` con una clave nueva y reinicia el servidor.

## Ejecutar desde PowerShell
1. `npm install`
2. Copia `.env.example` a `.env`.
3. Configura `JWT_SECRET` con un secreto aleatorio de al menos 32 caracteres.
4. Configura `OPENAI_API_KEY` si deseas usar OpenAI.
5. `npm start`
6. Abre `http://localhost:3000`.

## Escritorio Electron
- En la carpeta del proyecto: `npm install`, luego `npm run desktop`.
- Para crear instalador Windows: `npm run dist:win`.
- El instalador debe compilarse y probarse en Windows. Este ZIP contiene el proyecto y configuración; no es el instalador `.exe` compilado.

## Despliegue web
- `render.yaml` configura un servicio Node con disco persistente.
- En el panel del hosting configura `OPENAI_API_KEY` como variable secreta y, si corresponde, `OPENAI_IMAGE_MODEL`.
- El primer usuario se crea desde la pantalla de registro.
- SQLite está pensado para una instancia de aplicación; para múltiples instancias se recomienda PostgreSQL.

## Validaciones realizadas en este paquete
- Sintaxis de JavaScript del servidor y del frontend validada con Node.js.
- Esquema SQLite y operaciones básicas de producto, cliente, venta y descuento de inventario probadas con SQLite.
- No se pudo completar `npm install` en el entorno de preparación; por eso aún falta una prueba integrada del servidor con todas las dependencias y una prueba de extremo a extremo en Windows.

## Seguridad y operación
- No incluyas claves API dentro del ZIP, repositorio, frontend ni capturas.
- Revoca cualquier clave que se haya publicado en chats o documentos y crea una nueva.
- Configura HTTPS, copias de seguridad, política de privacidad y controles de acceso antes de abrir el servicio al público.
- Los datos de clientes son personales: recopila solo lo necesario y protégelos adecuadamente.
