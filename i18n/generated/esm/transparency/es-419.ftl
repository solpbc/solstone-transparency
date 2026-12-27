m74727573742e61626f75742e626f6479 = sol pbc release transparency — { "https://transparency.solstone.app/releases/" }{ "\u000a" }{ "\u000a" }what this surface attests:{ "\u000a" }- what sol pbc released: for each product release, a signed ledger entry{ "\u000a" }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ "\u000a" }  the companion release manifests and install/smoke proof receipts.{ "\u000a" }- that it is immutable: release entries and keys live under create-only,{ "\u000a" }  indefinitely retained object paths; nothing under releases/{ "<product>" }/v/{ "\u000a" }  or releases/keys/ is ever overwritten or deleted.{ "\u000a" }- that history is publicly reconstructible: entries are hash-chained,{ "\u000a" }  signed with the key below, and independently witnessed; anyone can{ "\u000a" }  re-derive and verify the full chain from this surface alone.{ "\u000a" }{ "\u000a" }what this surface does NOT claim:{ "\u000a" }- it does not claim the released binaries provably match their source (no{ "\u000a" }  reproducible-build claim). the guarantee is that any later rewrite of{ "\u000a" }  history is detectable, not that the original attestation is infallible.{ "\u000a" }{ "\u000a" }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ "\u000a" }publishes a successor key cross-signed by its predecessor in the same{ "\u000a" }directory.{ "\u000a" }{ "\u000a" }delivery surfaces (where the attested bytes are actually served):{ "\u000a" }- solstone-journal: { "https://pypi.org/project/solstone-journal/" } (with the{ "\u000a" }  solstone, solstone-core, solstone-journal-cuda, and{ "\u000a" }  solstone-journal-models packages on the same index){ "\u000a" }- solstone-windows: { "https://solstone.app/download/windows" }{ "\u000a" }- solstone-linux: { "https://github.com/solpbc/solstone-linux/releases" }{ "\u000a" }{ "\u000a" }note: "schema" URLs inside ledger entries are version identifiers, not{ "\u000a" }dereferenceable documents.

m74727573742e617869732e6173736572746564756e74696c7768656e = declarado vigente hasta { $when }

m74727573742e617869732e64657461696c = detalle

m74727573742e617869732e6672657368756e74696c7768656e = vigente hasta { $when }

m74727573742e617869732e686f7774686973776173636865636b6564 = cómo se revisó esto

m74727573742e617869732e6974656d = ítem

m74727573742e617869732e6b6579 = clave

m74727573742e617869732e6e6f746573686132353664696765737462797465736c656e677468 = { $i18nCategory ->
    [one] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } byte
    [many] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } de bytes
   *[other] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } bytes
}

m74727573742e617869732e726177 = en bruto

m74727573742e617869732e7369676e6564 = firmado

m74727573742e617869732e7369676e65647768656e = firmado el { $when }

m74727573742e617869732e7374616d70 = vencido el { $when }

m74727573742e617869732e7665726966696564 = verificado

m74727573742e617869732e76657269666965647768656e = verificado el { $when }

m74727573742e6368726f6d652e6261636b746f = volver a { $product }

m74727573742e636c61696d732e646f65736e6f7470726f7665 = { $claim }

m74727573742e636c61696d732e646f657370726f7665 = { $claim }

m74727573742e636f70792e616d616e696665737462696e64696e67746865763172656c656173657265636f726473696e746f74686576 = no se pudo verificar un manifiesto que vincula los registros de publicación v1 con la raíz v2 al generar esta página ({ $reason }). la revisión se detuvo ahí. esto no es un veredicto sobre ningún registro v1. la revisión de cada registro está en su propia página.

m74727573742e636f70792e617265636f72646f6670726f6475637476657273696f6e77617365787065637465646261736973616e6469 = se esperaba un registro de { $product } { $version } ({ $basis }) y no está en este índice. eso es un hueco del índice, no evidencia sobre la publicación.

m74727573742e636f70792e617369676e656476616c696469747977696e646f776f6e746869737265676973746572686164706173736564 = el plazo de validez firmado de este índice ya había vencido para el { $date }. no se volvieron a revisar los registros después de esa fecha. eso solo indica la antigüedad de la afirmación de sol pbc, no dice nada de la firma de los registros.

m74727573742e636f70792e6561636870726f6475637462656c6f7773686f7773776865746865726974686173617369676e6564726563 = cada producto de abajo muestra si tiene un registro firmado en este índice, v1 o v2, y cada registro lista los archivos exactos que cubre. las apps que se distribuyen por tiendas de apps (ios, android) no tienen url de artefacto de sol pbc ni registro aquí; eso es un hecho sobre cómo se entregan esas compilaciones, no una afirmación sobre ellas. un producto que no está en la lista, o una versión sin registro, no es evidencia de que no se haya publicado nada. significa que este índice no tiene un registro para eso.

m74727573742e636f70792e65766572797265636f72646f6e746869737369746569737369676e6564616e64796f7563616e63686563 = cada registro de este sitio está firmado, y puedes revisar esa firma por tu cuenta con la clave pública que publicamos junto a él. una firma válida te dice que el registro no se ha alterado desde que lo firmamos; no te dice nada sobre si el software en sí es seguro o se comporta como se describe.

m74727573742e636f70792e6e65776573747265636f7264656472656c6561736576657273696f6e7369676e656464617465 = publicación registrada más reciente { $version } (firmada el { $date })

m74727573742e636f70792e6e6f6e657075626c6973686564796574 = todavía sin publicar

m74727573742e636f70792e7075626c69636174696f6e746f746869737265676973746572697370617573656472696768746e6f776279 = la publicación en este índice está en pausa ahora, por una decisión deliberada, no por un incidente ni una interrupción. sol pbc guarda los registros firmados nuevos hasta que lancemos una versión coordinada en todas las superficies de solstone, y en ese momento volveremos a evaluar la publicación. cada registro que ya está publicado aquí sigue publicado, sin cambios, y se puede verificar exactamente como está.

m74727573742e636f70792e7075626c697368696e677265636f726473 = publicando registros

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746831 = sol pbc ha creado su raíz de firma v2 y ha ligado en ella los registros de publicación v1. todavía no se ha publicado ningún registro de publicación bajo ella. cada registro v1 sigue publicado, sin cambios, y se puede verificar exactamente como está, con la clave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746832 = sol pbc ha creado su raíz de firma v2 y ha ligado en ella los registros de publicación v1 de { $products }; el resto de los registros de publicación v1 todavía no está ligado. todavía no se ha publicado ningún registro de publicación bajo ella. cada registro v1 sigue publicado, sin cambios, y se puede verificar exactamente como está, con la clave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f7465766572797631726563 = sol pbc ha creado su raíz de firma v2. cada registro v1 sigue publicado, sin cambios, y se puede verificar exactamente como está, con la clave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f746e6f72656c6561736572 = sol pbc ha creado su raíz de firma v2. todavía no se ha publicado ningún registro de publicación bajo ella. cada registro v1 sigue publicado, sin cambios, y se puede verificar exactamente como está, con la clave v1.

m74727573742e636f70792e736f6c7062636861737075626c69736865647369676e65647265636f726473666f72736f6d656f66697473 = sol pbc ha publicado registros firmados de una parte de su software, no necesariamente de todo.

m74727573742e636f70792e736f6c7062637075626c697368657372656c656173657265636f726473756e64657269747376327369676e69 = sol pbc publica registros de versiones con su raíz de firma v2. el primero es { $product } { $version }. la página de software indica qué productos tienen registros aquí.

m74727573742e636f70792e736f6c73746f6e65666f726c696e7578616e64736f6c73746f6e65666f7277696e646f777361726573657061 = solstone para linux y solstone para windows están aparte del diario; lo que este índice muestra de ellos trata solo de esas apps.

