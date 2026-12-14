#import "style.typ": *

#set document(
  title: "Cómo explicar funciones generatrices",
  author: "Grupo 1",
)
#set heading(numbering: "1.1")
#set figure(supplement: [Figura])
#set text(size: 10.5pt)

#let gold = rgb("#b99a5b")

#let script-box(body) = block(
  width: 100%,
  inset: (x: 0.9em, y: 0.65em),
  radius: 4pt,
  fill: rgb("#fbf6ea"),
  stroke: 0.5pt + gold,
)[
  #text(weight: "bold", fill: rgb("#8a6a2f"))[Guion sugerido]
  #v(2pt)
  #body
]

#let question-box(body) = block(
  width: 100%,
  inset: (x: 0.9em, y: 0.65em),
  radius: 4pt,
  fill: rgb("#eef5f7"),
  stroke: 0.5pt + accent.lighten(45%),
)[
  #text(weight: "bold", fill: accent)[Si preguntan]
  #v(2pt)
  #body
]

#let slide-section(number, title, body) = {
  heading(level: 2, numbering: none, outlined: false)[Diapositiva #number · #title]
  body
}

// ---------------------------------------------------------------------------
// Portada
// ---------------------------------------------------------------------------

#page(header: none, footer: none)[
  #v(1.2cm)
  #align(center)[
    #text(size: 10pt, tracking: 1.2pt, fill: luma(90))[ANÁLISIS DE ALGORITMOS]
    #v(2.2cm)
    #text(size: 27pt, weight: "bold", fill: accent)[
      Cómo explicar funciones generatrices
    ]
    #v(0.5cm)
    #text(size: 13pt, fill: luma(55))[
      Guía detallada para exponer las diapositivas a un público no especializado
    ]
    #v(1.0cm)
    #line(length: 50%, stroke: 1.2pt + accent)
    #v(1.4cm)
    #text(size: 12pt, weight: "bold")[Grupo 1]
    #v(0.35cm)
    #text(size: 9.8pt, fill: luma(55))[
      Enao Vilca Roberto Carlos \\
      Montañez Pacco Roni Ezequiel \\
      Huaynasi Mamani Jose Luis \\
      Morales Tacca Luis Fernando \\
      Coloma Yujra Riki Santher \\
      Taipe Huanca Christian Luis
    ]
    #v(0.8cm)
    #text(size: 10pt, fill: luma(70))[Diciembre de 2026]
  ]
  #v(1fr)
  #align(center)[
    #text(size: 8.5pt, fill: luma(115))[
      Documento de apoyo para el expositor · No es necesario saber programar para leerlo
    ]
  ]
]

#pagebreak()
#counter(page).update(1)

#heading(numbering: none, outlined: false)[Contenido]
#outline(title: none, depth: 1, indent: 1.2em)

#pagebreak()

// ---------------------------------------------------------------------------
// 1. Cómo usar esta guía
// ---------------------------------------------------------------------------

#heading[Cómo usar esta guía]

Esta guía acompaña a las diapositivas y está pensada para alguien que va a
explicarlas, no para alguien que ya sabe computación. La idea es que puedas
contar una historia completa: qué problema queremos resolver, qué herramienta
usamos, cómo la aplicamos a tres casos, cómo comprobamos que funciona y qué
aprendimos.

No hace falta leer el código línea por línea. De hecho, para el público general
es mejor no hacerlo. Lo importante es entender qué hace cada método y qué
significa cada resultado.

#heading(level: 2)[Qué encontrarás en cada diapositiva]

Cada bloque del recorrido tiene la misma estructura:

#set enum(numbering: "1.")
+ *Qué se ve.* Una descripción breve de lo que aparece en la diapositiva.
+ *Explicación sencilla.* La idea contada sin tecnicismos, con analogías.
+ *Guion sugerido.* Una forma de decirlo en voz alta durante la exposición.
+ *Transición.* Una frase para pasar a la siguiente diapositiva.

También hay recuadros de *Si preguntan* con respuestas cortas para las dudas
más probables.

#heading(level: 2)[La idea en una frase]

Una *recurrencia* describe una lista de números paso a paso. Una *función
generatriz* guarda toda esa lista en una sola expresión algebraica. Al manipular
esa expresión obtenemos una *fórmula cerrada*, que permite calcular un término
sin recorrer todos los anteriores.

#heading(level: 2)[Glosario mínimo]

#align(center)[
  #table(
    columns: (auto, 1fr),
    ..table-style,
    table.header([Palabra], [Cómo explicarla]),
    [Sucesión], [Una lista ordenada de números: $a_0, a_1, a_2, ...$],
    [Recurrencia], [Una regla que dice cómo obtener cada número a partir de los anteriores],
    [Fórmula cerrada], [Una expresión que calcula directamente el número que queremos, sin repetir la regla],
    [Función], [Una máquina que recibe una entrada y devuelve una salida],
    [Variable], [Un nombre que representa un valor; por ejemplo, $n$ representa la posición],
    [Exponente], [El número de veces que se multiplica una cantidad por sí misma; $2^5 = 2 · 2 · 2 · 2 · 2$],
    [Logaritmo], [La operación inversa de la potencia; sirve para comprimir números grandes],
    [Complejidad], [Una forma de describir cómo crece el tiempo cuando crece el problema],
  )
]

#heading(level: 2)[Notación que aparece]

