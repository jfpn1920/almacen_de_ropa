 <img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=260&section=header&text=Almac%C3%A9n%20de%20ropa&desc=Bienvenidos%20usuarios%20a%20mi%20proyecto&fontSize=43&fontColor=ffffff&descSize=18&fontAlignY=38&descAlignY=58&animation=fadeIn"/>

<p align="justify">Este proyecto, llamado <b>almacén de ropa</b>, fue desarrollado en <b>pseint</b> como un ejercicio práctico para fortalecer la lógica de programación mediante la creación de un sistema de gestión de prendas de vestir desde la consola. El programa cuenta con un menú principal de siete opciones que permite <b>registrar, editar, eliminar, buscar, listar y consultar los detalles</b> de las prendas registradas, además de salir del sistema. Cada prenda almacena información como el nombre, la categoría, la talla, la cantidad, el precio, el color y el estado, utilizando ocho arreglos con una capacidad declarada de <b>100 posiciones por arreglo</b>. Durante su desarrollo se aplicaron conceptos fundamentales de programación, como variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, además de procesos para buscar, modificar, eliminar y reorganizar registros. Este proyecto permite poner en práctica los conocimientos adquiridos en PSeInt y sirve como base para desarrollar sistemas de gestión de inventarios más avanzados utilizando otros lenguajes y tecnologías.</p>

<h2 align="center">⚙️ Funcionamiento del menú principal</h2>

### ➕ Registrar prenda

<p align="justify">La opción <b>1) registrar prenda</b> permite incorporar una nueva prenda al almacén. Para comenzar, el programa asigna un identificador mediante el arreglo <b>id</b> y la variable <b>siguienteID</b>, que comienza en <b>1</b> y aumenta en uno después de cada asignación. A continuación, solicita el <b>nombre de la prenda, categoría, talla, cantidad, precio, color y estado</b>, almacenando cada dato en la posición correspondiente de sus respectivos arreglos. Una vez introducida la información, la variable <b>totalPrendas</b> aumenta en uno y el sistema muestra el mensaje <b>"prenda registrada correctamente."</b>. Aunque los arreglos tienen una capacidad declarada de 100 posiciones, el código actual no comprueba si se ha alcanzado ese límite antes de registrar otra prenda.</p>

### ✏️ Editar prenda

<p align="justify">La opción <b>2) editar prenda</b> permite modificar la información de una prenda registrada. Primero, el programa comprueba si la variable <b>totalPrendas</b> es igual a <b>0</b>. Si no existen prendas registradas, muestra el mensaje <b>"no hay prendas registradas."</b>. En caso contrario, presenta una lista con el ID, el nombre, la categoría, la talla, la cantidad, el precio, el color y el estado de cada prenda. Después, solicita el ID de la prenda que se desea editar e inicializa la variable lógica <b>encontrado</b> con el valor <b>Falso</b>. Mediante un ciclo <b>para</b>, compara el ID introducido con los identificadores almacenados. Cuando encuentra una coincidencia, cambia <b>encontrado</b> a <b>Verdadero</b>, solicita los nuevos datos y actualiza directamente los valores de los arreglos correspondientes. Finalmente, muestra el mensaje <b>"prenda editada correctamente."</b>. Si no encuentra una coincidencia, presenta un mensaje indicando que no se encontró una prenda con ese ID.</p>

### 🗑️ Eliminar prenda

<p align="justify">La opción <b>3) eliminar prenda</b> permite eliminar una prenda mediante su identificador. Antes de comenzar, el programa comprueba si existen prendas registradas. Si el almacén está vacío, muestra el mensaje <b>"no hay prendas registradas."</b>. De lo contrario, presenta los registros disponibles y solicita el ID de la prenda que se desea eliminar. La variable lógica <b>encontrado</b> se inicializa en <b>Falso</b> y un ciclo <b>para</b> recorre los identificadores. Cuando encuentra el ID solicitado, cambia la variable a <b>Verdadero</b>. Si la prenda no ocupa la última posición activa, utiliza un segundo ciclo <b>para</b>, controlado por la variable <b>j</b>, para desplazar una posición hacia la izquierda los datos de los arreglos <b>id, prenda, categoria, talla, cantidad, precio, color y estado</b>. Después, disminuye <b>totalPrendas</b> en uno y muestra el mensaje <b>"prenda eliminada correctamente."</b>. Si no encuentra el ID solicitado, muestra un mensaje indicando que no se encontró una prenda con ese identificador. El código no limpia expresamente la última posición después del desplazamiento, aunque deja de considerarla parte de los registros activos al disminuir el contador.</p>