m74727573742e636f70792e736f6c73746f6e6569736174726164656d61726b6f66736f6c706263 = solstone es una marca comercial de sol pbc.

m74727573742e636f70792e746861746f7572726567697374657263757272656e746c796861736e6f7369676e65647265636f7264666f72 = que nuestro índice no tiene en este momento un registro firmado de una publicación para windows.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468657365657861637461727469 = que sol pbc firmó un registro que nombra estos artefactos exactos, sus hashes y su fecha de publicación, y que cada entrada está ligada correctamente a la anterior en la cadena.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468697372656c65617365736578 = que sol pbc firmó un registro que nombra los artefactos exactos de esta publicación, sus hashes y su fecha de publicación.

m74727573742e636f70792e74686174736f6c706263737369676e696e676b65796174746573746564746865736565786163746172746966 = que la clave de firma de sol pbc atestiguó estos artefactos exactos, nombrados, con su tamaño y su hash en el registro, en el momento indicado, y que esta entrada está ligada correctamente a la anterior en la cadena.

m74727573742e636f70792e74686174736f6c73746f6e656861736e657665726265656e72656c6561736564666f7277696e646f7773 = que solstone nunca se ha publicado para windows.

m74727573742e636f70792e746861747468657365617265616c6c7468656a6f75726e616c76657273696f6e737765766572656c65617365 = que estas son todas las versiones del diario que hemos publicado, o que la versión registrada es la que estás ejecutando ahora.

m74727573742e636f70792e74686174746865736f75726365636f64657765706f696e74746f70726f6475636564746865736565786163 = que el código fuente al que apuntamos produjo estos bytes exactos (esa es una afirmación de compilación reproducible que no hacemos), o que esta es la versión instalada ahora o disponible para descargar.

m74727573742e636f70792e746861747468697369737468656f6e6c796c696e757872656c65617365776576656d6164656f72746861 = que esta es la única publicación para linux que hemos hecho, o que es lo que estás ejecutando ahora.

m74727573742e636f70792e746865636f6d6d616e6465786974656432626563617573656974636f756c646e7472656164697473696e70 = el comando salió con 2 porque no pudo leer sus entradas, casi siempre el archivo de la raíz anclada; la revisión no se hizo, lo que es distinto de una revisión fallida y no es evidencia sobre el registro.

m74727573742e636f70792e746865636f6d6d616e64657869746564326265636175736574686570696e6e6564726f6f74636f756c646e74 = el comando salió con 2 porque no se pudo leer la raíz anclada; la revisión no se hizo, lo que es distinto de una revisión fallida y no es evidencia sobre el índice.

m74727573742e636f70792e746865636f6d6d616e647072696e7465646163636570746564616e6465786974656430746865726567697374 = el comando imprimió { "ACCEPTED" } y salió con 0: el índice que obtuviste coincide con lo que firmaron las claves que autoriza tu raíz anclada, los bytes de cada registro coinciden con su descripción firmada y ningún plazo de validez firmado había vencido cuando lo ejecutaste.

m74727573742e636f70792e746865636f6d6d616e647072696e746564616363657074656472656c656173657265636f7264616e6465786974 = el comando imprimió { "accepted release record" } y salió con 0: el registro se verificó a través de tu raíz anclada, su firma pasó la revisión frente a una clave autorizada y cada archivo que nombra se obtuvo y coincidió con su longitud registrada y su { "sha256" }.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746531 = el comando imprimió { "REJECTED" } con un motivo y salió con 1; lee el motivo. "{ "expired" }" significa que venció uno de los plazos de validez firmados de sol pbc (un hecho sobre la afirmación de sol pbc, no sobre la firma de ningún registro). "{ "unavailable" }" o "{ "retrieval-failed" }" significa que no se pudo obtener un objeto y la revisión no se completó. "{ "trust-store-corrupt" }" apunta a un archivo en tu computadora, no al índice; "{ "malformed" }" significa que no se pudo leer o analizar un archivo; la línea de detalle nombra el campo, no siempre el archivo, así que en una primera ejecución revisa primero el archivo raíz que guardaste. cualquier otro motivo significa que lo que sirvió { "transparency.solstone.app" } no pasó la revisión.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746532 = el comando imprimió { "rejected:" } con un motivo y salió con 1; lee el motivo. { "invalid-coordinate" } significa que el id de producto o la versión que escribiste no es un nombre válido; { "record-missing" } significa que no existe ningún registro con ese id de producto y esa versión, lo que es un hueco en el índice, no evidencia sobre una publicación. un motivo sobre el almacén de confianza apunta a un archivo en tu computadora. un motivo sobre una obtención significa que no se pudo recuperar un archivo y la revisión no se completó. { "expired" } significa lo mismo que en el método 2. cualquier otro motivo, con el comando tal como aparece aquí, significa que el índice, el registro o un archivo que nombra no pasó la revisión tal como se te sirvió.

m74727573742e636f70792e746865646973747269627574656466696c65737468656d73656c7665736172656e74686f737465646f6e746869 = los archivos distribuidos en sí no están alojados en esta superficie de evidencia. sus nombres y hashes se declaran en el registro firmado de arriba. verifícalos calculando el hash del archivo que tienes y comparándolo con el hash que aparece aquí, no siguiendo un enlace.

m74727573742e636f70792e74686570726f647563747362656c6f776172657468656f6e6573776576657075626c697368656461746c65 = los productos de abajo son aquellos de los que hemos publicado al menos un registro firmado. un producto que no está en la lista, o un hueco entre dos versiones registradas de un producto que sí está, no es evidencia de que no se haya publicado nada. significa que nuestro índice no tiene un registro para eso, lo cual es un hecho sobre nuestro índice, no sobre lo que distribuimos.

m74727573742e636f70792e7468657265617265746872656577617973746f636865636b7768617469736865726576317265636f7264 = hay tres maneras de revisar lo que hay aquí. los registros v1 se revisan con minisign y la clave v1; el índice v2 se revisa entero con verify-v2 contra la raíz v2 anclada; un registro v2 se revisa con verify-release, que también abre la firma propia del registro y obtiene los archivos que nombra. la página de cada registro dice a qué cadena pertenece.

m74727573742e636f70792e7468657265636f7264666f7276657273696f6e6469646e6f74766572696679726561736f6e736f6e6f7468 = el registro de { $version } no pasó la verificación ({ $reason }). por eso aquí no mostramos ninguna de sus afirmaciones.

m74727573742e636f70792e7468657265636f7264737461746573776861746974646f6573616e64646f65736e6f7470726f7665626f = el registro dice qué demuestra y qué no demuestra; las dos listas de abajo se muestran a partir del registro firmado, palabra por palabra.

m74727573742e636f70792e74686572656769737465726d6f76657366726f6d746865763174697070726576746f7468656669727374 = el índice pasa del último registro v1, { $prev }, al primero v2, { $next }. las versiones intermedias no tienen registro aquí. eso solo describe el índice y no dice qué se publicó.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f727468617476657273696f6e7468617469736e74657669 = no hay un registro aquí para esa versión. eso no es evidencia de que no se haya publicado, solo de que nuestro índice no tiene una entrada firmada para ella.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f7276657273696f6e746865636861696e72756e7366726f = no hay un registro aquí para { $version }; la cadena va de { $prev } a { $next } sin esa versión, y un hueco en este índice no es evidencia de que { $version } nunca se haya publicado.

m74727573742e636f70792e7468657265736e6f7468696e6761747468697361646472657373686561646261636b746f74686574727573 = no hay nada en esta dirección. vuelve al inicio del portal de confianza, o revisa el índice de software para un producto específico.