#align(center)[
  #table(
    columns: (auto, auto, 1fr),
    ..table-style,
    table.header([Símbolo], [Se lee], [Significado]),
    [$n$], [ene], [posición dentro de la lista: 0, 1, 2, 3...],
    [$a_n$], [a sub ene], [el número que ocupa la posición $n$],
    [$F_n$], [efe sub ene], [el número de Fibonacci en la posición $n$],
    [$A(x)$], [a de equis], [la función generatriz que guarda toda la lista],
    [$sum$], [sumatoria], [sumar muchos términos],
    [$phi$], [fi], [número áureo, aproximadamente 1.618],
    [$psi$], [psi], [el otro número que aparece en la fórmula de Binet],
    [$Theta(...)$], [theta], [una forma de decir “crece como”],
    [$O(...)$], [o grande], [una forma de decir “no crece más rápido que”],
  )
]

#heading(level: 2)[Mapa y tiempos]

La presentación completa tiene 27 diapositivas. Si se explica con calma, puede
durar entre 20 y 25 minutos. Si hay poco tiempo, se puede usar el guion corto
del final.

#align(center)[
  #table(
    columns: (auto, auto, auto, 1fr),
    ..table-style,
    table.header([Bloque], [Diapositivas], [Tiempo], [Idea central]),
    [Apertura], [1–3], [2 min], [Presentar el tema y el recorrido],
    [Fundamentos], [4–6], [4 min], [Qué es una recurrencia y qué es una función generatriz],
    [Resolución], [7–12], [6 min], [Aplicar el método a tres casos],
    [Implementación], [13–16], [4 min], [Las tres formas de calcular y las nueve versiones],
    [Resultados], [17–22], [5 min], [Verificación, gráficas y complejidad],
    [Cierre], [23–27], [3 min], [Hallazgos, referencias y preguntas],
  )
]

#pagebreak()

// ---------------------------------------------------------------------------
// 2. Conceptos explicados con calma
// ---------------------------------------------------------------------------

#heading[Conceptos explicados con calma]

Esta parte es para el expositor que quiere entender el fondo antes de contar la
historia. No es necesario leerla completa antes de exponer, pero ayuda a
responder preguntas y a explicar las fórmulas sin miedo.

#heading(level: 2)[Una lista y una regla]

Una *sucesión* es una lista ordenada de números. Por ejemplo

$ 0, 1, 1, 2, 3, 5, 8, 13, ... $

Una *recurrencia* es una regla que dice cómo obtener cada número a partir de
los anteriores. En Fibonacci, cada número es la suma de los dos anteriores. Para
que la regla funcione hace falta un punto de partida: $F_0 = 0$ y $F_1 = 1$.

La recurrencia es como una receta que siempre mira hacia atrás. La fórmula
cerrada es como un atajo que mira directamente la posición que queremos.

#heading(level: 2)[Qué significa “fórmula cerrada”]

Una fórmula cerrada calcula el término $n$ sin recorrer todos los anteriores.
Por ejemplo, para la tercera recurrencia la fórmula es $a_n = 2^n - 1$. Si
queremos el término 30, calculamos $2^30 - 1$ directamente, sin escribir los 30
términos anteriores.

No todas las recurrencias tienen una fórmula cerrada sencilla. Cuando existe,
suele ser más cómoda para calcular valores grandes y para analizar cómo crece
la sucesión.

#heading(level: 2)[Una caja con etiquetas]

La función generatriz es una forma de guardar toda la lista en una sola
expresión:

$ A(x) = a_0 + a_1 x + a_2 x^2 + a_3 x^3 + ... $

La letra $x$ no es un número que tengamos que calcular. Es una etiqueta que
separa los compartimentos: $x^0$ guarda $a_0$, $x^1$ guarda $a_1$, $x^2$
guarda $a_2$, y así sucesivamente. Es como una caja con etiquetas.

La ventaja es que las operaciones con la lista se convierten en operaciones con
la caja. Sumar listas se convierte en sumar expresiones. Desplazar la lista se
convierte en multiplicar por $x$. Esa es la idea que permite resolver la
recurrencia.

#heading(level: 2)[Por qué multiplicar por $x^n$]

Multiplicar por $x^n$ es como mover una etiqueta. Si tenemos una lista guardada
en $A(x)$ y multiplicamos por $x$, cada término se desplaza una posición. Eso
permite representar “el término anterior” y “el término de hace dos pasos”.

Al multiplicar la recurrencia por $x^n$ y sumar todos los casos, las sumas
infinitas se reorganizan en términos de $A(x)$. Es un poco como cambiar el
orden de una fila: al final queda una ecuación algebraica normal.

#heading(level: 2)[Qué son las fracciones simples]

Cuando la caja queda como una fracción complicada, se puede separar en
fracciones más sencillas. Por ejemplo, una fracción con denominador
$(1-2x)(1-3x)$ se puede escribir como una suma de dos fracciones, una con
$1-2x$ y otra con $1-3x$.

Cada fracción sencilla representa una serie geométrica: $1/(1 - r x)$ guarda la
lista $1, r, r^2, r^3...$. Al sumar las dos series se obtiene la fórmula
cerrada. Separar en fracciones simples es como desarmar una máquina en piezas
que ya sabemos usar.

#heading(level: 2)[Qué son las raíces y por qué aparecen]

Las raíces son los valores que hacen cero el denominador. En la segunda
recurrencia, las raíces son 2 y 3. Cada raíz produce un tipo de crecimiento:
$2^n$ y $3^n$. La solución general es una combinación de esos dos crecimientos.

Las condiciones iniciales eligen cuánto de cada uno. En Fibonacci aparecen
$phi$ y $psi$; $phi$ es mayor que 1 y produce crecimiento, mientras que $psi$
está entre -1 y 1 y se hace cada vez más pequeño. Por eso, para $n$ grande,
manda $phi^n$.

#heading(level: 2)[Recursión, iteración y fórmula]

Hay tres formas de calcular lo mismo:

#set enum(numbering: "1.")
+ *Recursiva:* la función se llama a sí misma. Es como abrir muñecas rusas.
+ *Iterativa:* se avanza paso a paso guardando pocos valores. Es como subir una
  escalera.
