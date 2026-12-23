trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = declarado vigente hasta { $when }

trust.axis.detail = detalle

trust.axis.freshuntilwhen = vigente hasta { $when }

trust.axis.howthiswaschecked = cómo se revisó esto

trust.axis.item = ítem

trust.axis.key = clave

trust.axis.notesha256digestbyteslength = { $length ->
    [one] { $note } { $tok } { $digest } · { $length } byte
    [many] { $note } { $tok } { $digest } · { $length } de bytes
   *[other] { $note } { $tok } { $digest } · { $length } bytes
}

trust.axis.raw = en bruto

trust.axis.signed = firmado

trust.axis.signedwhen = firmado el { $when }

trust.axis.stamp = vencido el { $when }

trust.axis.verified = verificado

trust.axis.verifiedwhen = verificado el { $when }

trust.chrome.backto = volver a { $product }

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = no se pudo verificar un manifiesto que vincula los registros de publicación v1 con la raíz v2 al generar esta página ({ $reason }). la revisión se detuvo ahí. esto no es un veredicto sobre ningún registro v1. la revisión de cada registro está en su propia página.

trust.copy.arecordofproductversionwasexpectedbasisandi = se esperaba un registro de { $product } { $version } ({ $basis }) y no está en este índice. eso es un hueco del índice, no evidencia sobre la publicación.

trust.copy.asignedvaliditywindowonthisregisterhadpassed = el plazo de validez firmado de este índice ya había vencido para el { $date }. no se volvieron a revisar los registros después de esa fecha. eso solo indica la antigüedad de la afirmación de sol pbc, no dice nada de la firma de los registros.

trust.copy.eachproductbelowshowswhetherithasasignedrec = cada producto de abajo muestra si tiene un registro firmado en este índice, v1 o v2, y cada registro lista los archivos exactos que cubre. las apps que se distribuyen por tiendas de apps (ios, android) no tienen url de artefacto de sol pbc ni registro aquí; eso es un hecho sobre cómo se entregan esas compilaciones, no una afirmación sobre ellas. un producto que no está en la lista, o una versión sin registro, no es evidencia de que no se haya publicado nada. significa que este índice no tiene un registro para eso.

trust.copy.everyrecordonthissiteissignedandyoucanchec = cada registro de este sitio está firmado, y puedes revisar esa firma por tu cuenta con la clave pública que publicamos junto a él. una firma válida te dice que el registro no se ha alterado desde que lo firmamos; no te dice nada sobre si el software en sí es seguro o se comporta como se describe.

trust.copy.newestrecordedreleaseversionsigneddate = publicación registrada más reciente { $version } (firmada el { $date })

trust.copy.nonepublishedyet = todavía sin publicar

trust.copy.publicationtothisregisterispausedrightnowby = la publicación en este índice está en pausa ahora, por una decisión deliberada, no por un incidente ni una interrupción. sol pbc guarda los registros firmados nuevos hasta que lancemos una versión coordinada en todas las superficies de solstone, y en ese momento volveremos a evaluar la publicación. cada registro que ya está publicado aquí sigue publicado, sin cambios, y se puede verificar exactamente como está.

trust.copy.publishingrecords = publicando registros

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc ha creado su raíz de firma v2 y ha ligado en ella los registros de publicación v1. todavía no se ha publicado ningún registro de publicación bajo ella. cada registro v1 sigue publicado, sin cambios, y se puede verificar exactamente como está, con la clave v1.

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc ha creado su raíz de firma v2 y ha ligado en ella los registros de publicación v1 de { $products }; el resto de los registros de publicación v1 todavía no está ligado. todavía no se ha publicado ningún registro de publicación bajo ella. cada registro v1 sigue publicado, sin cambios, y se puede verificar exactamente como está, con la clave v1.

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc ha creado su raíz de firma v2. cada registro v1 sigue publicado, sin cambios, y se puede verificar exactamente como está, con la clave v1.

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc ha creado su raíz de firma v2. todavía no se ha publicado ningún registro de publicación bajo ella. cada registro v1 sigue publicado, sin cambios, y se puede verificar exactamente como está, con la clave v1.

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc ha publicado registros firmados de una parte de su software, no necesariamente de todo.

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc publica registros de versiones con su raíz de firma v2. el primero es { $product } { $version }. la página de software indica qué productos tienen registros aquí.

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = solstone para linux y solstone para windows están aparte del diario; lo que este índice muestra de ellos trata solo de esas apps.

trust.copy.solstoneisatrademarkofsolpbc = solstone es una marca comercial de sol pbc.

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = que nuestro índice no tiene en este momento un registro firmado de una publicación para windows.

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = que sol pbc firmó un registro que nombra estos artefactos exactos, sus hashes y su fecha de publicación, y que cada entrada está ligada correctamente a la anterior en la cadena.

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = que sol pbc firmó un registro que nombra los artefactos exactos de esta publicación, sus hashes y su fecha de publicación.

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = que la clave de firma de sol pbc atestiguó estos artefactos exactos, nombrados, con su tamaño y su hash en el registro, en el momento indicado, y que esta entrada está ligada correctamente a la anterior en la cadena.

trust.copy.thatsolstonehasneverbeenreleasedforwindows = que solstone nunca se ha publicado para windows.

trust.copy.thattheseareallthejournalversionsweverelease = que estas son todas las versiones del diario que hemos publicado, o que la versión registrada es la que estás ejecutando ahora.