m74727573742e636f70792e74686573656c696e65736172657075626c697368656461746d6f72657468616e6f6e656c6f636174696f6e = estas líneas están publicadas en más de un lugar que sol pbc controla, listadas abajo; son una revisión cruzada de una raíz que ya anclaste, no una raíz de confianza en sí. en el registro de testigos, cada versión de la raíz agrega una línea sha256, y la línea de id de clave cubre cada línea sha256 debajo de ella, y solo vuelve a aparecer cuando cambia el conjunto de claves.

m74727573742e636f70792e7468657369676e6174757265636865636b736f75747468697365786163747265636f72646d61746368657377 = la firma pasa la revisión. este registro exacto coincide con lo que firmamos y no se ha alterado.

m74727573742e636f70792e7468657369676e6174757265646f65736e74636865636b6f7574646f6e74747275737474686973636f7079 = la firma no pasa la revisión. no confíes en esta copia, y avísanos cómo la obtuviste.

m74727573742e636f70792e7468657631636861696e6f6670726f64756374636c6f736564617476657273696f6e6974697368697374 = la cadena v1 de { $product } se cerró en { $version }. es historia, sigue firmada y se puede verificar con la clave v1; nada en ella se volvió a firmar ni se movió.

m74727573742e636f70792e7468657631636861696e7265636f726465646e6f72656c656173656f66736f6c73746f6e65666f7277696e = la cadena v1 no registró ninguna publicación de solstone para windows y está cerrada, así que nunca registrará una. cualquier registro de solstone para windows aparecerá bajo la raíz v2 y esta página lo mostrará.

m74727573742e636f70792e746865763172656c656173657265636f726473636f756e746f626a65637473617265626f756e64696e746f = { $i18nCategory ->
    [one] los registros de publicación v1 ({ NUMBER($count, useGrouping: 0) } objeto) están ligados a la raíz v2 por manifiestos firmados, y cada uno pasó la revisión cuando se construyó esta página.
    [many] los registros de publicación v1 ({ NUMBER($count, useGrouping: 0) } de objetos) están ligados a la raíz v2 por manifiestos firmados, y cada uno pasó la revisión cuando se construyó esta página.
   *[other] los registros de publicación v1 ({ NUMBER($count, useGrouping: 0) } objetos) están ligados a la raíz v2 por manifiestos firmados, y cada uno pasó la revisión cuando se construyó esta página.
}

m74727573742e636f70792e746865763172656c656173657265636f7264736f6670726f6475637473636f756e746f626a65637473617265 = { $i18nCategory ->
    [one] los registros de publicación v1 de { $products } ({ NUMBER($count, useGrouping: 0) } objeto) están ligados a la raíz v2 por manifiestos firmados que pasaron la revisión cuando se construyó esta página; el resto de los registros de publicación v1 todavía no está ligado.
    [many] los registros de publicación v1 de { $products } ({ NUMBER($count, useGrouping: 0) } de objetos) están ligados a la raíz v2 por manifiestos firmados que pasaron la revisión cuando se construyó esta página; el resto de los registros de publicación v1 todavía no está ligado.
   *[other] los registros de publicación v1 de { $products } ({ NUMBER($count, useGrouping: 0) } objetos) están ligados a la raíz v2 por manifiestos firmados que pasaron la revisión cuando se construyó esta página; el resto de los registros de publicación v1 todavía no está ligado.
}

m74727573742e636f70792e746865763272656769737465726469646e6f747665726966797768656e74686973706167657761736275 = el índice v2 no pasó la verificación cuando se construyó esta página ({ $reason }), así que aquí no se muestra nada de él. eso es una declaración sobre esta revisión, no sobre ningún registro.

m74727573742e636f70792e7468697366696c656465736372696265737468657631636861696e696e7468657631636861696e736f77 = este archivo describe la cadena v1, con las palabras de la propia cadena v1, y se muestra exactamente como se publicó.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. el puntero de vigencia del producto, firmado por separado, fue válido hasta el { $valid_until }; esa ventana ya venció, y la cadena v1 a la que pertenece este registro está cerrada, así que ningún puntero v1 más reciente lo renueva. el registro y su firma siguen exactamente como se publicaron y se pueden verificar hoy.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. el puntero de vigencia del producto, firmado por separado, fue válido hasta el { $valid_until }; esa ventana ya venció, lo que refleja nuestra pausa de publicación, no un problema del registro en sí. el registro y su firma siguen exactamente como se publicaron y se pueden verificar hoy.

m74727573742e636f70792e746869736973746865763272656c656173657265636f72646f6670726f6475637476657273696f6e736967 = este es el registro v2 de la versión { $product } { $version }, firmado el { $issued_at }. indica los bytes finales exactos que sol pbc registró para esa versión: la url, la longitud y { "sha256" } de cada archivo. la vigencia declarada del índice llega hasta { $asserted_until }.

m74727573742e636f70792e746869736b6579766572696669657365766572797369676e65647265636f72647075626c6973686564696e74 = esta clave verifica cada registro firmado publicado en este índice.

m74727573742e636f70792e746869736b657976657269666965737468657631636861696e6f6e6c7969747369676e736e6f7468696e67 = esta clave verifica solo la cadena v1; no firma nada nuevo.

m74727573742e636f70792e7468697370616765697361626f757470726f64756374746865736f6c73746f6e656170707468656a6f7572 = esta página es sobre { $product }, la app de solstone. el diario es un producto aparte, con sus propios registros.

m74727573742e636f70792e746869737265676973746572616c736f686f6c64737265636f726473666f7270726f64756374737468697370 = este índice también guarda registros de { $products }; este portal todavía no tiene una página para ellos, así que enlaza los registros en bruto.

m74727573742e636f70792e7468697372656769737465726861736e6f7369676e65647265636f726473666f726177696e646f77737265 = este índice no tiene registros firmados de una publicación para windows. eso es un hecho sobre lo que hemos publicado en este índice, no una afirmación sobre si solstone se ejecuta en windows. cero registros aquí significa que todavía no hemos registrado uno, no que no exista uno para registrar.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747631 = este índice guarda un registro de publicación v2 de { $product } { $version }, firmado el { $issued_at }.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747632 = este índice guarda un registro de publicación v2 de { $product } { $version }, firmado el { $issued_at }. la historia v1 de { $product } sigue abajo, sin cambios, y todavía se puede verificar con la clave v1.

m74727573742e636f70792e746869737265676973746572686f6c6473636f756e747369676e65647265636f7264666f72736f6c73746f6e65 = { $i18nCategory ->
    [one] este índice contiene { NUMBER($count, useGrouping: 0) } registro firmado de la publicación de solstone para linux, versión { $version }, publicada el { $date }.
    [many] este índice contiene { NUMBER($count, useGrouping: 0) } de registros firmados de las publicaciones de solstone para linux, más recientemente la versión { $version }, publicada el { $date }.
   *[other] este índice contiene { NUMBER($count, useGrouping: 0) } registros firmados de las publicaciones de solstone para linux, más recientemente la versión { $version }, publicada el { $date }.
}

m74727573742e636f70792e746869737265676973746572686f6c64736e6f7369676e65647265636f726473666f72736f6c73746f6e6573 = este índice no guarda registros firmados de la publicación de solstone para windows.

m74727573742e636f70792e7472757374736f6c73746f6e6561707069737768657265736f6c7062636578706c61696e73696e706c6169 = trust.solstone.app es donde sol pbc explica con palabras sencillas lo que hemos publicado sobre nuestro software. los registros firmados están en transparency.solstone.app. aquí te explicamos qué dicen y te damos acceso directo a los originales. si algo de este sitio no coincide con un registro de transparency.solstone.app, guíate por ese registro.

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e6e6f76327265636f7264696e7468697372656769 = cadena v1 cerrada en { $version } · no hay registro v2 en este índice

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e763272656769737465726e6f74636865636b6564 = cadena v1 cerrada en { $version } · índice v2 sin revisar

