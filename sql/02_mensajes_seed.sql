-- =====================================================================
-- bible-back · mensajes (lote 1 — 150 mensajes, 10 por categoría)
-- Ejecutar DESPUÉS de 01_mensajes.sql
--
--   mysql -u root -p --default-character-set=utf8mb4 bible -e "source sql/02_mensajes_seed.sql"
--
-- Re-ejecutable: usa INSERT IGNORE contra uq_mensajes_categoria_texto.
-- Toda referencia debe resolver contra bible_rv60. Auditar con:
--   GET http://localhost:4000/mensajes/validar
-- =====================================================================

USE bible;

SET @perdon    = (SELECT id FROM categorias WHERE slug = 'perdon');
SET @amor      = (SELECT id FROM categorias WHERE slug = 'amor');
SET @salvacion = (SELECT id FROM categorias WHERE slug = 'salvacion');
SET @fe        = (SELECT id FROM categorias WHERE slug = 'fe');
SET @esperanza = (SELECT id FROM categorias WHERE slug = 'esperanza');
SET @gracia    = (SELECT id FROM categorias WHERE slug = 'gracia');
SET @consuelo  = (SELECT id FROM categorias WHERE slug = 'consuelo');
SET @paz       = (SELECT id FROM categorias WHERE slug = 'paz');
SET @fortaleza = (SELECT id FROM categorias WHERE slug = 'fortaleza');
SET @oracion   = (SELECT id FROM categorias WHERE slug = 'oracion');
SET @gratitud  = (SELECT id FROM categorias WHERE slug = 'gratitud');
SET @adoracion = (SELECT id FROM categorias WHERE slug = 'adoracion');
SET @familia   = (SELECT id FROM categorias WHERE slug = 'familia');
SET @sabiduria = (SELECT id FROM categorias WHERE slug = 'sabiduria');
SET @servicio  = (SELECT id FROM categorias WHERE slug = 'servicio');

INSERT IGNORE INTO mensajes (texto, referencia, categoria_id) VALUES

-- ── Perdón ───────────────────────────────────────────────────────────
('El perdón de Dios no deja la deuda pendiente: la borra.', 'Salmos 103:12', @perdon),
('Confesar no es humillarse, es abrir la puerta a la libertad.', '1 Juan 1:9', @perdon),
('Dios decidió no traer más a memoria tu pasado.', 'Isaías 43:25', @perdon),
('Perdonar a otro es soltar la cadena que también te ataba a ti.', 'Efesios 4:32', @perdon),
('No hay mancha tan roja que su gracia no pueda dejar blanca.', 'Isaías 1:18', @perdon),
('La medida con que perdonas es la medida en que vives libre.', 'Mateo 6:14', @perdon),
('Setenta veces siete: el perdón verdadero no lleva la cuenta.', 'Mateo 18:22', @perdon),
('Desde la cruz pidió perdón por los que lo estaban hiriendo.', 'Lucas 23:34', @perdon),
('Dios ya está dispuesto a perdonar antes de que termines de pedirlo.', 'Salmos 86:5', @perdon),
('El que encubre su pecado no prospera; el que lo confiesa halla misericordia.', 'Proverbios 28:13', @perdon),

-- ── Amor ─────────────────────────────────────────────────────────────
('Dios no te amó porque fueras digno; te amó y por eso eres suyo.', 'Romanos 5:8', @amor),
('Su amor no depende de que hoy hayas tenido un buen día.', 'Jeremías 31:3', @amor),
('Nada en toda la creación puede separarte del amor de Cristo.', 'Romanos 8:39', @amor),
('El amor es la única deuda que vale la pena dejar siempre abierta.', 'Romanos 13:8', @amor),
('Amar no es un sentimiento que llega: es una decisión que se sostiene.', '1 Corintios 13:4', @amor),
('Amamos porque él nos amó primero.', '1 Juan 4:19', @amor),
('El amor más grande se mide por lo que está dispuesto a entregar.', 'Juan 15:13', @amor),
('Dios no solamente ama: el amor es su nombre.', '1 Juan 4:8', @amor),
('El amor cubre multitud de faltas.', '1 Pedro 4:8', @amor),
('De tal manera amó Dios al mundo, que entregó lo que más amaba.', 'Juan 3:16', @amor),