trust.copy.thatthesourcecodewepointtoproducedtheseexac = que el código fuente al que apuntamos produjo estos bytes exactos (esa es una afirmación de compilación reproducible que no hacemos), o que esta es la versión instalada ahora o disponible para descargar.

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = que esta es la única publicación para linux que hemos hecho, o que es lo que estás ejecutando ahora.

trust.copy.thecommandexited2becauseitcouldntreaditsinp = el comando salió con 2 porque no pudo leer sus entradas, casi siempre el archivo de la raíz anclada; la revisión no se hizo, lo que es distinto de una revisión fallida y no es evidencia sobre el registro.

trust.copy.thecommandexited2becausethepinnedrootcouldnt = el comando salió con 2 porque no se pudo leer la raíz anclada; la revisión no se hizo, lo que es distinto de una revisión fallida y no es evidencia sobre el índice.

trust.copy.thecommandprintedacceptedandexited0theregist = el comando imprimió { $tok } y salió con 0: el índice que obtuviste coincide con lo que firmaron las claves que autoriza tu raíz anclada, los bytes de cada registro coinciden con su descripción firmada y ningún plazo de validez firmado había vencido cuando lo ejecutaste.

trust.copy.thecommandprintedacceptedreleaserecordandexit = el comando imprimió { $tok } y salió con 0: el registro se verificó a través de tu raíz anclada, su firma pasó la revisión frente a una clave autorizada y cada archivo que nombra se obtuvo y coincidió con su longitud registrada y su { $tok2 }.

trust.copy.thecommandprintedrejectedwithareasonandexite1 = el comando imprimió { $tok } con un motivo y salió con 1; lee el motivo. "{ $tok2 }" significa que venció uno de los plazos de validez firmados de sol pbc (un hecho sobre la afirmación de sol pbc, no sobre la firma de ningún registro). "{ $tok3 }" o "{ $tok4 }" significa que no se pudo obtener un objeto y la revisión no se completó. "{ $tok5 }" apunta a un archivo en tu computadora, no al índice; "{ $tok6 }" significa que no se pudo leer o analizar un archivo; la línea de detalle nombra el campo, no siempre el archivo, así que en una primera ejecución revisa primero el archivo raíz que guardaste. cualquier otro motivo significa que lo que sirvió { $tok7 } no pasó la revisión.

trust.copy.thecommandprintedrejectedwithareasonandexite2 = el comando imprimió { $tok } con un motivo y salió con 1; lee el motivo. { $tok2 } significa que el id de producto o la versión que escribiste no es un nombre válido; { $tok3 } significa que no existe ningún registro con ese id de producto y esa versión, lo que es un hueco en el índice, no evidencia sobre una publicación. un motivo sobre el almacén de confianza apunta a un archivo en tu computadora. un motivo sobre una obtención significa que no se pudo recuperar un archivo y la revisión no se completó. { $tok4 } significa lo mismo que en el método 2. cualquier otro motivo, con el comando tal como aparece aquí, significa que el índice, el registro o un archivo que nombra no pasó la revisión tal como se te sirvió.

trust.copy.thedistributedfilesthemselvesarenthostedonthi = los archivos distribuidos en sí no están alojados en esta superficie de evidencia. sus nombres y hashes se declaran en el registro firmado de arriba. verifícalos calculando el hash del archivo que tienes y comparándolo con el hash que aparece aquí, no siguiendo un enlace.

trust.copy.theproductsbelowaretheoneswevepublishedatle = los productos de abajo son aquellos de los que hemos publicado al menos un registro firmado. un producto que no está en la lista, o un hueco entre dos versiones registradas de un producto que sí está, no es evidencia de que no se haya publicado nada. significa que nuestro índice no tiene un registro para eso, lo cual es un hecho sobre nuestro índice, no sobre lo que distribuimos.

trust.copy.therearethreewaystocheckwhatisherev1record = hay tres maneras de revisar lo que hay aquí. los registros v1 se revisan con minisign y la clave v1; el índice v2 se revisa entero con verify-v2 contra la raíz v2 anclada; un registro v2 se revisa con verify-release, que también abre la firma propia del registro y obtiene los archivos que nombra. la página de cada registro dice a qué cadena pertenece.

trust.copy.therecordforversiondidnotverifyreasonsonoth = el registro de { $version } no pasó la verificación ({ $reason }). por eso aquí no mostramos ninguna de sus afirmaciones.

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = el registro dice qué demuestra y qué no demuestra; las dos listas de abajo se muestran a partir del registro firmado, palabra por palabra.

trust.copy.theregistermovesfromthev1tipprevtothefirst = el índice pasa del último registro v1, { $prev }, al primero v2, { $next }. las versiones intermedias no tienen registro aquí. eso solo describe el índice y no dice qué se publicó.

trust.copy.theresnorecordhereforthatversionthatisntevi = no hay un registro aquí para esa versión. eso no es evidencia de que no se haya publicado, solo de que nuestro índice no tiene una entrada firmada para ella.

trust.copy.theresnorecordhereforversionthechainrunsfro = no hay un registro aquí para { $version }; la cadena va de { $prev } a { $next } sin esa versión, y un hueco en este índice no es evidencia de que { $version } nunca se haya publicado.

trust.copy.theresnothingatthisaddressheadbacktothetrus = no hay nada en esta dirección. vuelve al inicio del portal de confianza, o revisa el índice de software para un producto específico.