+ *Cerrada:* se usa la fórmula directa. Es como tomar un atajo.

La recursiva es clara pero puede repetir mucho trabajo. La iterativa es más
eficiente en tiempo y memoria. La cerrada hace pocas operaciones matemáticas,
pero calcular potencias con decimales también tiene un costo.

#heading(level: 2)[Complejidad y escala logarítmica]

La complejidad describe cómo crece el tiempo cuando crece $n$. Un crecimiento
lineal significa que si $n$ se duplica, el tiempo se duplica. Un crecimiento
exponencial significa que cada paso multiplica el trabajo por una cantidad
mayor que 1.

Las gráficas usan escala logarítmica. En esa escala, cada cuadro vertical
multiplica por 10. Una recta indica crecimiento exponencial; una línea casi
horizontal indica costo constante. Es parecido a la escala de los terremotos:
un aumento pequeño en el dibujo puede representar un cambio enorme en la
realidad.

#heading(level: 2)[Precisión y redondeo]

La fórmula de Binet usa números decimales. Al calcular potencias y restar, el
resultado puede quedar como 832039.999999 en lugar de 832040. Por eso se
redondea al entero más cercano.

La verificación no acepta una diferencia: exige que el entero redondeado sea
exactamente el mismo que el de las otras implementaciones. En el rango de 0 a
30, los valores caben en enteros de 64 bits y la precisión es suficiente.

#pagebreak()

// ---------------------------------------------------------------------------
// 3. Recorrido diapositiva por diapositiva
// ---------------------------------------------------------------------------

#heading[Recorrido diapositiva por diapositiva]

#slide-section(1, "Portada")[
  *Qué se ve.* El título, el subtítulo, el nombre del grupo y los integrantes.

  *Explicación sencilla.* Esta diapositiva sirve para ubicar al público. No hay
  que explicar fórmulas todavía. Se presenta el tema y se dice qué va a obtener
  la audiencia: entender cómo una regla paso a paso se convierte en una fórmula
  directa, y cómo se comprueba que esa fórmula es correcta.

  #script-box[
    Buenos días. Somos el Grupo 1 y hoy vamos a hablar de funciones
    generatrices. La idea central es sencilla: muchas veces describimos una
    lista de números con una regla que usa los números anteriores. Nosotros
    vamos a mostrar cómo transformar esa regla en una fórmula directa, cómo
    comprobarla y cuánto tarda cada forma de calcularla. No hace falta saber
    programar para seguir la explicación.
  ]

  *Transición.* “Primero veamos el mapa de la presentación.”
]

#slide-section(2, "Contenido")[
  *Qué se ve.* Las cinco partes: introducción, resolución, implementación,
  verificación y resultados, conclusiones.

  *Explicación sencilla.* Es el recorrido del tema. Primero el problema, luego
  la herramienta, después tres ejemplos, más tarde la comprobación y el análisis
  de tiempos, y al final las conclusiones.

  #script-box[
    La presentación tiene cinco paradas. Primero entenderemos qué problema
    queremos resolver. Después veremos la herramienta matemática. Luego la
    aplicaremos a Fibonacci y a otras dos recurrencias. Más adelante
    comprobaremos que los resultados coinciden y compararemos los tiempos. Al
    final resumiremos lo aprendido.
  ]

  *Transición.* “Empecemos por el principio: ¿qué problema tenemos?”
]

#slide-section(3, "Introducción")[
  *Qué se ve.* Una diapositiva divisoria con el título “Introducción”.

  *Explicación sencilla.* No aporta contenido nuevo; sirve para ordenar la
  charla y avisar que comienza la primera parte.

  #script-box[
    Antes de entrar en las fórmulas, quiero explicar por qué este problema
    aparece en muchas situaciones: cuando contamos pasos de un algoritmo,
    cuando modelamos una población o cuando una regla depende de lo que pasó
    antes.
  ]

  *Transición.* “Veamos tres ideas que aparecen todo el tiempo.”
]

#slide-section(4, "Motivación")[
  *Qué se ve.* Tres viñetas, un recuadro con la idea central y una frase con el
  objetivo.

  *Explicación sencilla.* Una recurrencia es como una receta que dice “para
  obtener el siguiente número, usa los anteriores”. Por ejemplo, si una
  escalera tiene escalones y cada escalón se apoya en los dos anteriores,
  necesitamos una regla para subir. Una fórmula cerrada sería un atajo: en vez
  de subir escalón por escalón, calculamos directamente la altura.

  La función generatriz es el puente entre la receta y el atajo. Guarda toda la
  lista de números en una sola expresión.

  #script-box[
    Imaginen que quieren saber cuánto dinero tendrán dentro de 30 meses y cada
    mes depende de los dos meses anteriores. Podrían calcular mes por mes, pero
    sería lento. Una fórmula cerrada les daría el resultado directamente. La
    función generatriz es la herramienta que nos permite pasar de una regla
    repetitiva a esa fórmula directa.
  ]

  *Transición.* “Para usarla, primero tenemos que entender qué es exactamente.”
]

#slide-section(5, "¿Qué es una función generatriz?")[
  *Qué se ve.* La definición $A(x) = a_0 + a_1 x + a_2 x^2 + ...$, dos ejemplos
  de series geométricas y una nota sobre $1/(1 - r x)$.

  *Explicación sencilla.* No hay que imaginar $x$ como un número concreto. $x$
  es una etiqueta que separa las posiciones: $x^0$ guarda el primer término,
  $x^1$ el segundo, $x^2$ el tercero. Es como una caja con compartimentos
  etiquetados. La expresión completa guarda toda la lista.

  Los dos ejemplos muestran listas infinitas que se pueden escribir como una
  fracción. Eso es lo que hace poderosa a la herramienta: una fracción puede
  contener una lista infinita.

  #script-box[
    Piensen en una caja de herramientas con compartimentos. En el compartimento
    cero guardamos $a_0$, en el uno $a_1$, en el dos $a_2$. La función
    generatriz es la caja completa. Y hay un truco: algunas cajas se pueden
    escribir como una fracción muy corta. Por ejemplo, $1/(1-x)$ guarda la
    lista 1, 1, 1, 1...
  ]

  *Transición.* “Con esta caja, podemos convertir una recurrencia en una ecuación.”
]