-- ── Salvación ────────────────────────────────────────────────────────
('La salvación no se gana con esfuerzo: se recibe con fe.', 'Efesios 2:8', @salvacion),
('No hay otro nombre bajo el cielo en que podamos ser salvos.', 'Hechos 4:12', @salvacion),
('Cristo murió por nosotros cuando aún éramos pecadores.', 'Romanos 5:8', @salvacion),
('Confiesa con tu boca y cree en tu corazón: serás salvo.', 'Romanos 10:9', @salvacion),
('En Cristo eres nueva criatura: lo viejo ya pasó.', '2 Corintios 5:17', @salvacion),
('Ya no hay ninguna condenación para los que están en Cristo Jesús.', 'Romanos 8:1', @salvacion),
('Vino a buscar y a salvar lo que se había perdido.', 'Lucas 19:10', @salvacion),
('La puerta sigue abierta: todo aquel que invoque su nombre será salvo.', 'Romanos 10:13', @salvacion),
('Jesús no señala el camino: él es el camino.', 'Juan 14:6', @salvacion),
('Fuimos rescatados, y el precio fue su sangre.', '1 Pedro 1:18-19', @salvacion),

-- ── Fe ───────────────────────────────────────────────────────────────
('La fe es la certeza de lo que se espera y la convicción de lo que no se ve.', 'Hebreos 11:1', @fe),
('Caminamos por fe, no por vista.', '2 Corintios 5:7', @fe),
('Sin fe es imposible agradar a Dios.', 'Hebreos 11:6', @fe),
('Fe del tamaño de un grano de mostaza, y el monte se mueve.', 'Mateo 17:20', @fe),
('La fe viene por el oír la palabra de Dios.', 'Romanos 10:17', @fe),
('Bienaventurados los que creyeron sin haber visto.', 'Juan 20:29', @fe),
('Abraham obedeció y salió sin saber a dónde iba.', 'Hebreos 11:8', @fe),
('Creo, Señor; ayuda mi incredulidad.', 'Marcos 9:24', @fe),
('La fe sin obras está muerta.', 'Santiago 2:17', @fe),
('Al que cree, todo le es posible.', 'Marcos 9:23', @fe),

-- ── Esperanza ────────────────────────────────────────────────────────
('La esperanza puesta en Dios no avergüenza.', 'Romanos 5:5', @esperanza),
('Los que esperan en el Señor renuevan sus fuerzas.', 'Isaías 40:31', @esperanza),
('Sus pensamientos hacia ti son de paz, para darte un futuro.', 'Jeremías 29:11', @esperanza),
('El llanto puede durar la noche, pero a la mañana viene la alegría.', 'Salmos 30:5', @esperanza),
('Esta esperanza es ancla del alma: segura y firme.', 'Hebreos 6:19', @esperanza),
('Lo que sufrimos ahora no se compara con la gloria que viene.', 'Romanos 8:18', @esperanza),
('Él enjugará toda lágrima de sus ojos.', 'Apocalipsis 21:4', @esperanza),
('Espera en Dios: aún has de alabarle.', 'Salmos 42:11', @esperanza),
('Sus misericordias son nuevas cada mañana.', 'Lamentaciones 3:23', @esperanza),
('El que comenzó en ti la buena obra, la va a terminar.', 'Filipenses 1:6', @esperanza),

-- ── Gracia ───────────────────────────────────────────────────────────
('Bástate mi gracia: en tu debilidad se perfecciona su poder.', '2 Corintios 12:9', @gracia),
('Por gracia eres salvo, y eso no procede de ti.', 'Efesios 2:8', @gracia),
('Donde el pecado abundó, sobreabundó la gracia.', 'Romanos 5:20', @gracia),
('La gracia no es permiso para pecar: es poder para vivir distinto.', 'Tito 2:11-12', @gracia),
('Acércate con confianza al trono de la gracia.', 'Hebreos 4:16', @gracia),
('Ya no estás bajo la ley, sino bajo la gracia.', 'Romanos 6:14', @gracia),
('Por la gracia de Dios soy lo que soy.', '1 Corintios 15:10', @gracia),
('De su plenitud recibimos todos gracia sobre gracia.', 'Juan 1:16', @gracia),
('Dios resiste a los soberbios y da gracia a los humildes.', 'Santiago 4:6', @gracia),
('Nadie queda fuera del alcance de su misericordia.', 'Lamentaciones 3:22', @gracia),

-- ── Consuelo ─────────────────────────────────────────────────────────
('Cercano está el Señor a los quebrantados de corazón.', 'Salmos 34:18', @consuelo),
('Dios te consuela para que puedas consolar a otro.', '2 Corintios 1:4', @consuelo),
('Bienaventurados los que lloran, porque recibirán consolación.', 'Mateo 5:4', @consuelo),
('Echa sobre él toda tu ansiedad, porque él tiene cuidado de ti.', '1 Pedro 5:7', @consuelo),
('Aunque ande en valle de sombra de muerte, no temeré mal alguno.', 'Salmos 23:4', @consuelo),
('Dios guarda la cuenta de tus lágrimas: ninguna se pierde.', 'Salmos 56:8', @consuelo),
('Venid a mí todos los que estáis trabajados y cargados.', 'Mateo 11:28', @consuelo),
('No te dejará ni te desamparará.', 'Deuteronomio 31:6', @consuelo),
('Él sana a los quebrantados de corazón y venda sus heridas.', 'Salmos 147:3', @consuelo),
('Cuando pases por las aguas, yo estaré contigo.', 'Isaías 43:2', @consuelo),