trust.copy.theselinesarepublishedatmorethanonelocation = estas líneas están publicadas en más de un lugar que sol pbc controla, listadas abajo; son una revisión cruzada de una raíz que ya anclaste, no una raíz de confianza en sí. en el registro de testigos, cada versión de la raíz agrega una línea sha256, y la línea de id de clave cubre cada línea sha256 debajo de ella, y solo vuelve a aparecer cuando cambia el conjunto de claves.

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = la firma pasa la revisión. este registro exacto coincide con lo que firmamos y no se ha alterado.

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = la firma no pasa la revisión. no confíes en esta copia, y avísanos cómo la obtuviste.

trust.copy.thev1chainofproductclosedatversionitishist = la cadena v1 de { $product } se cerró en { $version }. es historia, sigue firmada y se puede verificar con la clave v1; nada en ella se volvió a firmar ni se movió.

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = la cadena v1 no registró ninguna publicación de solstone para windows y está cerrada, así que nunca registrará una. cualquier registro de solstone para windows aparecerá bajo la raíz v2 y esta página lo mostrará.

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    [one] los registros de publicación v1 ({ $count } objeto) están ligados a la raíz v2 por manifiestos firmados, y cada uno pasó la revisión cuando se construyó esta página.
    [many] los registros de publicación v1 ({ $count } de objetos) están ligados a la raíz v2 por manifiestos firmados, y cada uno pasó la revisión cuando se construyó esta página.
   *[other] los registros de publicación v1 ({ $count } objetos) están ligados a la raíz v2 por manifiestos firmados, y cada uno pasó la revisión cuando se construyó esta página.
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    [one] los registros de publicación v1 de { $products } ({ $count } objeto) están ligados a la raíz v2 por manifiestos firmados que pasaron la revisión cuando se construyó esta página; el resto de los registros de publicación v1 todavía no está ligado.
    [many] los registros de publicación v1 de { $products } ({ $count } de objetos) están ligados a la raíz v2 por manifiestos firmados que pasaron la revisión cuando se construyó esta página; el resto de los registros de publicación v1 todavía no está ligado.
   *[other] los registros de publicación v1 de { $products } ({ $count } objetos) están ligados a la raíz v2 por manifiestos firmados que pasaron la revisión cuando se construyó esta página; el resto de los registros de publicación v1 todavía no está ligado.
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = el índice v2 no pasó la verificación cuando se construyó esta página ({ $reason }), así que aquí no se muestra nada de él. eso es una declaración sobre esta revisión, no sobre ningún registro.

trust.copy.thisfiledescribesthev1chaininthev1chainsow = este archivo describe la cadena v1, con las palabras de la propia cadena v1, y se muestra exactamente como se publicó.

trust.copy.thisisthesignedrecordofproductversionpublish1 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. el puntero de vigencia del producto, firmado por separado, fue válido hasta el { $valid_until }; esa ventana ya venció, y la cadena v1 a la que pertenece este registro está cerrada, así que ningún puntero v1 más reciente lo renueva. el registro y su firma siguen exactamente como se publicaron y se pueden verificar hoy.

trust.copy.thisisthesignedrecordofproductversionpublish2 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. el puntero de vigencia del producto, firmado por separado, fue válido hasta el { $valid_until }; esa ventana ya venció, lo que refleja nuestra pausa de publicación, no un problema del registro en sí. el registro y su firma siguen exactamente como se publicaron y se pueden verificar hoy.

trust.copy.thisisthev2releaserecordofproductversionsig = este es el registro v2 de la versión { $product } { $version }, firmado el { $issued_at }. indica los bytes finales exactos que sol pbc registró para esa versión: la url, la longitud y { $tok } de cada archivo. la vigencia declarada del índice llega hasta { $asserted_until }.

trust.copy.thiskeyverifieseverysignedrecordpublishedint = esta clave verifica cada registro firmado publicado en este índice.

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = esta clave verifica solo la cadena v1; no firma nada nuevo.

trust.copy.thispageisaboutproductthesolstoneappthejour = esta página es sobre { $product }, la app de solstone. el diario es un producto aparte, con sus propios registros.

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = este índice también guarda registros de { $products }; este portal todavía no tiene una página para ellos, así que enlaza los registros en bruto.

trust.copy.thisregisterhasnosignedrecordsforawindowsre = este índice no tiene registros firmados de una publicación para windows. eso es un hecho sobre lo que hemos publicado en este índice, no una afirmación sobre si solstone se ejecuta en windows. cero registros aquí significa que todavía no hemos registrado uno, no que no exista uno para registrar.

trust.copy.thisregisterholdsav2releaserecordofproductv1 = este índice guarda un registro de publicación v2 de { $product } { $version }, firmado el { $issued_at }.

trust.copy.thisregisterholdsav2releaserecordofproductv2 = este índice guarda un registro de publicación v2 de { $product } { $version }, firmado el { $issued_at }. la historia v1 de { $product } sigue abajo, sin cambios, y todavía se puede verificar con la clave v1.

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    [one] este índice contiene { $count } registro firmado de la publicación de solstone para linux, versión { $version }, publicada el { $date }.
    [many] este índice contiene { $count } de registros firmados de las publicaciones de solstone para linux, más recientemente la versión { $version }, publicada el { $date }.
   *[other] este índice contiene { $count } registros firmados de las publicaciones de solstone para linux, más recientemente la versión { $version }, publicada el { $date }.
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = este índice no guarda registros firmados de la publicación de solstone para windows.

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app es donde sol pbc explica con palabras sencillas lo que hemos publicado sobre nuestro software. los registros firmados están en transparency.solstone.app. aquí te explicamos qué dicen y te damos acceso directo a los originales. si algo de este sitio no coincide con un registro de transparency.solstone.app, guíate por ese registro.