#slide-section(6, "Método general")[
  *Qué se ve.* Seis pasos numerados y una frase sobre el denominador y el
  polinomio característico.

  *Explicación sencilla.* Es una receta de seis pasos. No hay que memorizarla:
  la vamos a repetir tres veces. Primero escribimos la caja, después
  multiplicamos la regla por $x^n$, sumamos, usamos los valores iniciales,
  despejamos y finalmente separamos en fracciones simples para leer los
  coeficientes.

  #script-box[
    Este es el procedimiento que vamos a seguir. Es como una receta de cocina:
    seis pasos, siempre los mismos. Primero definimos la caja. Segundo,
    traducimos la regla. Tercero, usamos los valores iniciales. Cuarto,
    despejamos. Quinto, separamos en partes simples. Sexto, leemos el resultado.
    Vamos a repetir esta receta tres veces.
  ]

  *Transición.* “Primera receta: Fibonacci.”
]

#slide-section(7, "Resolución de las recurrencias")[
  *Qué se ve.* La diapositiva divisoria de la segunda parte.

  *Explicación sencilla.* Sirve para avisar que empieza la parte central: tres
  ejemplos resueltos paso a paso.

  #script-box[
    Ahora sí, vamos a resolver. Empezaremos por Fibonacci, que es el ejemplo
    más conocido, y después veremos dos recurrencias parecidas.
  ]

  *Transición.* “Fibonacci: la regla y su caja.”
]

#slide-section(8, "Fibonacci: planteamiento")[
  *Qué se ve.* Tres pasos: definir la sucesión, multiplicar por $x^n$ y sumar,
  y expresar las sumas con $A(x)$.

  *Explicación sencilla.* Fibonacci empieza con 0 y 1. Cada número siguiente
  es la suma de los dos anteriores: 0, 1, 1, 2, 3, 5, 8... La recurrencia dice
  exactamente eso.

  Al multiplicar por $x^n$ y sumar, la suma de los términos anteriores se
  convierte en $x A(x)$. La suma de los dos anteriores se convierte en
  $x^2 A(x)$. Por eso aparece la ecuación $A(x) = x + x A(x) + x^2 A(x)$.

  #script-box[
    Fibonacci es fácil de reconocer: 0, 1, 1, 2, 3, 5, 8. Cada número es la suma
    de los dos anteriores. Si guardamos toda la lista en la caja $A(x)$, la
    regla se transforma en una ecuación. El término $x$ viene de los valores
    iniciales, y las dos sumas se convierten en $x A(x)$ y $x^2 A(x)$. Al despejar
    queda $A(x) = x/(1-x-x^2)$.
  ]

  *Transición.* “Esa fracción contiene toda la lista; ahora vamos a sacar la
  fórmula.”
]

#slide-section(9, "Fibonacci: de la función generatriz a Binet")[
  *Qué se ve.* Los pasos 4, 5 y 6: factorizar el denominador, separar en
  fracciones simples y leer el coeficiente. Aparecen $phi$, $psi$ y la fórmula
  de Binet.

  *Explicación sencilla.* El denominador $1-x-x^2$ se puede escribir como
  $(1-phi x)(1-psi x)$. Es como partir una fracción grande en dos fracciones
  más simples. Cada fracción simple representa una serie geométrica. Al leer el
  coeficiente de $x^n$ aparecen $phi^n$ y $psi^n$.

  La fórmula de Binet es
  $F_n = (phi^n - psi^n)/sqrt(5)$. No hay que memorizarla; lo importante es que
  sale de separar la caja en partes simples. $phi$ es aproximadamente 1.618 y
  $psi$ es aproximadamente -0.618. Como $psi$ está entre -1 y 1, $psi^n$ se
  hace muy pequeño cuando $n$ crece.

  #script-box[
    Esta es la parte más técnica, pero la idea es simple: partimos la fracción
    en dos partes. Una produce $phi^n$ y la otra produce $psi^n$. Al combinarlas
    y dividir entre raíz de 5 obtenemos la fórmula de Binet. Para $n=30$,
    $F_30$ es 832 040. Y como $psi^n$ se vuelve diminuto, para valores grandes
    la fórmula se parece mucho a $phi^n$ dividido entre raíz de 5.
  ]

  *Transición.* “La misma receta funciona para otras recurrencias.”
]

#slide-section(10, "Segunda recurrencia")[
  *Qué se ve.* El planteamiento, los pasos para obtener $A(x)$ y la solución
  $a_n = 3^n - 2^n$.

  *Explicación sencilla.* La regla es
  $a_n = 5a_(n-1) - 6a_(n-2)$, con $a_0=0$ y $a_1=1$. Es parecida a Fibonacci,
  pero los coeficientes 5 y -6 hacen que el denominador tenga raíces 2 y 3.

  Al despejar, la caja queda
  $A(x)=x/((1-2x)(1-3x))$. Al separar en fracciones simples aparecen
  $1/(1-3x)$ y $1/(1-2x)$, que producen $3^n$ y $2^n$. Por eso la fórmula es
  $a_n=3^n-2^n$. Las condiciones iniciales eligen los coeficientes.

  #script-box[
    Aquí cambian los números, pero el método es el mismo. La regla usa los dos
    términos anteriores con coeficientes 5 y -6. Al construir la caja aparece
    una fracción con raíces 2 y 3. Cada raíz produce una serie: $2^n$ y $3^n$.
    Con las condiciones iniciales se ajustan los signos y queda $3^n-2^n$.
    Para $n=30$ el valor es 205 890 058 352 825.
  ]

  *Transición.* “La tercera recurrencia tiene un término extra, el +1.”
]