m74727573742e636f70792e76316f6e6c796e6f6e65777369676e617475726573 = solo v1, sin firmas nuevas

m74727573742e636f70792e76327265636f726473617265636f7665726564627976657269667976327768696368636865636b73746865 = los registros v2 están cubiertos por verify-v2, que revisa el índice entero contra una copia anclada de la raíz de firma v2 de sol pbc. si la revisión resulta bien, eso te dice que el índice que obtuviste coincide con lo que firmaron las claves que autoriza tu raíz anclada, que los bytes de cada registro coinciden con su descripción firmada y que ninguna de las ventanas de validez firmadas de sol pbc había vencido cuando lo ejecutaste. no abre la firma propia de un registro; eso es el método 3, abajo. no te dice que la raíz que anclaste sea la correcta; eso lo comparas por tu cuenta con las líneas del registro de testigos, listadas en la página de claves. y habla solo del índice, no del software que nombran los registros.

m74727573742e636f70792e76657269667972656c65617365636865636b736f6e6576327265636f7264697477616c6b7366726f6d796f = verify-release revisa un registro v2. recorre desde tu raíz anclada hasta el registro a través del índice, revisa la firma propia del registro contra las claves de firma que el índice autoriza y después obtiene cada archivo que el registro nombra desde su url registrada y compara los bytes que recibe con la longitud registrada y el sha256. si la revisión resulta bien, eso te dice que esos archivos, tal como se te sirvieron en ese momento, son los bytes que sol pbc registró como esa publicación. no te dice que el software sea seguro, ni que una compilación que ya tienes corresponda a estos bytes; compara por tu cuenta el sha256 de tu propia copia con el del registro.

m74727573742e636f70792e7765636f756c646e74636f6d706c657465746865636865636b757375616c6c79616e6574776f726b6f7261 = no se pudo completar la revisión, por lo general por un problema de red o de disponibilidad de nuestro lado; eso es distinto de una revisión fallida y no es evidencia de que el registro sea incorrecto.

m74727573742e646961672e6172746966616374736d616e69666573747370726f6f66736d757374656163686265617272617973 = artifacts/manifests/proofs must each be arrays

m74727573742e646961672e62726f6b656e636861696e6c696e6b656e7472796465636c61726573707265767368613235366465636c617265 = broken chain link: entry declares prev_sha256={ $declared } but the actual previous entry hashes to { $actual }

m74727573742e646961672e63616e6469646174657761736e6f74616c7265616479696e6e6f726d616c697a6564666f726d7265667573696e = candidate was not already in normalized form — refusing to link a URL that differs from what it will actually resolve to

m74727573742e646961672e636f756c646e6f74666574636874686570696e6e65647075626c69636b6579 = could not fetch the pinned public key

m74727573742e646961672e636f756c646e6f7470617273656d696e697369676e6b6579696466726f6d7468657075626c69636b6579 = could not parse minisign key id from the public-key file

m74727573742e646961672e636f756c646e6f7472756e74686576657269666965726572726f72 = could not run the verifier: { $error }

m74727573742e646961672e63726564656e7469616c736e6f74616c6c6f776564696e617261776c696e6b = credentials not allowed in a raw link

m74727573742e646961672e656e747279626f647969736e6f7476616c69646a736f6e = entry body is not valid JSON

m74727573742e646961672e656e7472796861736e6f70726f647563746669656c64 = entry has no product field

m74727573742e646961672e656e7472796861736e6f76657273696f6e6669656c64 = entry has no version field

m74727573742e646961672e667261676d656e746e6f74616c6c6f776564696e617261776c696e6b = fragment not allowed in a raw link

m74727573742e646961672e686f73746d75737462656578706563746564676f74686f7374 = host must be { $expected }, got { $host }

m74727573742e646961672e6d696e697369676e766572696669636174696f6e6661696c65646572726f72 = minisign verification failed: { $error }

m74727573742e646961672e6e6f63616e6f6e6963616c6172746966616374726f757465666f7270726f6475637470726f64756374 = no canonical artifact route for product { $product }

m74727573742e646961672e6e6f6e617363696976616c7565617470617468 = non-ASCII value at { $path }

m74727573742e646961672e6e6f6e64656661756c74706f72746e6f74616c6c6f776564 = non-default port not allowed

m74727573742e646961672e6e6f7461706172736561626c6575726c = not a parseable URL

m74727573742e646961672e6f70657261746f726465636973696f6e32303236303831323138 = decisión del operador, 2026-08-12/18

m74727573742e646961672e6f70657261746f726465636973696f6e323032363038313231387075626c69636174696f6e697364656c6962 = decisión del operador, 2026-08-12/18: la publicación está en pausa de forma deliberada

m74727573742e646961672e70617468636f6e7461696e7361646f75626c6564736570617261746f72 = path contains a doubled separator

m74727573742e646961672e70617468636f6e7461696e73616e656e636f646564736570617261746f726f72646f747365676d656e74616d = path contains an encoded separator or dot-segment ambiguity

m74727573742e646961672e706174686d7573746e616d656f6e6566696c656469726563746c79756e646572707265666978 = path must name one file directly under { $prefix }

m74727573742e646961672e706f696e746572626f647969736e6f7476616c69646a736f6e = pointer body is not valid JSON

m74727573742e646961672e706f696e746572646f65736e6f746d6174636874697064657461696c = the pointer does not name this release: { $detail }

m74727573742e646961672e706f696e74657269736d697373696e676172657175697265646669656c64 = pointer is missing a required field

m74727573742e646961672e707265766d69736d61746368636f6d6d656e74636f6d6d656e74626f6479626f6479 = prev mismatch: comment={ $comment } body={ $body }

m74727573742e646961672e707265767368613235366d757374626565786163746c7936346c6f7765726361736568657863686172616374 = prev_sha256 must be exactly 64 lowercase hex characters

m74727573742e646961672e7072657676657273696f6e6669656c646d697373696e67757365656d707479737472696e67617467656e6573 = prev_version field missing (use empty string at genesis)

m74727573742e646961672e70726f647563746d69736d61746368636f6d6d656e74636f6d6d656e74626f6479626f6479 = product mismatch: comment={ $comment } body={ $body }

m74727573742e646961672e7075626c69736865647574636d757374626565786163746c79797979796d6d64647468686d6d73737a67 = published_utc must be exactly YYYY-MM-DDTHH:MM:SSZ, got { $value }

m74727573742e646961672e7175657279737472696e676e6f74616c6c6f776564696e617261776c696e6b = query string not allowed in a raw link

m74727573742e646961672e736368656d656d75737462656874747073676f74736368656d65 = scheme must be https, got { $scheme }

m74727573742e646961672e736571316d757374626567656e6573697370726576736861323536616c6c7a65726f616e6470726576 = seq=1 must be genesis: prev_sha256 all-zero and prev_version empty

m74727573742e646961672e7365716d69736d61746368636f6d6d656e74636f6d6d656e74626f6479626f6479 = seq mismatch: comment={ $comment } body={ $body }

m74727573742e646961672e7365716d757374626561706f736974697665696e7465676572676f7476616c7565 = seq must be a positive integer, got { $value }

m74727573742e646961672e7368613235366d69736d61746368636f6d6d656e74636f6d6d656e74626f6479626f6479 = sha256 mismatch: comment={ $comment } body={ $body }

m74727573742e646961672e7369676e617475726576657269666965646275746e6f74727573746564636f6d6d656e7477617372657475726e = signature verified but no trusted comment was returned

m74727573742e646961672e7369676e6564617476616c6964756e74696c6d757374626565786163746c79797979796d6d6464746868 = signed_at/valid_until must be exactly YYYY-MM-DDTHH:MM:SSZ