trust.copy.v1chainclosedatversionnov2recordinthisregi = cadena v1 cerrada en { $version } · no hay registro v2 en este índice

trust.copy.v1chainclosedatversionv2registernotchecked = cadena v1 cerrada en { $version } · índice v2 sin revisar

trust.copy.v1onlynonewsignatures = solo v1, sin firmas nuevas

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = los registros v2 están cubiertos por verify-v2, que revisa el índice entero contra una copia anclada de la raíz de firma v2 de sol pbc. si la revisión resulta bien, eso te dice que el índice que obtuviste coincide con lo que firmaron las claves que autoriza tu raíz anclada, que los bytes de cada registro coinciden con su descripción firmada y que ninguna de las ventanas de validez firmadas de sol pbc había vencido cuando lo ejecutaste. no abre la firma propia de un registro; eso es el método 3, abajo. no te dice que la raíz que anclaste sea la correcta; eso lo comparas por tu cuenta con las líneas del registro de testigos, listadas en la página de claves. y habla solo del índice, no del software que nombran los registros.

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release revisa un registro v2. recorre desde tu raíz anclada hasta el registro a través del índice, revisa la firma propia del registro contra las claves de firma que el índice autoriza y después obtiene cada archivo que el registro nombra desde su url registrada y compara los bytes que recibe con la longitud registrada y el sha256. si la revisión resulta bien, eso te dice que esos archivos, tal como se te sirvieron en ese momento, son los bytes que sol pbc registró como esa publicación. no te dice que el software sea seguro, ni que una compilación que ya tienes corresponda a estos bytes; compara por tu cuenta el sha256 de tu propia copia con el del registro.

trust.copy.wecouldntcompletethecheckusuallyanetworkora = no se pudo completar la revisión, por lo general por un problema de red o de disponibilidad de nuestro lado; eso es distinto de una revisión fallida y no es evidencia de que el registro sea incorrecto.

trust.diag.artifactsmanifestsproofsmusteachbearrays = artifacts/manifests/proofs must each be arrays

trust.diag.brokenchainlinkentrydeclaresprevsha256declare = broken chain link: entry declares prev_sha256={ $declared } but the actual previous entry hashes to { $actual }

trust.diag.candidatewasnotalreadyinnormalizedformrefusin = candidate was not already in normalized form — refusing to link a URL that differs from what it will actually resolve to

trust.diag.couldnotfetchthepinnedpublickey = could not fetch the pinned public key

trust.diag.couldnotparseminisignkeyidfromthepublickey = could not parse minisign key id from the public-key file

trust.diag.couldnotruntheverifiererror = could not run the verifier: { $error }

trust.diag.credentialsnotallowedinarawlink = credentials not allowed in a raw link

trust.diag.entrybodyisnotvalidjson = entry body is not valid JSON

trust.diag.entryhasnoproductfield = entry has no product field

trust.diag.entryhasnoversionfield = entry has no version field

trust.diag.fragmentnotallowedinarawlink = fragment not allowed in a raw link

trust.diag.hostmustbeexpectedgothost = host must be { $expected }, got { $host }

trust.diag.minisignverificationfailederror = minisign verification failed: { $error }

trust.diag.nocanonicalartifactrouteforproductproduct = no canonical artifact route for product { $product }

trust.diag.nonasciivalueatpath = non-ASCII value at { $path }

trust.diag.nondefaultportnotallowed = non-default port not allowed

trust.diag.notaparseableurl = not a parseable URL

trust.diag.operatordecision2026081218 = decisión del operador, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = decisión del operador, 2026-08-12/18: la publicación está en pausa de forma deliberada

trust.diag.pathcontainsadoubledseparator = path contains a doubled separator

trust.diag.pathcontainsanencodedseparatorordotsegmentam = path contains an encoded separator or dot-segment ambiguity

trust.diag.pathmustnameonefiledirectlyunderprefix = path must name one file directly under { $prefix }

trust.diag.pointerbodyisnotvalidjson = pointer body is not valid JSON

trust.diag.pointerismissingarequiredfield = pointer is missing a required field

trust.diag.prevmismatchcommentcommentbodybody = prev mismatch: comment={ $comment } body={ $body }

trust.diag.prevsha256mustbeexactly64lowercasehexcharact = prev_sha256 must be exactly 64 lowercase hex characters

trust.diag.prevversionfieldmissinguseemptystringatgenes = prev_version field missing (use empty string at genesis)

trust.diag.productmismatchcommentcommentbodybody = product mismatch: comment={ $comment } body={ $body }

trust.diag.publishedutcmustbeexactlyyyyymmddthhmmsszg = published_utc must be exactly YYYY-MM-DDTHH:MM:SSZ, got { $value }

trust.diag.querystringnotallowedinarawlink = query string not allowed in a raw link

trust.diag.schememustbehttpsgotscheme = scheme must be https, got { $scheme }

