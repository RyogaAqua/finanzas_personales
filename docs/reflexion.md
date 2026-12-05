# Reflexión individual

## ¿Qué diferencia hay entre estado de interfaz y datos persistentes en tu solución?

El estado de la interfaz es lo que la app muestra mientras el usuario la está usando: los diseños, los textos y lo que está seleccionado en pantalla. Solo existe mientras la app está activa; si el usuario se va a otra app o la cierra, eso no se guarda y vuelve a su forma inicial cuando regresa. Los datos persistentes, en cambio, son la información que el usuario ingresa, como los ingresos, los gastos o el salario. Esos datos tienen que mantenerse en un lugar como una base de datos para que la aplicación no los olvide, a menos que el usuario decida borrarlos. En mi app, el estado de interfaz es la pestaña abierta, el mes seleccionado y los filtros del historial; al cerrar la app vuelven a sus valores iniciales. Los movimientos, categorías y presupuestos se guardan en Hive.

## ¿Cómo preveniste errores en importes y duplicaciones al editar?

Si el usuario escribe una cantidad negativa, un 0 u otra cantidad inválida, la app le muestra un mensaje de que no se puede agregar y no lo deja guardar. Lo mismo pasa si escribe letras donde solo deben ir números. Aunque sería mejor que ni siquiera dejara escribir letras en el campo de números, funciona bien así. En cuanto a los duplicados, si intento crear una categoría con el mismo nombre de una que ya existe, como Mascotas, la app simplemente me dice que ya existe. Al editar un gasto no se crea otro, porque la app guarda el cambio con el mismo id (usa `put` en vez de `add`). Además, el dinero se guarda en centavos enteros para evitar errores de decimales.

## ¿Qué error encontraste, cómo lo reprodujiste y cómo comprobaste la corrección?

El error que más recuerdo ocurrió cuando volví a usar el emulador después de un par de semanas sin abrirlo, con la app todavía instalada. Cada vez que lo iniciaba, el emulador aparecía y después se cerraba solo. Le hice un "clean state" al emulador, borrando todo lo que tenía guardado, y después de eso nunca me volvió a dar el error. No sé exactamente qué fue, pero por lo que vi era algo que se había corrompido en el emulador. Lo comprobé abriéndolo otra vez y corriendo la app sin que se cerrara.

## ¿Qué cambiarías para permitir respaldo o sincronización entre dispositivos?

Agregaría cuentas de usuario para que la app se conecte a una base de datos remota que guarde toda su información. Así, al entrar con su cuenta en otro teléfono, todo aparecería ahí. Si eso no fuera posible, le daría al usuario la opción de descargar un archivo con toda su información guardada, para que lo guarde donde quiera y lo pueda subir en otro teléfono, de manera que todos sus datos vuelvan a aparecer.