#slide-section(11, "Tercera recurrencia")[
  *Qué se ve.* La regla $a_n=2a_(n-1)+1$, los pasos para obtener $A(x)$ y la
  solución $a_n=2^n-1$.

  *Explicación sencilla.* Esta regla dice: toma el término anterior,
  multiplícalo por 2 y súmale 1. La lista empieza 0, 1, 3, 7, 15, 31... El
  cambio $b_n=a_n+1$ convierte la regla en $b_n=2b_(n-1)$, que es una
  progresión geométrica: cada término es el doble del anterior.

  Por eso $b_n=2^n$ y $a_n=2^n-1$. La función generatriz también lo confirma:
  $A(x)=x/((1-x)(1-2x))$.

  #script-box[
    Esta es la más sencilla de las tres. Si al término anterior lo multiplico
    por 2 y le sumo 1, la lista crece muy rápido: 0, 1, 3, 7, 15. El truco es
    sumar 1 para convertirla en una progresión geométrica. Así aparece $2^n-1$.
    Para $n=30$ el valor es 1 073 741 823.
  ]

  *Transición.* “Veamos las tres soluciones juntas.”
]

#slide-section(12, "Resumen de las soluciones")[
  *Qué se ve.* Una tabla con recurrencia, condiciones iniciales, raíces y
  fórmula cerrada.

  *Explicación sencilla.* Es el mapa de los tres resultados. La tabla permite
  comparar: todas usan el mismo método, pero cambian las condiciones iniciales,
  las raíces y la fórmula final. Fibonacci tiene dos raíces, $phi$ y $psi$; la
  segunda tiene 2 y 3; la tercera tiene una raíz 2 y un término constante que se
  absorbe con el cambio $b_n=a_n+1$.

  #script-box[
    Esta tabla resume todo. Si la audiencia solo recuerda una diapositiva, que
    sea esta: tres recurrencias, tres conjuntos de condiciones iniciales, tres
    fórmulas cerradas. El procedimiento no cambió; solo cambiaron los números.
  ]

  *Transición.* “Ahora que tenemos las fórmulas, veamos cómo se calculan en la
  práctica.”
]

#slide-section(13, "Implementación en C++")[
  *Qué se ve.* La diapositiva divisoria de la parte de implementación.

  *Explicación sencilla.* Aquí se muestra cómo llevar las fórmulas a un
  programa. No hace falta saber programar; lo importante es entender que hay
  tres formas de calcular lo mismo y que cada una tiene un costo distinto.

  #script-box[
    Vamos a comparar tres formas de calcular: una que repite la regla, una que
    avanza paso a paso y una que usa la fórmula directa. No se preocupen por el
    código; lo importante es la idea de cada método.
  ]

  *Transición.* “Primero, la versión que se llama a sí misma.”
]

#slide-section(14, "Versión recursiva e iterativa")[
  *Qué se ve.* Dos fragmentos de código: la función recursiva y la iterativa,
  con una explicación del costo de cada una.

  *Explicación sencilla.* La versión recursiva es como una muñeca rusa: para
  calcular un número, la función se llama a sí misma para los dos anteriores.
  Eso genera un árbol de llamadas y repite muchos cálculos. Por eso el tiempo
  crece de forma exponencial.

  La versión iterativa es como subir una escalera: empieza en 0 y 1 y avanza
  hasta $n$ guardando solo dos valores. No repite cálculos y usa memoria
  constante. Su tiempo crece de forma lineal.

  #script-box[
    No lean el código; miren la forma. La recursiva se llama a sí misma y se
    ramifica. La iterativa hace un bucle: guarda dos números, calcula el
    siguiente y avanza. La primera es elegante pero lenta; la segunda es más
    larga de escribir pero mucho más eficiente.
  ]

  *Transición.* “La tercera forma evita el bucle y usa la fórmula directamente.”
]

#slide-section(15, "Versión con fórmula cerrada")[
  *Qué se ve.* El código de la fórmula de Binet, con `sqrt(5)`, `phi`, `psi`,
  `pow` y redondeo.

  *Explicación sencilla.* Esta versión no repite la regla ni hace un bucle:
  evalúa directamente la fórmula. `sqrt(5)` significa raíz de 5; `pow` calcula
  una potencia; `llround` redondea al entero más cercano. En teoría es la más
  rápida porque hace pocas operaciones, pero en la práctica calcular potencias
  y redondear tiene un costo.

  #script-box[
    Esta es la versión “atajo”: usa la fórmula de Binet directamente. La raíz
    de 5 aparece en la fórmula; `pow` calcula las potencias de $phi$ y $psi$; y
    al final se redondea porque trabajamos con decimales. Es elegante, pero no
    siempre es la más rápida en la computadora.
  ]

  *Transición.* “Estas tres ideas se repiten para las tres recurrencias.”
]