trust.diag.seq1mustbegenesisprevsha256allzeroandprev = seq=1 must be genesis: prev_sha256 all-zero and prev_version empty

trust.diag.seqmismatchcommentcommentbodybody = seq mismatch: comment={ $comment } body={ $body }

trust.diag.seqmustbeapositiveintegergotvalue = seq must be a positive integer, got { $value }

trust.diag.sha256mismatchcommentcommentbodybody = sha256 mismatch: comment={ $comment } body={ $body }

trust.diag.signatureverifiedbutnotrustedcommentwasreturn = signature verified but no trusted comment was returned

trust.diag.signedatvaliduntilmustbeexactlyyyyymmddthh = signed_at/valid_until must be exactly YYYY-MM-DDTHH:MM:SSZ

trust.diag.thesignedfreshnesspointercouldnotbefetched = the signed freshness pointer could not be fetched

trust.diag.thesignedfreshnesspointerdidnotverifydetail = the signed freshness pointer did not verify: { $detail }

trust.diag.trustedcommentbindingfaileddetail = trusted-comment binding failed: { $detail }

trust.diag.trustedcommentisnotav1entrycommentcomment = trusted comment is not a v1 entry comment: { $comment }

trust.diag.versionmismatchcommentcommentbodybody = version mismatch: comment={ $comment } body={ $body }

trust.evidence.linkcount = { $count ->
    [one] { $count } enlace exacto abajo
    [many] { $count } de enlaces exactos abajo
   *[other] { $count } enlaces exactos abajo
}

trust.home.registerrow = { $state ->
    *[empty] publicación en pausa · no hay registros en este índice
     [hasrecord] publicación en pausa · última publicación registrada { $version } (publicada el { $date })
}

trust.home.verifylead = { $lead ->
    *[v1] cómo verificar un registro por tu cuenta
     [v2] cómo verificar lo que hay aquí por tu cuenta
}

trust.keys.linklabel = { $label ->
    *[v1] la clave pública
     [v2] las claves de firma
}

trust.keys.namedasexpectedatbuildtime = con el nombre esperado al compilar

trust.keys.rootintro = { $key_count ->
     [one] esta es la raíz de firma v2 de sol pbc, versión { $root_version }: un id de clave, el único que firma. se renueva cada año, y cada línea anterior del registro de testigos sigue publicada cuando se renueva.
     [many] esta es la raíz de firma v2 de sol pbc, versión { $root_version }: { $key_count } ids de clave, de los cuales { $threshold } deben firmar. se renueva cada año, y cada línea anterior del registro de testigos sigue publicada cuando se renueva.
    *[other] esta es la raíz de firma v2 de sol pbc, versión { $root_version }: { $key_count } ids de clave, de los cuales { $threshold } deben firmar. se renueva cada año, y cada línea anterior del registro de testigos sigue publicada cuando se renueva.
}

trust.keys.thepinnedrootinthepublicverifierrepository = la raíz anclada en el repositorio público del verificador

trust.keys.thewitnesslogonsolpbcorg = el registro de testigos en solpbc.org

trust.page.aboutthisregister = sobre este índice

trust.page.aboutthisregistertrustsolstoneapp = sobre este índice — trust.solstone.app

trust.page.acceptedexit0 = { $tok }, salida 0

trust.page.acceptedreleaserecordexit0 = { $tok }, salida 0

trust.page.active = activa

trust.page.algorithm = algoritmo

trust.page.authorizationpolicy = política de autorización

trust.page.backtothesoftwareregister = volver al índice de software

trust.page.breadcrumb = ruta de navegación

trust.page.buildandverificationreportid = informe de compilación y verificación, { $id }

trust.page.chainledgerderived = registro derivado de la cadena

trust.page.chainposition = posición en la cadena

trust.page.confidentialprocessingappliance = equipo de procesamiento confidencial

trust.page.confidentialprocessingappliancerecord1630bf4pub = registro del equipo de procesamiento confidencial, 1630bf4: publicado

trust.page.confidentialprocessingappliancerecord8bd8173pub = registro del equipo de procesamiento confidencial, 8bd8173: publicado

trust.page.confidentialprocessingappliancerecord8e4291dpub = registro del equipo de procesamiento confidencial, 8e4291d: publicado

trust.page.confidentialprocessingappliancerecord9968c21pub = registro del equipo de procesamiento confidencial, 9968c21: publicado

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (informe de seguridad, PDF)

trust.page.couldnotrunexit2 = no se pudo ejecutar, salida 2

trust.page.curlorfetchfails = curl o fetch falla

trust.page.degraded = degradado

trust.page.ed25519 = ed25519

trust.page.entrysha256 = sha256 de la entrada

trust.page.entrysignature = firma de la entrada

trust.page.expectedrecordmissing = falta el registro esperado

trust.page.fingerprint = huella

trust.page.footer = pie

trust.page.freshnessassertion = afirmación de vigencia

trust.page.fullpublickeytext = texto completo de la clave pública

trust.page.godeeper = ahondar

trust.page.home = inicio

trust.page.immutableentry = entrada inmutable

trust.page.issuedat = emitido el

trust.page.issuetime = hora de emisión

trust.page.keys = claves

trust.page.keystrustsolstoneapp = claves — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = último registrado

trust.page.latestrecordedrelease = última publicación registrada

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = navegación principal

trust.page.minisignsignatureovertheentry = firma minisign sobre la entrada