m74727573742e646961672e7468657369676e656466726573686e657373706f696e746572636f756c646e6f74626566657463686564 = the signed freshness pointer could not be fetched

m74727573742e646961672e7468657369676e656466726573686e657373706f696e7465726469646e6f7476657269667964657461696c = the signed freshness pointer did not verify: { $detail }

m74727573742e646961672e74727573746564636f6d6d656e7462696e64696e676661696c656464657461696c = trusted-comment binding failed: { $detail }

m74727573742e646961672e74727573746564636f6d6d656e7469736e6f74617631656e747279636f6d6d656e74636f6d6d656e74 = trusted comment is not a v1 entry comment: { $comment }

m74727573742e646961672e76657273696f6e6d69736d61746368636f6d6d656e74636f6d6d656e74626f6479626f6479 = version mismatch: comment={ $comment } body={ $body }

m74727573742e65766964656e63652e6c696e6b636f756e74 = { $i18nCategory ->
    [one] { NUMBER($count, useGrouping: 0) } enlace exacto abajo
    [many] { NUMBER($count, useGrouping: 0) } de enlaces exactos abajo
   *[other] { NUMBER($count, useGrouping: 0) } enlaces exactos abajo
}

m74727573742e686f6d652e7265676973746572726f77_v656d707479 = publicación en pausa · no hay registros en este índice

m74727573742e686f6d652e7265676973746572726f77_v6861737265636f7264 = publicación en pausa · última publicación registrada { $version } (publicada el { $date })

m74727573742e686f6d652e7665726966796c656164_v7631 = cómo verificar un registro por tu cuenta

m74727573742e686f6d652e7665726966796c656164_v7632 = cómo verificar lo que hay aquí por tu cuenta

m74727573742e6b6579732e6c696e6b6c6162656c_v7631 = la clave pública

m74727573742e6b6579732e6c696e6b6c6162656c_v7632 = las claves de firma

m74727573742e6b6579732e6e616d65646173657870656374656461746275696c6474696d65 = con el nombre esperado al compilar

m74727573742e6b6579732e726f6f74696e74726f = { $i18nCategory ->
    [one] esta es la raíz de firma v2 de sol pbc, versión { $root_version }: un id de clave, el único que firma. se renueva cada año, y cada línea anterior del registro de testigos sigue publicada cuando se renueva.
    [many] esta es la raíz de firma v2 de sol pbc, versión { $root_version }: { NUMBER($key_count, useGrouping: 0) } ids de clave, de los cuales { NUMBER($threshold, useGrouping: 0) } deben firmar. se renueva cada año, y cada línea anterior del registro de testigos sigue publicada cuando se renueva.
   *[other] esta es la raíz de firma v2 de sol pbc, versión { $root_version }: { NUMBER($key_count, useGrouping: 0) } ids de clave, de los cuales { NUMBER($threshold, useGrouping: 0) } deben firmar. se renueva cada año, y cada línea anterior del registro de testigos sigue publicada cuando se renueva.
}

m74727573742e6b6579732e74686570696e6e6564726f6f74696e7468657075626c696376657269666965727265706f7369746f7279 = la raíz anclada en el repositorio público del verificador

m74727573742e6b6579732e7468657769746e6573736c6f676f6e736f6c7062636f7267 = el registro de testigos en solpbc.org

m74727573742e706167652e61626f7574746869737265676973746572 = sobre este índice

m74727573742e706167652e61626f75747468697372656769737465727472757374736f6c73746f6e65617070 = sobre este índice — trust.solstone.app

m74727573742e706167652e61636365707465646578697430 = { "ACCEPTED" }, salida 0

m74727573742e706167652e616363657074656472656c656173657265636f72646578697430 = { "accepted release record" }, salida 0

m74727573742e706167652e616374697665 = activa

m74727573742e706167652e616c676f726974686d = algoritmo

m74727573742e706167652e617574686f72697a6174696f6e706f6c696379 = política de autorización

m74727573742e706167652e6261636b746f746865736f6674776172657265676973746572 = volver al índice de software

m74727573742e706167652e62726561646372756d62 = ruta de navegación

m74727573742e706167652e6275696c64616e64766572696669636174696f6e7265706f72746964 = informe de compilación y verificación, { $id }

m74727573742e706167652e636861696e6c656467657264657269766564 = registro derivado de la cadena

m74727573742e706167652e636861696e706f736974696f6e = posición en la cadena

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e6365 = equipo de procesamiento confidencial

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726431363330626634707562 = registro del equipo de procesamiento confidencial, 1630bf4: publicado

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438626438313733707562 = registro del equipo de procesamiento confidencial, 8bd8173: publicado

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438653432393164707562 = registro del equipo de procesamiento confidencial, 8e4291d: publicado

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726439393638633231707562 = registro del equipo de procesamiento confidencial, 9968c21: publicado

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e6777686974657061706572 = confidential processing in solstone: how your journal checks the service before it sends (informe de seguridad, PDF)

m74727573742e706167652e636f756c646e6f7472756e6578697432 = no se pudo ejecutar, salida 2

m74727573742e706167652e6375726c6f7266657463686661696c73 = curl o fetch falla

m74727573742e706167652e6465677261646564 = degradado

m74727573742e706167652e65643235353139 = ed25519

m74727573742e706167652e656e747279736861323536 = sha256 de la entrada

m74727573742e706167652e656e7472797369676e6174757265 = firma de la entrada

m74727573742e706167652e65787065637465647265636f72646d697373696e67 = falta el registro esperado

m74727573742e706167652e66696e6765727072696e74 = huella

m74727573742e706167652e666f6f746572 = pie

m74727573742e706167652e66726573686e657373617373657274696f6e = afirmación de vigencia

m74727573742e706167652e66756c6c7075626c69636b657974657874 = texto completo de la clave pública

m74727573742e706167652e676f646565706572 = ahondar

m74727573742e706167652e686f6d65 = inicio

m74727573742e706167652e696d6d757461626c65656e747279 = entrada inmutable

m74727573742e706167652e6973737565646174 = emitido el

m74727573742e706167652e697373756574696d65 = hora de emisión

m74727573742e706167652e6b657973 = claves

m74727573742e706167652e6b6579737472757374736f6c73746f6e65617070 = claves — trust.solstone.app

m74727573742e706167652e6c6162656c636f756e74 = { $label } (×{ NUMBER($count, useGrouping: 0) })

m74727573742e706167652e6c61746573747265636f72646564 = último registrado

m74727573742e706167652e6c61746573747265636f7264656472656c65617365 = última publicación registrada

m74727573742e706167652e6c696e7578 = linux

m74727573742e706167652e6d6163 = mac

m74727573742e706167652e6d61696e6e617669676174696f6e = navegación principal

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865656e747279 = firma minisign sobre la entrada

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865706f696e746572 = firma minisign sobre el puntero

m74727573742e706167652e6d697373696e677375626a656374 = falta el sujeto

m74727573742e706167652e6d757461626c656c6174657374706f696e746572 = puntero mutable al más reciente

m74727573742e706167652e6e616d6573616e64 = { $items }

m74727573742e706167652e6e616d65736974656d = { $head }, { $tail }

m74727573742e706167652e6e616d657370616972 = { $first } y { $last }

m74727573742e706167652e6e617469766570726f6f667265636569707473 = pruebas nativas

m74727573742e706167652e6e6f65766964656e63656f626a65637461746e616d65 = no hay objeto de evidencia en { $name }

m74727573742e706167652e6e6f7075626c69736864617465 = sin fecha de publicación

m74727573742e706167652e6e6f7265636f7264 = sin registro

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e = sin registro en esta versión

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e7472757374736f6c73746f6e65617070 = sin registro en esta versión — trust.solstone.app