### 🔎 Buscar prenda

<p align="justify">La opción <b>4) buscar prenda</b> permite localizar una prenda mediante su ID. Primero, el programa comprueba si existen prendas registradas. Si no hay registros, muestra el mensaje <b>"no hay prendas registradas."</b>. En caso contrario, solicita el identificador y establece <b>encontrado</b> en <b>Falso</b>. A continuación, utiliza un ciclo <b>para</b> para recorrer las posiciones activas del arreglo <b>id</b> y compararlas con el valor introducido mediante la condición <b>id[i] = idBuscar</b>. Cuando encuentra una coincidencia, cambia la variable a <b>Verdadero</b> y muestra el ID, el nombre, la categoría, la talla, la cantidad, el precio, el color y el estado de la prenda. Si termina el recorrido sin encontrar el identificador, presenta un mensaje indicando que no se encontró una prenda con ese ID.</p>

### 📋 Listar prendas

<p align="justify">La opción <b>5) listar prendas</b> permite visualizar todas las prendas registradas en el almacén. Antes de mostrar los datos, el programa comprueba si <b>totalPrendas</b> es igual a <b>0</b>. Si no existen registros, presenta el mensaje <b>"no hay prendas registradas."</b>. Si hay prendas disponibles, muestra el encabezado <b>"datos registrados"</b> y utiliza un ciclo <b>para</b> para recorrer los arreglos desde la primera posición hasta el total actual de prendas. Durante el recorrido, presenta el ID, el nombre, la categoría, la talla, la cantidad, el precio, el color y el estado de cada registro. Esta operación facilita consultar el inventario almacenado sin necesidad de buscar las prendas individualmente.</p>

### 📄 Ver detalles de la prenda

<p align="justify">La opción <b>6) ver detalles de la prenda</b> permite consultar de manera individual la información de una prenda específica. Primero, el programa comprueba si existen registros. Si el almacén está vacío, muestra el mensaje <b>"no hay prendas registradas."</b>. En caso contrario, solicita el ID de la prenda y establece la variable <b>encontrado</b> en <b>Falso</b>. Después, recorre los identificadores mediante un ciclo <b>para</b>. Si encuentra una coincidencia, cambia la variable a <b>Verdadero</b> y muestra los datos de la prenda por separado: <b>ID, nombre, categoría, talla, cantidad, precio, color y estado</b>. Si el recorrido finaliza sin encontrar el ID solicitado, muestra un mensaje indicando que no se encontró una prenda con ese identificador.</p>

### 🚪 Salir del menú principal

<p align="justify">La opción <b>7) salir</b> permite finalizar la ejecución del programa. Cuando el usuario selecciona esta opción, el sistema muestra el mensaje <b>"gracias por utilizar el almacen de ropa."</b>. El menú principal está dentro de una estructura repetitiva <b>repetir ... hasta que</b>, cuya condición final es <b>hasta que opcion = 7</b>. Como la opción de salida coincide con el valor establecido en la condición, el ciclo termina después de ejecutar el mensaje de despedida.</p>

<h2 align="center">🧠 Temas aplicados en el proyecto</h2>

### 📦 Variables

<p align="justify">En este proyecto se utilizan variables para controlar el menú principal, llevar la cuenta de las prendas registradas, generar identificadores, recorrer los arreglos, almacenar el ID que se desea buscar y determinar si una prenda fue encontrada. Cada variable cumple una función dentro de las operaciones de administración del inventario.</p>

🔢 **Opcion:** Almacena la opción seleccionada por el usuario en el menú principal.

📊 **TotalPrendas:** Almacena la cantidad actual de prendas registradas.

🔄 **I:** Controla los recorridos de los arreglos durante las operaciones de edición, eliminación, búsqueda, listado y consulta de detalles.

🔁 **J:** Controla el ciclo utilizado para desplazar los registros durante la eliminación de una prenda.

🔎 **IdBuscar:** Almacena el identificador introducido por el usuario para localizar la prenda que desea editar, eliminar, buscar o consultar.

🆔 **SiguienteID:** Genera los identificadores consecutivos de las prendas registradas, comenzando en 1.

✅ **Encontrado:** Variable lógica que indica si se localizó la prenda cuyo ID se introdujo.

### 🗃️ Arreglos