trust.page.minisignsignatureoverthepointer = firma minisign sobre el puntero

trust.page.missingsubject = falta el sujeto

trust.page.mutablelatestpointer = puntero mutable al más reciente

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } y { $last }

trust.page.nativeproofreceipts = pruebas nativas

trust.page.noevidenceobjectatname = no hay objeto de evidencia en { $name }

trust.page.nopublishdate = sin fecha de publicación

trust.page.norecord = sin registro

trust.page.norecordatthisversion = sin registro en esta versión

trust.page.norecordatthisversiontrustsolstoneapp = sin registro en esta versión — trust.solstone.app

trust.page.norecordsinthisregister = sin registros en este índice

trust.page.norecordwasconstructedforthisproduct = no se construyó ningún registro para este producto

trust.page.notarawlink = no es un enlace en bruto

trust.page.notcheckedbecausethetipentryitselfcouldnotb = no se revisó porque no se pudo construir la última entrada en sí

trust.page.notfoundtrustsolstoneapp = no se encontró — trust.solstone.app

trust.page.outcome = resultado

trust.page.pinnedroot = raíz anclada

trust.page.pointersignature = firma del puntero

trust.page.policysha256 = sha256 de la política

trust.page.product = producto

trust.page.products = productos

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = evidencia en bruto

trust.page.rawkeyfile = archivo de clave en bruto

trust.page.rawrootfile = archivo de raíz en bruto

trust.page.readingtheresult = leer el resultado

trust.page.record = registro

trust.page.recordedbytes = bytes registrados

trust.page.recordproduct = producto del registro

trust.page.rejectedexit11 = { $tok }, salida 1

trust.page.rejectedexit12 = { $tok }, salida 1

trust.page.releasemanifests = manifiestos de publicación

trust.page.releaserecord = registro de publicación

trust.page.retired = retirada

trust.page.rootfilesha256 = sha256 del archivo de raíz

trust.page.rootkeyids = ids de clave de la raíz

trust.page.rootversion = versión de la raíz

trust.page.seqseqgenesis = { $tok } { $seq } · inicio de la cadena

trust.page.seqseqpreviousversion = { $tok } { $seq } · versión anterior { $version }

trust.page.sha256digestlengthbytes = { $length ->
    [one] { $tok } { $digest } · { $length } byte
    [many] { $tok } { $digest } · { $length } de bytes
   *[other] { $tok } { $digest } · { $length } bytes
}

trust.page.signaturefailstoverify = la firma no se verifica

trust.page.signatureverifies = la firma se verifica

trust.page.signedledgerentry = entrada firmada del libro mayor

trust.page.signedpointer = puntero firmado

trust.page.signedrecorddsseenvelopeinside = registro firmado (contiene un sobre DSSE)

trust.page.signerkeyids = ids de clave firmante

trust.page.signingkey = clave de firma

trust.page.signingkeyset = conjunto de claves de firma

trust.page.signingthreshold = umbral de firma

trust.page.skiptocontent = saltar al contenido

trust.page.software = software

trust.page.softwarepublicationregistersummary = resumen del índice de publicaciones de software

trust.page.softwareregister = índice de software

trust.page.softwaretrustsolstoneapp = software — trust.solstone.app

trust.page.state = { $state }

trust.page.status = estado

trust.page.subject = sujeto

trust.page.targetpath = ruta de destino

trust.page.targetsha256 = sha256 de destino

trust.page.technicalfields = campos técnicos

trust.page.thecommand = el comando

trust.page.thederivedchainledger = el registro derivado de la cadena

trust.page.thejournalsrecords = los registros del diario

trust.page.theregisterataglance = el índice, de un vistazo

trust.page.thesoftwareregister = el índice de software

trust.page.thisisnotastatementaboutanyrecordtherawevi = esto no es una declaración sobre ningún registro. la evidencia en bruto permanece en transparency.solstone.app.

trust.page.thisportalcannotpresentcollidingrecords = este portal no puede presentar registros en colisión

trust.page.thisportalcannotpresentcollidingrecordstrusts = este portal no puede presentar registros en colisión — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = este portal no puede presentar el índice ahora mismo

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = no se pudo construir este registro. no se muestra ningún campo del cuerpo fallido.

trust.page.thresholdofkeycount = { $threshold } de { $key_count }

trust.page.timestamprole = rol de marca de tiempo

trust.page.trustportalhome = inicio del portal de confianza

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = dos registros coinciden en la misma ruta: { $left } { $left_version } y { $right } { $right_version }. no se muestra ninguno.

trust.page.unavailable = no disponible

trust.page.unavailablereason = no disponible { $reason }

trust.page.unavailabletrustsolstoneapp = no disponible — trust.solstone.app

trust.page.v1tiptofirstv2record = del último registro v1 al primero v2

trust.page.valid = válido

trust.page.verify = verificar

trust.page.verifyarecordyourself = verificar un registro por tu cuenta

trust.page.verifythisrecordyourself = verificar este registro por tu cuenta

trust.page.verifytrustsolstoneapp = verificar — trust.solstone.app

trust.page.verifywhatishereyourself = verificar por tu cuenta lo que hay aquí

trust.page.versionversion = versión { $version }

trust.page.viewproduct = ver { $product }

trust.page.wedonthaveapageatthataddress = no tenemos una página en esa dirección

trust.page.whatitmeans = qué significa