-- ── Paz ──────────────────────────────────────────────────────────────
('Mi paz os dejo, mi paz os doy; no como el mundo la da.', 'Juan 14:27', @paz),
('La paz de Dios guarda tu corazón aunque todavía no entiendas.', 'Filipenses 4:7', @paz),
('Por nada estéis afanosos: presentad todo a Dios en oración.', 'Filipenses 4:6', @paz),
('Guardarás en completa paz a aquel cuyo pensamiento persevera en ti.', 'Isaías 26:3', @paz),
('En paz me acostaré y asimismo dormiré.', 'Salmos 4:8', @paz),
('En el mundo tendréis aflicción, pero confiad: yo he vencido al mundo.', 'Juan 16:33', @paz),
('Estad quietos y conoced que yo soy Dios.', 'Salmos 46:10', @paz),
('La congoja abate el corazón, mas la buena palabra lo alegra.', 'Proverbios 12:25', @paz),
('No os afanéis por el día de mañana.', 'Mateo 6:34', @paz),
('Justificados por la fe, tenemos paz para con Dios.', 'Romanos 5:1', @paz),

-- ── Fortaleza ────────────────────────────────────────────────────────
('Todo lo puedo en Cristo que me fortalece.', 'Filipenses 4:13', @fortaleza),
('El gozo del Señor es vuestra fuerza.', 'Nehemías 8:10', @fortaleza),
('Esfuérzate y sé valiente: no temas, porque él va contigo.', 'Josué 1:9', @fortaleza),
('Dios es nuestro amparo y fortaleza, pronto auxilio en las tribulaciones.', 'Salmos 46:1', @fortaleza),
('Cuando soy débil, entonces soy fuerte.', '2 Corintios 12:10', @fortaleza),
('Él da esfuerzo al cansado y multiplica las fuerzas al que no tiene ningunas.', 'Isaías 40:29', @fortaleza),
('No con ejército ni con fuerza, sino con mi Espíritu.', 'Zacarías 4:6', @fortaleza),
('Atribulados, pero no angustiados; derribados, pero no destruidos.', '2 Corintios 4:8-9', @fortaleza),
('El Señor es mi luz y mi salvación, ¿de quién temeré?', 'Salmos 27:1', @fortaleza),
('Somos más que vencedores por medio de aquel que nos amó.', 'Romanos 8:37', @fortaleza),

-- ── Oración ──────────────────────────────────────────────────────────
('Orad sin cesar.', '1 Tesalonicenses 5:17', @oracion),
('Clama a mí, y yo te responderé y te enseñaré cosas grandes.', 'Jeremías 33:3', @oracion),
('Pedid, y se os dará; buscad, y hallaréis.', 'Mateo 7:7', @oracion),
('La oración eficaz del justo puede mucho.', 'Santiago 5:16', @oracion),
('Si se humillare mi pueblo y orare, yo sanaré su tierra.', '2 Crónicas 7:14', @oracion),
('Cuando ores, entra en tu aposento y cierra la puerta.', 'Mateo 6:6', @oracion),
('El Espíritu intercede por nosotros cuando no sabemos qué pedir.', 'Romanos 8:26', @oracion),
('De madrugada, siendo aún muy oscuro, él se apartaba a orar.', 'Marcos 1:35', @oracion),
('Si pedimos conforme a su voluntad, él nos oye.', '1 Juan 5:14', @oracion),
('Velad y orad, para que no entréis en tentación.', 'Mateo 26:41', @oracion),

-- ── Gratitud ─────────────────────────────────────────────────────────
('Dad gracias en todo, porque esta es la voluntad de Dios.', '1 Tesalonicenses 5:18', @gratitud),
('Bendice, alma mía, a Jehová, y no olvides ninguno de sus beneficios.', 'Salmos 103:2', @gratitud),
('Entrad por sus puertas con acción de gracias.', 'Salmos 100:4', @gratitud),
('Toda buena dádiva desciende de lo alto.', 'Santiago 1:17', @gratitud),
('Alabad a Jehová porque él es bueno: su misericordia es para siempre.', 'Salmos 136:1', @gratitud),
('Diez fueron sanados y solo uno volvió a dar gracias.', 'Lucas 17:17', @gratitud),
('Gracias a Dios por su don inefable.', '2 Corintios 9:15', @gratitud),
('Cantaré a Jehová porque me ha hecho bien.', 'Salmos 13:6', @gratitud),
('Que la paz de Dios gobierne en vuestros corazones, y sed agradecidos.', 'Colosenses 3:15', @gratitud),
('Grandes cosas ha hecho Jehová con nosotros, y estamos alegres.', 'Salmos 126:3', @gratitud),