m74727573742e706167652e6e6f7265636f726473696e746869737265676973746572 = sin registros en este índice

m74727573742e706167652e6e6f7265636f7264776173636f6e7374727563746564666f727468697370726f64756374 = no se construyó ningún registro para este producto

m74727573742e706167652e6e6f74617261776c696e6b = no es un enlace en bruto

m74727573742e706167652e6e6f74636865636b656462656361757365746865746970656e747279697473656c66636f756c646e6f7462 = no se revisó porque no se pudo construir la última entrada en sí

m74727573742e706167652e6e6f74666f756e647472757374736f6c73746f6e65617070 = no se encontró — trust.solstone.app

m74727573742e706167652e6f7574636f6d65 = resultado

m74727573742e706167652e70696e6e6564726f6f74 = raíz anclada

m74727573742e706167652e706f696e7465727369676e6174757265 = firma del puntero

m74727573742e706167652e706f6c696379736861323536 = sha256 de la política

m74727573742e706167652e70726f64756374 = producto

m74727573742e706167652e70726f6475637473 = productos

m74727573742e706167652e70726f647563747472757374736f6c73746f6e65617070 = { $product } — { "trust.solstone.app" }

m74727573742e706167652e70726f6475637476657273696f6e7472757374736f6c73746f6e65617070 = { $product } { $version } — { "trust.solstone.app" }

m74727573742e706167652e72617765766964656e6365 = evidencia en bruto

m74727573742e706167652e7261776b657966696c65 = archivo de clave en bruto

m74727573742e706167652e726177726f6f7466696c65 = archivo de raíz en bruto

m74727573742e706167652e72656164696e67746865726573756c74 = leer el resultado

m74727573742e706167652e7265636f7264 = registro

m74727573742e706167652e7265636f726465646279746573 = bytes registrados

m74727573742e706167652e7265636f726470726f64756374 = producto del registro

m74727573742e706167652e72656a6563746564657869743131 = { "REJECTED" }, salida 1

m74727573742e706167652e72656a6563746564657869743132 = { "rejected:" }, salida 1

m74727573742e706167652e72656c656173656d616e696665737473 = manifiestos de publicación

m74727573742e706167652e72656c656173657265636f7264 = registro de publicación

m74727573742e706167652e72657469726564 = retirada

m74727573742e706167652e726f6f7466696c65736861323536 = sha256 del archivo de raíz

m74727573742e706167652e726f6f746b6579696473 = ids de clave de la raíz

m74727573742e706167652e726f6f7476657273696f6e = versión de la raíz

m74727573742e706167652e73657173657167656e65736973 = { "seq" } { NUMBER($seq, useGrouping: 0) } · inicio de la cadena

m74727573742e706167652e73657173657170726576696f757376657273696f6e = { "seq" } { NUMBER($seq, useGrouping: 0) } · versión anterior { $version }

m74727573742e706167652e7368613235366469676573746c656e6774686279746573 = { $i18nCategory ->
    [one] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } byte
    [many] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } de bytes
   *[other] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } bytes
}

m74727573742e706167652e7369676e61747572656661696c73746f766572696679 = la firma no se verifica

m74727573742e706167652e7369676e61747572657665726966696573 = la firma se verifica

m74727573742e706167652e7369676e65646c6564676572656e747279 = entrada firmada del libro mayor

m74727573742e706167652e7369676e6564706f696e746572 = puntero firmado

m74727573742e706167652e7369676e65647265636f726464737365656e76656c6f7065696e73696465 = registro firmado (contiene un sobre DSSE)

m74727573742e706167652e7369676e65726b6579696473 = ids de clave firmante

m74727573742e706167652e7369676e696e676b6579 = clave de firma

m74727573742e706167652e7369676e696e676b6579736574 = conjunto de claves de firma

m74727573742e706167652e7369676e696e677468726573686f6c64 = umbral de firma

m74727573742e706167652e736b6970746f636f6e74656e74 = saltar al contenido

m74727573742e706167652e736f667477617265 = software

m74727573742e706167652e736f6674776172657075626c69636174696f6e726567697374657273756d6d617279 = resumen del índice de publicaciones de software

m74727573742e706167652e736f6674776172657265676973746572 = índice de software

m74727573742e706167652e736f6674776172657472757374736f6c73746f6e65617070 = software — trust.solstone.app

m74727573742e706167652e7374617465 = { $state }

m74727573742e706167652e737461747573 = estado

m74727573742e706167652e7375626a656374 = sujeto

m74727573742e706167652e74617267657470617468 = ruta de destino

m74727573742e706167652e746172676574736861323536 = sha256 de destino

m74727573742e706167652e746563686e6963616c6669656c6473 = campos técnicos

m74727573742e706167652e746865636f6d6d616e64 = el comando

m74727573742e706167652e74686564657269766564636861696e6c6564676572 = el registro derivado de la cadena

m74727573742e706167652e7468656a6f75726e616c737265636f726473 = los registros del diario

m74727573742e706167652e7468657265676973746572617461676c616e6365 = el índice, de un vistazo

m74727573742e706167652e746865736f6674776172657265676973746572 = el índice de software

m74727573742e706167652e7468697369736e6f746173746174656d656e7461626f7574616e797265636f7264746865726177657669 = esto no es una declaración sobre ningún registro. la evidencia en bruto permanece en transparency.solstone.app.

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473 = este portal no puede presentar registros en colisión

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473747275737473 = este portal no puede presentar registros en colisión — trust.solstone.app

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74746865726567697374657272696768746e6f77 = este portal no puede presentar el índice ahora mismo

m74727573742e706167652e746869737265636f7264636f756c646e6f746265636f6e73747275637465646e6f6669656c647366726f6d = no se pudo construir este registro. no se muestra ningún campo del cuerpo fallido.

m74727573742e706167652e7468726573686f6c646f666b6579636f756e74 = { NUMBER($threshold, useGrouping: 0) } de { NUMBER($key_count, useGrouping: 0) }

m74727573742e706167652e74696d657374616d70726f6c65 = rol de marca de tiempo

m74727573742e706167652e7472757374706f7274616c686f6d65 = inicio del portal de confianza

m74727573742e706167652e7472757374736f6c73746f6e65617070 = trust.solstone.app

m74727573742e706167652e74776f7265636f7264737265736f6c766564746f74686573616d65726f7574656c6566746c656674766572 = dos registros coinciden en la misma ruta: { $left } { $left_version } y { $right } { $right_version }. no se muestra ninguno.

m74727573742e706167652e756e617661696c61626c65 = no disponible

m74727573742e706167652e756e617661696c61626c65726561736f6e = no disponible { $reason }

m74727573742e706167652e756e617661696c61626c657472757374736f6c73746f6e65617070 = no disponible — trust.solstone.app

m74727573742e706167652e7631746970746f666972737476327265636f7264 = del último registro v1 al primero v2

m74727573742e706167652e76616c6964 = válido

m74727573742e706167652e766572696679 = verificar

m74727573742e706167652e766572696679617265636f7264796f757273656c66 = verificar un registro por tu cuenta

m74727573742e706167652e766572696679746869737265636f7264796f757273656c66 = verificar este registro por tu cuenta

m74727573742e706167652e7665726966797472757374736f6c73746f6e65617070 = verificar — trust.solstone.app

m74727573742e706167652e76657269667977686174697368657265796f757273656c66 = verificar por tu cuenta lo que hay aquí

m74727573742e706167652e76657273696f6e76657273696f6e = versión { $version }

m74727573742e706167652e7669657770726f64756374 = ver { $product }

m74727573742e706167652e7765646f6e7468617665617061676561747468617461646472657373 = no tenemos una página en esa dirección

m74727573742e706167652e7768617469746d65616e73 = qué significa