#slide-section(16, "Las nueve implementaciones")[
  *Qué se ve.* Una tabla de 3 filas por 3 columnas con los nombres de las nueve
  funciones.

  *Explicación sencilla.* Cada fila es una recurrencia y cada columna un método.
  En total son nueve herramientas. En la presentación se muestra el código de
  Fibonacci; las otras dos recurrencias siguen exactamente el mismo patrón.
  El código completo está en el archivo `src/recurrences.cppm`.

  #script-box[
    Piensen en una caja de herramientas con nueve compartimentos. Tres
    recurrencias por tres métodos. Mostramos el código de Fibonacci para no
    llenar la pantalla de texto, pero las otras seis funciones existen y siguen
    la misma idea. En los apéndices están las versiones de la segunda y la
    tercera recurrencia.
  ]

  *Transición.* “Ahora comprobemos que las nueve dan los mismos resultados.”
]

#slide-section(17, "Verificación y resultados")[
  *Qué se ve.* La diapositiva divisoria de la cuarta parte.

  *Explicación sencilla.* Es el momento de comprobar. No basta con que la
  fórmula se vea bonita: tiene que dar los mismos números que la regla original.

  #script-box[
    Aquí viene una parte importante: la confianza. Vamos a comparar las tres
    formas de calcular para cada valor de $n$ y verificar que coincidan
    exactamente.
  ]

  *Transición.* “Primero, la verificación numérica.”
]

#slide-section(18, "Verificación exacta")[
  *Qué se ve.* El resultado 93/93, una tabla resumen y una tabla con valores de
  ejemplo.

  *Explicación sencilla.* Para cada $n$ entre 0 y 30 se calcula el valor con las
  tres implementaciones. Hay 31 valores por recurrencia y 3 recurrencias: 93
  comparaciones. Todas coinciden exactamente. No se usa una tolerancia: se exige
  igualdad entera después del redondeo.

  #script-box[
    La verificación es como usar tres calculadoras distintas y comprobar que
    dan el mismo resultado. Para cada $n$ calculamos el valor de las tres
    formas. Son 31 valores por recurrencia, 93 comparaciones en total, y todas
    coinciden. Eso nos dice que la fórmula cerrada y las versiones recursiva e
    iterativa son equivalentes en este rango.
  ]

  *Transición.* “Ahora veamos cuánto tarda cada método.”
]

#slide-section(19, "Fibonacci: tiempo vs n")[
  *Qué se ve.* Una gráfica con $n$ en el eje horizontal y tiempo por llamada en
  el eje vertical, en escala logarítmica.

  *Explicación sencilla.* La escala vertical no avanza de uno en uno: cada
  cuadro multiplica por 10. Eso permite ver desde nanosegundos hasta
  milisegundos en la misma imagen. Una línea recta en esta escala significa
  crecimiento exponencial. Una línea casi horizontal significa costo constante.

  La línea roja (recursiva) sube como una recta: crece exponencialmente. La azul
  (iterativa) y la verde (cerrada) se mantienen bajas.

  #script-box[
    Miren la forma, no los números exactos. La línea roja sube en línea recta:
    cada paso adicional multiplica el trabajo. La azul y la verde son casi
    planas. La escala es logarítmica, así que una subida pequeña en el dibujo
    puede representar un aumento enorme en tiempo real.
  ]

  *Transición.* “La segunda recurrencia tiene la misma forma.”
]

#slide-section(20, "Segunda recurrencia: tiempo vs n")[
  *Qué se ve.* Una gráfica parecida a la de Fibonacci, con las tres versiones.

  *Explicación sencilla.* El árbol de llamadas es el mismo que el de Fibonacci:
  cada llamada genera dos llamadas más. Por eso la recursiva también crece de
  forma exponencial. La diferencia es el costo aritmético: multiplicar por 5 y
  restar 6 es un poco más caro. La iterativa y la cerrada siguen siendo mucho
  más rápidas.

  #script-box[
    La forma es casi idéntica a Fibonacci. Eso confirma que lo importante no es
    la fórmula exacta, sino la estructura de la recurrencia: si cada término
    necesita dos llamadas, el árbol crece muy rápido. La diferencia de tiempo
    viene del costo de las multiplicaciones.
  ]

  *Transición.* “La tercera recurrencia rompe el patrón.”
]

#slide-section(21, "Tercera recurrencia y comparación")[
  *Qué se ve.* Dos gráficas: la tercera recurrencia y una comparación de las
  tres versiones recursivas.

  *Explicación sencilla.* La tercera recurrencia solo hace una llamada por
  nivel. Por eso su versión recursiva crece de forma lineal, no exponencial. En
  la comparación, Fibonacci y la segunda recurrencia suben como rectas; la
  tercera se mantiene mucho más baja.

  #script-box[
    Aquí se ve el contraste. La tercera recurrencia no se ramifica: hace una
    sola llamada por nivel. Por eso su costo es lineal. Las otras dos se
    ramifican y crecen exponencialmente. La estructura recursiva, no solo la
    fórmula, determina el orden de magnitud del tiempo.
  ]

  *Transición.* “Pongamos números a esa diferencia.”
]

#slide-section(22, "Complejidad")[
  *Qué se ve.* Una tabla con la complejidad de cada método, el número de
  llamadas y una frase sobre la diferencia clave.

  *Explicación sencilla.* Para las dos primeras recurrencias, la versión
  recursiva hace 2 692 537 llamadas cuando $n=30$. La tercera hace solo 31. Esa
  diferencia enorme explica por qué una tarda milisegundos y la otra
  nanosegundos. La versión iterativa es lineal y la cerrada es constante en
  operaciones matemáticas, aunque `pow` tiene un costo real.

  #script-box[
    Aquí está la explicación de las gráficas: 2 692 537 llamadas frente a 31.
    No es que la computadora sea lenta; es que el algoritmo hace muchísimo más
    trabajo. La versión iterativa hace una cantidad lineal de pasos. La fórmula
    cerrada hace pocas operaciones, pero calcular potencias no es gratis.
  ]

  *Transición.* “Con esto podemos cerrar.”
]