<p align="justify">El programa utiliza ocho arreglos relacionados entre sí para almacenar los datos de cada prenda. Cada arreglo se declara con una capacidad de <b>100 posiciones</b> y utiliza el mismo índice para representar la información correspondiente a un único registro. Por ejemplo, los datos de la primera prenda se encuentran distribuidos entre <b>id[1], prenda[1], categoria[1], talla[1], cantidad[1], precio[1], color[1] y estado[1]</b>. Esta organización permite recorrer, mostrar, buscar, modificar y eliminar prendas utilizando sus posiciones correspondientes.</p>

🆔 **Id[100]:** Almacena los identificadores de las prendas registradas.

👕 **Prenda[100]:** Almacena los nombres de las prendas.

🏷️ **Categoria[100]:** Almacena las categorías de las prendas.

📏 **Talla[100]:** Almacena las tallas de las prendas.

📦 **Cantidad[100]:** Almacena las cantidades de unidades de cada prenda.

💰 **Precio[100]:** Almacena los precios de las prendas.

🎨 **Color[100]:** Almacena los colores de las prendas.

📋 **Estado[100]:** Almacena el estado de las prendas.

### 🔀 Estructuras condicionales

<p align="justify">En el proyecto se utilizan las estructuras <b>si</b> y <b>sino</b> para comprobar si existen prendas registradas antes de realizar las operaciones que necesitan datos almacenados, determinar si un identificador coincide con alguna prenda y controlar el desplazamiento de los arreglos durante la eliminación. La condición <b>totalPrendas = 0</b> permite detectar cuándo el inventario está vacío, mientras que <b>id[i] = idBuscar</b> permite comprobar si el ID introducido coincide con un registro. La condición <b>i &lt; totalPrendas</b> determina si es necesario desplazar los datos posteriores al eliminar una prenda.</p>

### 🔄 Estructuras repetitivas

<p align="justify">El programa utiliza los ciclos <b>para</b> y <b>repetir ... hasta que</b>. Los ciclos <b>para</b> permiten recorrer los arreglos para mostrar las prendas registradas, localizar identificadores, modificar información y consultar los detalles de una prenda. Durante la eliminación, un ciclo adicional utiliza la variable <b>j</b> para desplazar los datos de las posiciones siguientes. Por su parte, <b>repetir ... hasta que</b> mantiene activo el menú principal hasta que el usuario selecciona la opción 7.</p>

### 🎯 Estructura según

<p align="justify">La estructura <b>segun</b> evalúa el valor almacenado en la variable <b>opcion</b> y ejecuta el bloque de instrucciones correspondiente. Cada caso representa una función del sistema: <b>registrar, editar, eliminar, buscar, listar, ver detalles o salir</b>. También se utiliza el bloque <b>de otro modo</b> para mostrar el mensaje <b>"opción no válida."</b> cuando el usuario introduce un valor que no coincide con ninguna de las opciones definidas en el menú.</p>

### 🔢 Dimensionamiento de arreglos

<p align="justify">El programa utiliza la instrucción <b>dimension</b> para declarar los ocho arreglos con <b>100 posiciones</b> cada uno. La variable <b>totalPrendas</b> controla cuántas posiciones se consideran ocupadas durante la ejecución y comienza en cero. Cuando se registra una prenda, el contador aumenta en uno; cuando se elimina, disminuye en uno. Aunque la capacidad declarada es de 100 posiciones, el código actual no incluye una condición que impida registrar más prendas cuando se alcanza ese límite.</p>

### 🆔 Generación de identificadores

<p align="justify">La variable <b>siguienteID</b> comienza en <b>1</b> y se utiliza para asignar un identificador a cada nueva prenda. Durante el registro, el programa guarda su valor en el arreglo <b>id</b> y después incrementa la variable en uno. De esta manera, los identificadores se generan de forma consecutiva durante la ejecución. Cuando se elimina una prenda, el identificador no se reinicia ni se reutiliza expresamente, ya que la variable <b>siguienteID</b> conserva el valor alcanzado.</p>

### 🔄 Reorganización de registros

<p align="justify">Cuando se elimina una prenda que no ocupa la última posición activa, el programa reorganiza los datos para mantener juntos los registros restantes. Para ello, utiliza un ciclo <b>para</b> controlado por la variable <b>j</b>, desde la posición eliminada hasta <b>totalPrendas - 1</b>. En cada repetición, copia los valores de la posición siguiente sobre la posición actual en los ocho arreglos: <b>id, prenda, categoria, talla, cantidad, precio, color y estado</b>. Después, disminuye <b>totalPrendas</b> en uno. El código no borra expresamente los valores de la última posición anterior, pero dicha posición queda fuera del total de registros activos.</p>

<h2 align="center">¿Cómo se implementaron las operaciones CRUD en el proyecto?</h2>