m74727573742e706167652e7768617474686973646f65736e6f7470726f7665 = qué no demuestra esto

m74727573742e706167652e776861747468697370726f766573 = qué demuestra esto

m74727573742e706167652e776879636f76657261676569737374617465646e6f74696d706c696564 = por qué la cobertura se declara, no se deja implícita

m74727573742e706167652e77696e646f7773 = windows

m74727573742e7069636b65722e62726f77736572 = idioma del navegador

m74727573742e7069636b65722e63757272656e74 = idioma: { $language }

m74727573742e7069636b65722e6c6162656c = idioma

m74727573742e70726f647563742e7265636f7264756e617661696c61626c65 = no se pudo revisar el registro de { $version } ({ $reason }). por eso aquí no se muestra nada de lo que afirma.

m74727573742e70726f647563742e73756d6d617279656d707479 = este índice no guarda registros firmados de { $product }.

m74727573742e70726f647563742e73756d6d6172796661696c6564 = no se pudo construir ningún registro de { $product } a partir de este índice.

m74727573742e70726f647563742e73756d6d6172796a6f75726e616c636f756e74 = { $i18nCategory ->
    [one] este índice contiene { NUMBER($count, useGrouping: 0) } registro firmado de la publicación del diario de solstone, versión { $version }, publicada el { $date }.
    [many] este índice contiene { NUMBER($count, useGrouping: 0) } de registros firmados de las publicaciones del diario de solstone. el más reciente corresponde a la versión { $version }, publicada el { $date }.
   *[other] este índice contiene { NUMBER($count, useGrouping: 0) } registros firmados de las publicaciones del diario de solstone. el más reciente corresponde a la versión { $version }, publicada el { $date }.
}

m74727573742e70726f647563742e73756d6d6172796e6f76317632756e636865636b6564 = no hay ningún registro v1 listado para { $product }; no se pudo revisar el índice v2.

m74727573742e70726f647563742e73756d6d6172796e6f76616c69647632 = no hay ningún registro v1 listado para { $product }; consulta las entradas v2 abajo.

m74727573742e70726f647563742e73756d6d6172797469706661696c6564 = no se pudo construir el registro más reciente de { $product } a partir de este índice.

m74727573742e70726f647563742e73756d6d617279746970696e76616c6964 = el registro de { $product } ({ $version }) no pasó la verificación cuando se construyó esta página. mira el motivo abajo en verificación.

m74727573742e70726f647563742e73756d6d617279746970756e617661696c61626c65 = no se pudo revisar el registro de { $product } ({ $version }) cuando se construyó esta página. mira el motivo abajo en verificación.

m74727573742e70726f647563742e73756d6d61727976316661696c6564 = no se pudo construir un registro v1 de { $product } a partir de este índice.

m74727573742e70726f647563742e76657273696f6e73756d6d6172796672657368 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. el puntero de vigencia del producto, firmado por separado, es válido hasta el { $valid_until }. el registro y su firma se verificaron cuando se construyó esta página.

m74727573742e70726f647563742e76657273696f6e73756d6d617279696e76616c6964 = esta entrada de { $product } { $version } no pasó la verificación cuando se construyó esta página. mira el motivo abajo en verificación.

m74727573742e70726f647563742e76657273696f6e73756d6d617279756e617661696c61626c65 = no se pudo revisar esta entrada de { $product } { $version } cuando se construyó esta página. mira el motivo abajo en verificación.

m74727573742e736f6674776172652e6a6f75726e616c706c6174666f726d73 = el registro más reciente del diario, { $version }, nombra archivos para { $platforms }.

m74727573742e7665726966792e6163636570746564 = { "ACCEPTED" }

m74727573742e7665726966792e616363657074656472656c656173657265636f726470726f6475637476657273696f6e = { "accepted release record:" } { $product } { $version }

m74727573742e7665726966792e61647669736f72696573626f6479_v6e6f6e65 = { "  " }advisories     none

m74727573742e7665726966792e61647669736f72696573626f6479_v6c697374 = { "  " }advisories     { $body }

m74727573742e7665726966792e64657461696c6c696e65 = { "  " }detail: { $detail }

m74727573742e7665726966792e6576616c75617465646174 = { "  " }evaluated at   { $when }

m74727573742e7665726966792e66657463686564636f756e746f626a65637473 = { $i18nCategory ->
    [one] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s)
    [many] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s)
   *[other] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s)
}

m74727573742e7665726966792e66657463686564636f756e746f626a656374736265666f726572656a656374696e67 = { $i18nCategory ->
    [one] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s) before rejecting
    [many] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s) before rejecting
   *[other] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s) before rejecting
}

m74727573742e7665726966792e66696e6765727072696e746c696e65 = { "  " }fingerprint    { $fingerprint }

m74727573742e7665726966792e72656a65637465646c696e6b726561736f6e = { "rejected:" } { $link }/{ $reason }

m74727573742e7665726966792e72656a6563746564726561736f6e = { "REJECTED:" } { $reason }

m74727573742e7665726966792e726f6c656661696c6564726561736f6e = { "    " }{ $role } failed ({ $reason })

m74727573742e7665726966792e726f6c657374617465 = { "    " }{ $role } { $state }

m74727573742e7665726966792e726f6c6573746174657676657273696f6e = { "    " }{ $role } { $state } (v{ $version })

m74727573742e766f6361622e6166696c656469646e6f746d617463686974737369676e65646465736372697074696f6e = un archivo no coincidió con su descripción firmada

m74727573742e766f6361622e6166696c656469646e6f747061727365 = un archivo no se pudo analizar

m74727573742e766f6361622e616e6f6c64657276657273696f6e7761737365727665647468616e6f6e65616c72656164797365656e = se sirvió una versión más antigua que una ya vista

m74727573742e766f6361622e617369676e61747572656469646e6f74636865636b6f7574 = una firma no pasó la revisión

m74727573742e766f6361622e6173736572746564756e74696c = afirmado hasta

m74727573742e766f6361622e6176316f626a6563746469646e6f746d617463687468656d616e6966657374 = un objeto v1 no coincidió con el manifiesto

m74727573742e766f6361622e636f756c646e6f746265636865636b6564 = no se pudo revisar

m74727573742e766f6361622e6469646e6f74766572696679 = no pasó la verificación

m74727573742e766f6361622e65766964656e636566726573686e657373 = vigencia de la evidencia

m74727573742e766f6361622e65787069726564 = vencido

m74727573742e766f6361622e66726f6d616e7972656c656173657372617765766964656e63657461626c65646f776e6c6f61646c6564676572 = desde la tabla de evidencia en bruto de cualquier publicación, descarga ledger-entry.json, ledger-entry.json.minisig y el archivo de clave anclado nombrado en /keys/. después ejecuta:

m74727573742e766f6361622e6974737369676e696e676b657969736d61726b6564636f6d70726f6d69736564696e746865706f6c696379 = su clave de firma está marcada como comprometida en la política

m74727573742e766f6361622e6d6574686f64316176317265636f7264776974686d696e697369676e = método 1: un registro v1, con minisign

m74727573742e766f6361622e6d6574686f643274686576327265676973746572776974687665726966797632 = método 2: el índice v2, con verify-v2

m74727573742e766f6361622e6d6574686f64336f6e6576327265636f72647769746876657269667972656c65617365 = método 3: un registro v2, con verify-release

m74727573742e766f6361622e6d696e697369676e766d6c6564676572656e7472796a736f6e7066696c656e616d65786c6564676572656e = { "minisign -Vm ledger-entry.json -p " }{ $filename }{ " -x ledger-entry.json.minisig" }

m74727573742e766f6361622e6e6f7265636f7264796574 = todavía no hay registro

m74727573742e766f6361622e6e6f74617474656d70746564 = no se intentó