trust.page.whatthisdoesnotprove = qué no demuestra esto

trust.page.whatthisproves = qué demuestra esto

trust.page.whycoverageisstatednotimplied = por qué la cobertura se declara, no se deja implícita

trust.page.windows = windows

trust.picker.browser = idioma del navegador

trust.picker.current = idioma: { $language }

trust.picker.label = idioma

trust.product.recordunavailable = no se pudo revisar el registro de { $version } ({ $reason }). por eso aquí no se muestra nada de lo que afirma.

trust.product.summaryempty = este índice no guarda registros firmados de { $product }.

trust.product.summaryfailed = no se pudo construir ningún registro de { $product } a partir de este índice.

trust.product.summaryjournalcount = { $count ->
    [one] este índice contiene { $count } registro firmado de la publicación del diario de solstone, versión { $version }, publicada el { $date }.
    [many] este índice contiene { $count } de registros firmados de las publicaciones del diario de solstone. el más reciente corresponde a la versión { $version }, publicada el { $date }.
   *[other] este índice contiene { $count } registros firmados de las publicaciones del diario de solstone. el más reciente corresponde a la versión { $version }, publicada el { $date }.
}

trust.product.summarynov1v2unchecked = no hay ningún registro v1 listado para { $product }; no se pudo revisar el índice v2.

trust.product.summarynovalidv2 = no hay ningún registro v1 listado para { $product }; consulta las entradas v2 abajo.

trust.product.summarytipfailed = no se pudo construir el registro más reciente de { $product } a partir de este índice.

trust.product.summarytipinvalid = el registro de { $product } ({ $version }) no pasó la verificación cuando se construyó esta página. mira el motivo abajo en verificación.

trust.product.summarytipunavailable = no se pudo revisar el registro de { $product } ({ $version }) cuando se construyó esta página. mira el motivo abajo en verificación.

trust.product.summaryv1failed = no se pudo construir un registro v1 de { $product } a partir de este índice.

trust.product.versionsummaryfresh = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. el puntero de vigencia del producto, firmado por separado, es válido hasta el { $valid_until }. el registro y su firma se verificaron cuando se construyó esta página.

trust.product.versionsummaryinvalid = esta entrada de { $product } { $version } no pasó la verificación cuando se construyó esta página. mira el motivo abajo en verificación.

trust.product.versionsummaryunavailable = no se pudo revisar esta entrada de { $product } { $version } cuando se construyó esta página. mira el motivo abajo en verificación.

trust.software.journalplatforms = el registro más reciente del diario, { $version }, nombra archivos para { $platforms }.

trust.verify.accepted = { $tok }

trust.verify.acceptedreleaserecordproductversion = { $tok } { $product } { $version }

trust.verify.advisoriesbody = { $kind ->
     [none] { $sp2 }advisories     none
    *[list] { $sp2 }advisories     { $body }
}

trust.verify.detailline = { $sp2 }detail: { $detail }

trust.verify.evaluatedat = { $sp2 }evaluated at   { $when }

trust.verify.fetchedcountobjects = { $count ->
     [one] { $sp2 }fetched { $count } object(s)
     [many] { $sp2 }fetched { $count } object(s)
    *[other] { $sp2 }fetched { $count } object(s)
}

trust.verify.fetchedcountobjectsbeforerejecting = { $count ->
     [one] { $sp2 }fetched { $count } object(s) before rejecting
     [many] { $sp2 }fetched { $count } object(s) before rejecting
    *[other] { $sp2 }fetched { $count } object(s) before rejecting
}

trust.verify.fingerprintline = { $sp2 }fingerprint    { $fingerprint }

trust.verify.rejectedlinkreason = { $tok } { $link }/{ $reason }

trust.verify.rejectedreason = { $tok } { $reason }

trust.verify.rolefailedreason = { $sp4 }{ $role } failed ({ $reason })

trust.verify.rolestate = { $sp4 }{ $role } { $state }

trust.verify.rolestatevversion = { $sp4 }{ $role } { $state } (v{ $version })

trust.vocab.afiledidnotmatchitssigneddescription = un archivo no coincidió con su descripción firmada

trust.vocab.afiledidnotparse = un archivo no se pudo analizar

trust.vocab.anolderversionwasservedthanonealreadyseen = se sirvió una versión más antigua que una ya vista

trust.vocab.asignaturedidnotcheckout = una firma no pasó la revisión

trust.vocab.asserteduntil = afirmado hasta

trust.vocab.av1objectdidnotmatchthemanifest = un objeto v1 no coincidió con el manifiesto

trust.vocab.couldnotbechecked = no se pudo revisar

trust.vocab.didnotverify = no pasó la verificación

trust.vocab.evidencefreshness = vigencia de la evidencia

trust.vocab.expired = vencido

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = desde la tabla de evidencia en bruto de cualquier publicación, descarga ledger-entry.json, ledger-entry.json.minisig y el archivo de clave anclado nombrado en /keys/. después ejecuta:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = su clave de firma está marcada como comprometida en la política

trust.vocab.method1av1recordwithminisign = método 1: un registro v1, con minisign

trust.vocab.method2thev2registerwithverifyv2 = método 2: el índice v2, con verify-v2

trust.vocab.method3onev2recordwithverifyrelease = método 3: un registro v2, con verify-release

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = todavía no hay registro

trust.vocab.notattempted = no se intentó

trust.vocab.nottimebound = sin límite de tiempo