<p align="justify">Las operaciones <b>CRUD</b> se implementaron mediante las opciones del menú principal para administrar las prendas registradas. La operación <b>crear</b> corresponde a <b>registrar prenda</b>, donde se asigna un ID y se almacenan los datos; <b>leer</b> se realiza mediante las opciones <b>buscar prenda, listar prendas y ver detalles de la prenda</b>; <b>actualizar</b> corresponde a <b>editar prenda</b>, que permite modificar los datos de un registro existente; y <b>eliminar</b> se realiza mediante la opción <b>eliminar prenda</b>, que desplaza los datos posteriores y reduce el contador de registros activos. Estas operaciones utilizan variables, arreglos, estructuras condicionales y ciclos para gestionar la información durante la ejecución del programa.</p>

<h2 align="center">Diagrama de flujo del proyecto</h2>

<img src="./almacen_de_ropa.png" alt="diagrama de flujo de almacén de ropa" width="100%">

<h2 align="center">🛡️ Validaciones del programa</h2>

### 📭 No existen prendas registradas

<p align="justify">Esta comprobación se utiliza en las opciones de <b>editar, eliminar, buscar, listar y ver detalles de la prenda</b>. El programa verifica si la variable <b>totalPrendas</b> es igual a <b>0</b>. Si no existen registros, muestra el mensaje <b>"no hay prendas registradas."</b> y no continúa con la operación solicitada. De esta manera, evita ejecutar las búsquedas, modificaciones, eliminaciones o consultas cuando el inventario está vacío.</p>

### ❌ Prenda no encontrada

<p align="justify">Esta comprobación se utiliza en las operaciones de <b>editar, eliminar, buscar y ver detalles de la prenda</b>. Antes de recorrer los identificadores, el programa establece la variable lógica <b>encontrado</b> en <b>Falso</b>. Si localiza una coincidencia entre <b>id[i]</b> e <b>idBuscar</b>, cambia la variable a <b>Verdadero</b>. Si termina el recorrido y la variable continúa en <b>Falso</b>, muestra un mensaje indicando que no se encontró una prenda con ese ID.</p>

### ⚠️ Opción no válida

<p align="justify">La estructura <b>segun</b> incluye un bloque <b>de otro modo</b> para responder cuando el usuario introduce una opción diferente de los valores definidos en el menú. En ese caso, el programa muestra el mensaje <b>"opción no válida."</b> y vuelve al menú principal. Esta comprobación permite informar al usuario cuando la selección no corresponde a ninguna de las siete operaciones disponibles.</p>

### 📦 Capacidad de los arreglos

<p align="justify">Los ocho arreglos tienen una capacidad declarada de <b>100 posiciones</b>. Sin embargo, el código actual no comprueba si <b>totalPrendas</b> ha alcanzado ese límite antes de registrar una nueva prenda. Por tanto, la capacidad está definida en los arreglos, pero todavía no existe una validación que impida superar las posiciones disponibles. Esta es una limitación del código actual y no una validación implementada.</p>

### 🔢 Identificación de prendas

<p align="justify">El programa utiliza la variable <b>siguienteID</b> para generar identificadores consecutivos y la variable <b>idBuscar</b> para recibir el identificador que el usuario desea localizar. Las operaciones de edición, eliminación, búsqueda y consulta de detalles comparan ese valor con los identificadores almacenados. Si no se encuentra una coincidencia, la variable lógica <b>encontrado</b> permite mostrar el mensaje correspondiente. El código no incluye una comprobación adicional para validar que el ID introducido sea positivo antes de iniciar la búsqueda.</p>

<h2 align="center">🎯 Objetivo del proyecto</h2>

<p align="justify">El objetivo principal de este proyecto es fortalecer la <b>lógica de programación</b> mediante el desarrollo de un sistema de gestión de prendas de vestir en <b>PSeInt</b>. A través de su construcción se busca aplicar los conocimientos adquiridos sobre variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, integrándolos para resolver un problema de manera organizada. Además, el proyecto permite comprender cómo registrar, consultar, modificar y eliminar información mediante arreglos relacionados, así como generar identificadores y reorganizar registros después de una eliminación. De esta manera, se establece una base para desarrollar sistemas de inventario más completos utilizando otros lenguajes y tecnologías.</p>

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=110&section=footer&text=%C2%A9%202026%20%7C%20L%C3%B3gica%20de%20programaci%C3%B3n%20hecha%20en%20pseint%20%7C%20almac%C3%A9n%20de%20ropa&fontSize=14&fontColor=FFFFFF&fontAlignY=87.5"/>