m74727573742e766f6361622e6e6f7474696d65626f756e64 = sin límite de tiempo

m74727573742e766f6361622e6f6e656f666974737369676e656476616c696469747977696e646f7773686164706173736564 = una de sus ventanas de validez firmadas había pasado

m74727573742e766f6361622e706172746f667468657265676973746572636f756c646e6f746265666574636865646f72636865636b6564 = parte del índice no se pudo obtener o revisar

m74727573742e766f6361622e706175736564 = en pausa

m74727573742e766f6361622e7075626c69636174696f6e = publicación

m74727573742e766f6361622e72656275696c64 = reconstrucción

m74727573742e766f6361622e7265676973746572 = ▤ índice

m74727573742e766f6361622e72656c6561736574696d656c696e65 = línea de tiempo de publicaciones

m74727573742e766f6361622e73617665746865726177726f6f7466696c656c696e6b65646f6e6b6579736173747566726f6f746a73 = guarda el archivo de raíz en bruto enlazado en /keys/ como tuf-root.json, byte por byte; esa copia guardada es tu ancla. antes de usarla, revísala contra el registro de testigos: encuentra la línea sha256 que nombra el signed.version de tu copia y haz coincidir su hash con el sha256 de los bytes de tu copia; haz coincidir los ids de clave que tu copia enumera para su rol root con la línea de id de clave más cercana por encima de esa; después confirma que no aparece una línea de versión más alta, porque el registro de testigos conserva la línea de cada versión anterior mientras el ancla guarda solo una. después ejecuta:

m74727573742e766f6361622e7369676e61747572656469646e6f74766572696679 = la firma no se verificó

m74727573742e766f6361622e7369676e6564 = ✓ firmado

m74727573742e766f6361622e7369676e696e676b657973 = claves de firma

m74727573742e766f6361622e736f6c70626373617973 = ◆ sol pbc dice

m74727573742e766f6361622e736f6c73746f6e65666f726c696e7578 = solstone para linux

m74727573742e766f6361622e736f6c73746f6e65666f726d61636f73 = solstone para macos

m74727573742e766f6361622e736f6c73746f6e65666f72746d7578 = solstone para tmux

m74727573742e766f6361622e736f6c73746f6e65666f7277696e646f7773 = solstone para windows

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a31 = { "solstone-transparency verify-release --root tuf-root.json --product PRODUCT --version VERSION --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a32 = { "solstone-transparency verify-release --root tuf-root.json --product " }{ $product }{ " --version " }{ $version }{ " --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e63797665726966797632726f6f74747566726f6f746a736f6e6d = { "solstone-transparency verify-v2 --root tuf-root.json --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e746865636865636b6572736f776e736176656473746174656469646e6f74726561646261636b = el estado guardado del propio verificador no se pudo volver a leer

m74727573742e766f6361622e746865636865636b7265706f72746564726561736f6e = la revisión informó "{ $reason }"

m74727573742e766f6361622e7468656a6f75726e616c = el diario

m74727573742e766f6361622e7468657265636f7264646f65736e6f746e616d657768617469747761737075626c69736865646173 = el registro no indica el producto y la versión con los que se publicó

m74727573742e766f6361622e746865726f6f7473726f6c6573657475706469646e6f74636865636b6f7574 = la configuración de roles de la raíz no pasó la revisión

m74727573742e766f6361622e7468657369676e696e676b65797761736e6f74617574686f72697a6564666f72746869737265636f7264 = la clave de firma no estaba autorizada para este registro

m74727573742e766f6361622e74686576317369676e696e676b6579 = la clave de firma v1

m74727573742e766f6361622e74686576327369676e696e67726f6f74 = la raíz de firma v2

m74727573742e766f6361622e7468657769746e6573736c6f676c696e6573666f7274686973726f6f74 = las líneas del registro de testigos para esta raíz

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. no es la última entrada de la cadena v1, así que no lleva una ventana de vigencia propia; solo la lleva la última entrada de la cadena. su firma permanece exactamente como se publicó y es verificable hoy.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. las entradas reemplazadas, como esta, no tienen un plazo de vigencia propio. solo la última entrada de la cadena tiene una declaración de vigencia con su propia firma. la firma de esta entrada sigue tal como se publicó y hoy se puede verificar de forma independiente.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736833 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. es la última entrada de la cadena, pero no se pudo revisar su puntero de vigencia, que tiene su propia firma ({ $reason }). eso describe esta revisión, no la firma de la entrada, que sigue tal como se publicó y hoy se puede verificar de forma independiente.

m74727573742e766f6361622e746869737061676573686f77736f6e65666163747261746865727468616e666f7572736570617261746561 = esta página muestra un solo hecho en lugar de cuatro ejes separados: sin registros, no hay ventana de vigencia, nada que verificar y nada que reconstruir.

m74727573742e766f6361622e74686973706f7274616c6973666f72616c6c6f66736f6c73746f6e656e6f746f6e6c797468656a6f7572 = este portal es para todo solstone, no solo para el diario. los productos se listan aquí a medida que sol pbc publica registros de publicación para ellos, y un producto listado sin registros lo dice.

m74727573742e766f6361622e76317265636f7264 = registro v1

m74727573742e766f6361622e763172656c6561736574696d656c696e65636c6f736564636861696e = línea de tiempo de publicaciones v1 (cadena cerrada)

m74727573742e766f6361622e76327265636f7264 = registro v2

m74727573742e766f6361622e763272656769737465726e6f74636865636b6564 = índice v2 sin revisar

m74727573742e766f6361622e763272656c656173657265636f726473 = registros de publicación v2

m74727573742e766f6361622e766572696669636174696f6e = verificación

m74727573742e766f6361622e7665726966696572 = ⟳ verificador

m74727573742e766f6361622e776861747468657265636f726473617973697470726f766573 = qué dice el registro que demuestra

m74727573742e766f6361622e7768617474686576317265636f726473646f6e6f7470726f7665 = qué no demuestran los registros v1

m74727573742e766f6361622e7768617474686576317265636f72647370726f7665 = qué demuestran los registros v1

m74727573742e766f6361622e7769746874686573616d6570696e6e6564747566726f6f746a736f6e6e616d657468657265636f726462 = con el mismo tuf-root.json anclado, nombra el registro por su id de producto y su versión tal como aparecen en la ruta del registro, software/PRODUCT/VERSION, no por su nombre visible, después ejecuta:

m74727573742e77686974657061706572732e636f6c756d6e646573637269626573 = describe el servicio al

m74727573742e77686974657061706572732e636f6c756d6e7075626c6973686564 = publicada el

m74727573742e77686974657061706572732e636f6c756d6e736861323536 = SHA-256

m74727573742e77686974657061706572732e636f6c756d6e76657273696f6e = versión

m74727573742e77686974657061706572732e63757272656e7476657273696f6e = { $version } (actual)

m74727573742e77686974657061706572732e666f6f746e6f7465 = la versión { $version } es la primera versión pública. para revisar una copia, compara su SHA-256 con el que aparece aquí.

m74727573742e77686974657061706572732e68656164696e67 = informes

m74727573742e77686974657061706572732e686f6d656c696e6b = todas las versiones públicas de este informe

m74727573742e77686974657061706572732e6c656164 = actualizamos este informe cuando cambia el servicio. las versiones anteriores siguen aquí tal como las publicamos, para que todavía puedas leer la versión que menciona una cita. cada una describe el servicio tal como era en su fecha, y parte de lo que dice ya no es cierto.

m74727573742e77686974657061706572732e70617065727469746c65 = confidential processing in solstone: how your journal checks the service before it sends

m74727573742e77686974657061706572732e7265616463757272656e74 = leer la versión actual (versión { $version }, PDF)

m74727573742e77686974657061706572732e7469746c65 = whitepapers · trust.solstone.app