-- ── Adoración ────────────────────────────────────────────────────────
('Todo lo que respira alabe a Jehová.', 'Salmos 150:6', @adoracion),
('Los verdaderos adoradores adorarán en espíritu y en verdad.', 'Juan 4:23', @adoracion),
('Santo, santo, santo es Jehová de los ejércitos.', 'Isaías 6:3', @adoracion),
('Digno eres, Señor, de recibir la gloria y la honra.', 'Apocalipsis 4:11', @adoracion),
('Engrandeced a Jehová conmigo: exaltemos a una su nombre.', 'Salmos 34:3', @adoracion),
('Cantad a Jehová cántico nuevo.', 'Salmos 96:1', @adoracion),
('Venid, adoremos y postrémonos delante de Jehová nuestro Hacedor.', 'Salmos 95:6', @adoracion),
('En su templo todo proclama su gloria.', 'Salmos 29:9', @adoracion),
('Bendeciré a Jehová en todo tiempo: su alabanza estará siempre en mi boca.', 'Salmos 34:1', @adoracion),
('Al Rey de los siglos, honor y gloria por los siglos de los siglos.', '1 Timoteo 1:17', @adoracion),

-- ── Familia ──────────────────────────────────────────────────────────
('Yo y mi casa serviremos a Jehová.', 'Josué 24:15', @familia),
('Instruye al niño en su camino, y aun cuando fuere viejo no se apartará de él.', 'Proverbios 22:6', @familia),
('Herencia de Jehová son los hijos.', 'Salmos 127:3', @familia),
('Maridos, amad a vuestras mujeres como Cristo amó a la iglesia.', 'Efesios 5:25', @familia),
('Honra a tu padre y a tu madre.', 'Éxodo 20:12', @familia),
('Si Jehová no edificare la casa, en vano trabajan los que la edifican.', 'Salmos 127:1', @familia),
('Padres, no provoquéis a ira a vuestros hijos.', 'Efesios 6:4', @familia),
('Mejores son dos que uno, porque tienen mejor paga de su trabajo.', 'Eclesiastés 4:9', @familia),
('El amor todo lo sufre, todo lo cree, todo lo espera, todo lo soporta.', '1 Corintios 13:7', @familia),
('Cree en el Señor Jesucristo, y serás salvo tú y tu casa.', 'Hechos 16:31', @familia),

-- ── Sabiduría ────────────────────────────────────────────────────────
('El temor de Jehová es el principio de la sabiduría.', 'Proverbios 9:10', @sabiduria),
('Si alguno tiene falta de sabiduría, pídala a Dios.', 'Santiago 1:5', @sabiduria),
('Fíate de Jehová de todo tu corazón y no te apoyes en tu propia prudencia.', 'Proverbios 3:5', @sabiduria),
('Lámpara es a mis pies tu palabra, y lumbrera a mi camino.', 'Salmos 119:105', @sabiduria),
('Enséñanos de tal modo a contar nuestros días, que traigamos al corazón sabiduría.', 'Salmos 90:12', @sabiduria),
('El que anda con sabios, sabio será.', 'Proverbios 13:20', @sabiduria),
('Mejor es adquirir sabiduría que oro preciado.', 'Proverbios 16:16', @sabiduria),
('La sabiduría de lo alto es primeramente pura, después pacífica.', 'Santiago 3:17', @sabiduria),
('Sea vuestra palabra siempre con gracia, sazonada con sal.', 'Colosenses 4:6', @sabiduria),
('El que guarda su boca guarda su alma.', 'Proverbios 13:3', @sabiduria),

-- ── Servicio ─────────────────────────────────────────────────────────
('El que quiera hacerse grande entre vosotros será vuestro servidor.', 'Mateo 20:26', @servicio),
('Cada uno según el don que ha recibido, minístrelo a los otros.', '1 Pedro 4:10', @servicio),
('En cuanto lo hicisteis a uno de estos pequeñitos, a mí lo hicisteis.', 'Mateo 25:40', @servicio),
('El Hijo del Hombre no vino para ser servido, sino para servir.', 'Marcos 10:45', @servicio),
('Servíos por amor los unos a los otros.', 'Gálatas 5:13', @servicio),
('No nos cansemos de hacer bien, porque a su tiempo segaremos.', 'Gálatas 6:9', @servicio),
('Todo lo que hagáis, hacedlo de corazón, como para el Señor.', 'Colosenses 3:23', @servicio),
('La religión pura es visitar a los huérfanos y a las viudas en su tribulación.', 'Santiago 1:27', @servicio),
('Más bienaventurado es dar que recibir.', 'Hechos 20:35', @servicio),
('Si yo os he lavado los pies, vosotros también debéis lavaros los pies unos a otros.', 'Juan 13:14', @servicio);