#slide-section(23, "Conclusiones")[
  *Qué se ve.* La diapositiva divisoria de la última parte.

  *Explicación sencilla.* Es el momento de recapitular y responder preguntas.

  #script-box[
    Para terminar, quiero resumir tres ideas: el método funciona, la
    verificación fue exacta y la elección del método depende del problema.
  ]

  *Transición.* “Estos son los hallazgos.”
]

#slide-section(24, "Hallazgos")[
  *Qué se ve.* Dos recuadros, Método y Resultados, con las ideas principales.

  *Explicación sencilla.* El método de las funciones generatrices convierte una
  recurrencia en una ecuación algebraica. Las fracciones simples producen las
  fórmulas cerradas. Las 93 comparaciones coinciden. La recursión es exponencial
  en las recurrencias de segundo orden; la iterativa es la más conveniente para
  $n$ hasta 30; la cerrada no siempre gana porque `pow` es costoso.

  #script-box[
    Tres ideas para llevarse. Primera: el método es sistemático y funciona para
    las tres recurrencias. Segunda: las tres implementaciones coinciden
    exactamente en los 93 casos. Tercera: la versión más elegante no siempre es
    la más rápida; para este rango, la iterativa es la mejor opción práctica.
  ]

  *Transición.* “Los apéndices muestran el código de las otras dos
  recurrencias.”
]

#slide-section(25, "Apéndice: segunda recurrencia")[
  *Qué se ve.* El código de las tres versiones de la segunda recurrencia.

  *Explicación sencilla.* Es material de apoyo. No hace falta leerlo en voz
  alta. Sirve para que el público interesado vea que las tres versiones existen
  y que siguen el mismo patrón que Fibonacci.

  #script-box[
    En el apéndice está el código de la segunda recurrencia. Es el mismo patrón:
    una versión recursiva, una iterativa y una cerrada. No lo vamos a leer, pero
    queda como evidencia de que las nueve implementaciones están completas.
  ]

  *Transición.* “El último apéndice muestra la tercera recurrencia.”
]

#slide-section(26, "Apéndice: tercera recurrencia")[
  *Qué se ve.* El código de las tres versiones de la tercera recurrencia.

  *Explicación sencilla.* Igual que el anterior: material de apoyo. La tercera
  es la más sencilla porque solo hace una llamada por nivel.

  #script-box[
    Aquí está la tercera recurrencia. Es la más corta de las tres porque su
    versión recursiva no se ramifica. Con esto quedan mostradas las nueve
    implementaciones.
  ]

  *Transición.* “Cerramos con las referencias y el agradecimiento.”
]

#slide-section(27, "Referencias y cierre")[
  *Qué se ve.* Cuatro libros de referencia y un mensaje de gracias.

  *Explicación sencilla.* Las referencias son para quien quiera profundizar.
  No es necesario leerlas para entender la charla. El cierre agradece y abre el
  espacio para preguntas.

  #script-box[
    Estas son las referencias principales: matemática concreta, funciones
    generatrices, matemática discreta y análisis de algoritmos. Si quieren
    profundizar, son un buen punto de partida. Muchas gracias por su atención.
    ¿Tienen alguna pregunta?
  ]
]

#pagebreak()

// ---------------------------------------------------------------------------
// 3. Preguntas frecuentes
// ---------------------------------------------------------------------------

#heading[Preguntas frecuentes]

#heading(level: 2)[¿Qué es una recurrencia, en una frase?]

Una regla que dice cómo obtener el siguiente número usando uno o varios números
anteriores. Es una receta paso a paso.

#heading(level: 2)[¿Por qué no basta con la recurrencia?]

Porque para calcular un término lejano hay que calcular todos los anteriores.
Una fórmula cerrada permite saltar directamente al término que interesa.

#heading(level: 2)[¿Qué es una función generatriz?]

Una forma de guardar toda la lista de números en una sola expresión. No es una
función para dibujar: es una caja algebraica que codifica la sucesión.

#heading(level: 2)[¿Por qué aparece una $x$ si no la conocemos?]

Porque $x$ no es un número que haya que calcular. Es una etiqueta que separa
las posiciones: $x^0$ guarda el primer término, $x^1$ el segundo, y así
sucesivamente. Al final igualamos coeficientes.

#heading(level: 2)[¿Qué significa “fórmula cerrada”?]

Una expresión que calcula directamente el término $n$ usando operaciones
conocidas, sin recorrer la lista anterior. Por ejemplo, $F_n$ se calcula con
potencias de $phi$ y $psi$.

#heading(level: 2)[¿Por qué la versión recursiva es más lenta?]

Porque se llama a sí misma muchas veces y repite los mismos cálculos. Es como
calcular varias veces la misma suma en lugar de guardarla.

#heading(level: 2)[¿Por qué la fórmula cerrada no es siempre la más rápida?]

Porque calcular potencias con decimales y redondear tiene un costo. En teoría
hace pocas operaciones; en la práctica, la biblioteca matemática puede tardar
más que un bucle simple.

#heading(level: 2)[¿Qué significa la escala logarítmica de las gráficas?]

Que cada paso vertical multiplica por 10. Sirve para ver a la vez valores muy
pequeños y muy grandes. Una recta en esa escala indica crecimiento exponencial.

#heading(level: 2)[¿Qué significan $Theta$ y $O$?]

Son formas de describir cómo crece el tiempo cuando crece $n$. $Theta(phi^n)$
significa que el tiempo crece como $phi^n$. $O(1)$ significa que no depende de
$n$ en número de operaciones.

#heading(level: 2)[¿Por qué se verifica solo hasta $n=30$?]

Porque es un rango manejable para comparar las tres implementaciones y para
que los valores caben en enteros de 64 bits. La verificación se puede extender,
pero requeriría más tiempo y posiblemente otra representación numérica.