trust.vocab.oneofitssignedvaliditywindowshadpassed = una de sus ventanas de validez firmadas había pasado

trust.vocab.partoftheregistercouldnotbefetchedorchecked = parte del índice no se pudo obtener o revisar

trust.vocab.paused = en pausa

trust.vocab.publication = publicación

trust.vocab.rebuild = reconstrucción

trust.vocab.register = ▤ índice

trust.vocab.releasetimeline = línea de tiempo de publicaciones

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = guarda el archivo de raíz en bruto enlazado en /keys/ como tuf-root.json, byte por byte; esa copia guardada es tu ancla. antes de usarla, revísala contra el registro de testigos: encuentra la línea sha256 que nombra el signed.version de tu copia y haz coincidir su hash con el sha256 de los bytes de tu copia; haz coincidir los ids de clave que tu copia enumera para su rol root con la línea de id de clave más cercana por encima de esa; después confirma que no aparece una línea de versión más alta, porque el registro de testigos conserva la línea de cada versión anterior mientras el ancla guarda solo una. después ejecuta:

trust.vocab.signaturedidnotverify = la firma no se verificó

trust.vocab.signed = ✓ firmado

trust.vocab.signingkeys = claves de firma

trust.vocab.solpbcsays = ◆ sol pbc dice

trust.vocab.solstoneforlinux = solstone para linux

trust.vocab.solstoneformacos = solstone para macos

trust.vocab.solstonefortmux = solstone para tmux

trust.vocab.solstoneforwindows = solstone para windows

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = el estado guardado del propio verificador no se pudo volver a leer

trust.vocab.thecheckreportedreason = la revisión informó "{ $reason }"

trust.vocab.thejournal = el diario

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = el registro no indica el producto y la versión con los que se publicó

trust.vocab.therootsrolesetupdidnotcheckout = la configuración de roles de la raíz no pasó la revisión

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = la clave de firma no estaba autorizada para este registro

trust.vocab.thev1signingkey = la clave de firma v1

trust.vocab.thev2signingroot = la raíz de firma v2

trust.vocab.thewitnessloglinesforthisroot = las líneas del registro de testigos para esta raíz

trust.vocab.thisisthesignedrecordofproductversionpublish1 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. no es la última entrada de la cadena v1, así que no lleva una ventana de vigencia propia; solo la lleva la última entrada de la cadena. su firma permanece exactamente como se publicó y es verificable hoy.

trust.vocab.thisisthesignedrecordofproductversionpublish2 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. las entradas reemplazadas, como esta, no tienen un plazo de vigencia propio. solo la última entrada de la cadena tiene una declaración de vigencia con su propia firma. la firma de esta entrada sigue tal como se publicó y hoy se puede verificar de forma independiente.

trust.vocab.thisisthesignedrecordofproductversionpublish3 = este es el registro firmado de { $product } { $version }, publicado el { $published_utc }. es la última entrada de la cadena, pero no se pudo revisar su puntero de vigencia, que tiene su propia firma ({ $reason }). eso describe esta revisión, no la firma de la entrada, que sigue tal como se publicó y hoy se puede verificar de forma independiente.

trust.vocab.thispageshowsonefactratherthanfourseparatea = esta página muestra un solo hecho en lugar de cuatro ejes separados: sin registros, no hay ventana de vigencia, nada que verificar y nada que reconstruir.

trust.vocab.thisportalisforallofsolstonenotonlythejour = este portal es para todo solstone, no solo para el diario. los productos se listan aquí a medida que sol pbc publica registros de publicación para ellos, y un producto listado sin registros lo dice.

trust.vocab.v1record = registro v1

trust.vocab.v1releasetimelineclosedchain = línea de tiempo de publicaciones v1 (cadena cerrada)

trust.vocab.v2record = registro v2

trust.vocab.v2registernotchecked = índice v2 sin revisar

trust.vocab.v2releaserecords = registros de publicación v2

trust.vocab.verification = verificación

trust.vocab.verifier = ⟳ verificador

trust.vocab.whattherecordsaysitproves = qué dice el registro que demuestra

trust.vocab.whatthev1recordsdonotprove = qué no demuestran los registros v1

trust.vocab.whatthev1recordsprove = qué demuestran los registros v1

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = con el mismo tuf-root.json anclado, nombra el registro por su id de producto y su versión tal como aparecen en la ruta del registro, software/PRODUCT/VERSION, no por su nombre visible, después ejecuta:

trust.diag.pointerdoesnotmatchtipdetail = the pointer does not name this release: { $detail }

trust.whitepapers.title = informes — trust.solstone.app

trust.whitepapers.heading = informes

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.lead = actualizamos este informe cuando cambia el servicio. las versiones anteriores siguen aquí tal como las publicamos, para que todavía puedas leer la versión que menciona una cita. cada una describe el servicio tal como era en su fecha, y parte de lo que dice ya no es cierto.

trust.whitepapers.readcurrent = leer la versión actual (versión { $version }, PDF)

trust.whitepapers.columnversion = versión

trust.whitepapers.columndescribes = describe el servicio al

trust.whitepapers.columnpublished = publicada el

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.currentversion = { $version } (actual)

trust.whitepapers.footnote = la versión { $version } es la primera versión pública. para revisar una copia, compara su SHA-256 con el que aparece aquí.

trust.whitepapers.homelink = todas las versiones públicas de este informe