#heading(level: 2)[¿Esto tiene aplicaciones reales?]

Sí. Las recurrencias aparecen en el análisis de algoritmos, en modelos de
población, en finanzas, en biología y en procesamiento de señales. Las funciones
generatrices son una herramienta estándar de matemática discreta y análisis de
algoritmos.

#heading(level: 2)[¿Por qué se eligió C++?]

Porque permite medir tiempos con precisión, trabajar con enteros de 64 bits y
controlar el costo de las operaciones. El objetivo de la charla no es enseñar
C++, sino comparar los métodos.

#pagebreak()

// ---------------------------------------------------------------------------
// 4. Guion corto y consejos
// ---------------------------------------------------------------------------

#heading[Guion corto y consejos]

#heading(level: 2)[Guion de 12 minutos]

#align(center)[
  #table(
    columns: (auto, auto, 1fr),
    ..table-style,
    table.header([Minuto], [Diapositivas], [Qué decir]),
    [0–1], [1–2], [Presentación y recorrido],
    [1–4], [3–6], [Qué es una recurrencia y qué es una función generatriz],
    [4–8], [7–12], [Fibonacci y las otras dos recurrencias, sin entrar en todos los detalles],
    [8–10], [13–16], [Tres formas de calcular y las nueve implementaciones],
    [10–11], [17–22], [Verificación 93/93 y lectura de las gráficas],
    [11–12], [23–27], [Tres conclusiones, gracias y preguntas],
  )
]

#heading(level: 2)[Consejos para exponer]

#set enum(numbering: "1.")
+ *No leas las diapositivas.* Úsalas como apoyo; mira al público.
+ *Empieza con una imagen cotidiana.* Escalera, receta, caja de herramientas o
  calculadora.
+ *Repite la misma estructura.* “Esta es la regla, esta es la caja, esta es la
  fórmula”. La repetición ayuda a seguir la charla.
+ *No expliques el código línea por línea.* Di qué hace y por qué importa.
+ *Haz pausas después de las gráficas.* Deja que el público mire la forma antes
  de dar números.
+ *Aclara que $x$ es una etiqueta,* no un número que hay que calcular.
+ *No prometas que la fórmula cerrada siempre es más rápida.* Los datos muestran
  lo contrario en este rango.
+ *Cierra con tres ideas.* Método, verificación y elección práctica.

#heading(level: 2)[Errores comunes]

- Decir “esto es solo teoría”. Las tres implementaciones se comparan con datos
  reales.
- Decir “la fórmula cerrada es siempre mejor”. En este experimento no lo es.
- Leer los índices de las fórmulas sin explicar qué representan.
- Confundir recursión con iteración. La primera se llama a sí misma; la segunda
  usa un bucle.
- Decir que Fibonacci aparece en todas partes sin dar contexto. Mejor decir que
  es un ejemplo conocido y útil para aprender.

#heading(level: 2)[Frases puente que funcionan]

- “Hasta aquí la regla; ahora veamos la fórmula.”
- “Eso es lo que hace la computadora; lo importante es la idea.”
- “No miren los números exactos; miren la forma de la curva.”
- “La pregunta no es solo si funciona, sino cuánto tarda.”
- “Con esto ya podemos comparar los tres métodos.”

#pagebreak()

// ---------------------------------------------------------------------------
// 5. Glosario ampliado
// ---------------------------------------------------------------------------

#heading[Glosario ampliado]

#align(center)[
  #table(
    columns: (auto, 1fr),
    ..table-style,
    table.header([Término], [Explicación]),
    [Algoritmo], [Conjunto de pasos ordenados para resolver un problema],
    [Bucle], [Repetición de una acción varias veces],
    [Coeficiente], [Número que multiplica a una variable o a un término],
    [Condición inicial], [Valores con los que empieza una sucesión],
    [Exponencial], [Crecimiento muy rápido: cada paso multiplica por una cantidad mayor que 1],
    [Función generatriz], [Expresión que codifica una sucesión completa],
    [Lineal], [Crecimiento proporcional: si $n$ se duplica, el tiempo se duplica],
    [Logaritmo], [Operación que comprime escalas multiplicativas],
    [Polinomio característico], [Polinomio cuyas raíces explican el comportamiento de una recurrencia],
    [Raíz], [Valor que hace que una expresión sea cero; aquí indica el tipo de crecimiento],
    [Recursión], [Técnica en la que una función se llama a sí misma],
    [Serie geométrica], [Suma de potencias de una misma razón],
    [Sucesión], [Lista ordenada de números],
  )
]

#heading(level: 2)[Para profundizar]

- Ronald L. Graham, Donald E. Knuth y Oren Patashnik, *Concrete Mathematics*.
- Herbert S. Wilf, *generatingfunctionology*.
- Kenneth H. Rosen, *Discrete Mathematics and Its Applications*.
- Robert Sedgewick y Philippe Flajolet, *An Introduction to the Analysis of Algorithms*.

#pagebreak()

#heading[Cierre]

Esta guía no pretende reemplazar el informe técnico. Su objetivo es dar una
historia clara para la exposición: qué problema resolvemos, cómo lo resolvemos,
cómo comprobamos que está bien y qué aprendimos.

Si el público recuerda solo tres cosas, que sean estas:

#set enum(numbering: "1.")
+ Una recurrencia describe una lista paso a paso; una función generatriz la
  convierte en una expresión algebraica.
+ Las tres implementaciones coinciden exactamente en los 93 casos verificados.
+ La elección del método depende del problema: la recursión es clara, la
  iteración es eficiente y la fórmula cerrada no siempre es la más rápida.

#v(1.2em)
#align(center)[
  #text(size: 1.3em, weight: "bold", fill: accent)[¡Gracias!]
]
