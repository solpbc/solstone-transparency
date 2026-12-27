m74727573742e61626f75742e626f6479 = sol pbc release transparency — { "https://transparency.solstone.app/releases/" }{ "\u000a" }{ "\u000a" }what this surface attests:{ "\u000a" }- what sol pbc released: for each product release, a signed ledger entry{ "\u000a" }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ "\u000a" }  the companion release manifests and install/smoke proof receipts.{ "\u000a" }- that it is immutable: release entries and keys live under create-only,{ "\u000a" }  indefinitely retained object paths; nothing under releases/{ "<product>" }/v/{ "\u000a" }  or releases/keys/ is ever overwritten or deleted.{ "\u000a" }- that history is publicly reconstructible: entries are hash-chained,{ "\u000a" }  signed with the key below, and independently witnessed; anyone can{ "\u000a" }  re-derive and verify the full chain from this surface alone.{ "\u000a" }{ "\u000a" }what this surface does NOT claim:{ "\u000a" }- it does not claim the released binaries provably match their source (no{ "\u000a" }  reproducible-build claim). the guarantee is that any later rewrite of{ "\u000a" }  history is detectable, not that the original attestation is infallible.{ "\u000a" }{ "\u000a" }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ "\u000a" }publishes a successor key cross-signed by its predecessor in the same{ "\u000a" }directory.{ "\u000a" }{ "\u000a" }delivery surfaces (where the attested bytes are actually served):{ "\u000a" }- solstone-journal: { "https://pypi.org/project/solstone-journal/" } (with the{ "\u000a" }  solstone, solstone-core, solstone-journal-cuda, and{ "\u000a" }  solstone-journal-models packages on the same index){ "\u000a" }- solstone-windows: { "https://solstone.app/download/windows" }{ "\u000a" }- solstone-linux: { "https://github.com/solpbc/solstone-linux/releases" }{ "\u000a" }{ "\u000a" }note: "schema" URLs inside ledger entries are version identifiers, not{ "\u000a" }dereferenceable documents.

m74727573742e617869732e6173736572746564756e74696c7768656e = als aktuell ausgewiesen bis { $when }

m74727573742e617869732e64657461696c = Detail

m74727573742e617869732e6672657368756e74696c7768656e = aktuell bis { $when }

m74727573742e617869732e686f7774686973776173636865636b6564 = wie das geprüft wurde

m74727573742e617869732e6974656d = Element

m74727573742e617869732e6b6579 = Schlüssel

m74727573742e617869732e6e6f746573686132353664696765737462797465736c656e677468 = { $i18nCategory ->
    [one] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } Byte
   *[other] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } Bytes
}

m74727573742e617869732e726177 = roh

m74727573742e617869732e7369676e6564 = signiert

m74727573742e617869732e7369676e65647768656e = signiert { $when }

m74727573742e617869732e7374616d70 = abgelaufen { $when }

m74727573742e617869732e7665726966696564 = geprüft

m74727573742e617869732e76657269666965647768656e = geprüft { $when }

m74727573742e6368726f6d652e6261636b746f = zurück zu { $product }

m74727573742e636c61696d732e646f65736e6f7470726f7665 = { $claim }

m74727573742e636c61696d732e646f657370726f7665 = { $claim }

m74727573742e636f70792e616d616e696665737462696e64696e67746865763172656c656173657265636f726473696e746f74686576 = ein Manifest, das die v1-Veröffentlichungsdatensätze in die v2-Signierwurzel bindet, hat die Überprüfung nicht bestanden, als diese Seite erzeugt wurde ({ $reason }); die Prüfung endete dort, und sie ist kein Urteil über irgendeinen v1-Datensatz; die eigene Prüfung jedes Datensatzes steht auf seiner Seite.

m74727573742e636f70792e617265636f72646f6670726f6475637476657273696f6e77617365787065637465646261736973616e6469 = ein Datensatz von { $product } { $version } wurde erwartet ({ $basis }) und ist nicht in diesem Register. das ist eine Lücke im Register, kein Beleg über die Veröffentlichung.

m74727573742e636f70792e617369676e656476616c696469747977696e646f776f6e746869737265676973746572686164706173736564 = ein signiertes Gültigkeitsfenster in diesem Register war am { $date } abgelaufen; Datensätze wurden über dieses Datum hinaus nicht neu geprüft. das ist eine Aussage darüber, wie alt die Angabe von sol pbc ist, nicht über die Signatur irgendeines Datensatzes.

m74727573742e636f70792e6561636870726f6475637462656c6f7773686f7773776865746865726974686173617369676e6564726563 = jedes Produkt unten zeigt, ob es einen signierten Datensatz in diesem Register hat, v1 oder v2, und jeder Datensatz nennt die genauen Dateien, die er abdeckt. Apps, die über App-Stores ausgeliefert werden (iOS, Android), haben keine Artefakt-URL von sol pbc und hier keinen Datensatz; das ist eine Tatsache darüber, wie diese Builds ausgeliefert werden, keine Aussage über sie. ein Produkt, das nicht aufgeführt ist, oder eine Version ohne Datensatz, ist kein Beleg dafür, dass nichts veröffentlicht wurde. es heißt, dass dieses Register keinen Datensatz dafür hat.

m74727573742e636f70792e65766572797265636f72646f6e746869737369746569737369676e6564616e64796f7563616e63686563 = jeder Datensatz auf dieser Website ist signiert, und du kannst diese Signatur selbst prüfen, mit dem öffentlichen Schlüssel, den wir daneben veröffentlichen. eine gültige Signatur sagt dir, dass der Datensatz seit unserer Signatur nicht verändert wurde; sie sagt dir nichts darüber, ob die Software selbst sicher ist oder sich so verhält, wie beschrieben.

m74727573742e636f70792e6e65776573747265636f7264656472656c6561736576657273696f6e7369676e656464617465 = neueste verzeichnete Veröffentlichung { $version } (signiert { $date })

m74727573742e636f70792e6e6f6e657075626c6973686564796574 = noch nichts veröffentlicht

m74727573742e636f70792e7075626c69636174696f6e746f746869737265676973746572697370617573656472696768746e6f776279 = die Veröffentlichung in dieses Register ist gerade pausiert, durch eine bewusste Entscheidung, nicht wegen eines Vorfalls oder eines Ausfalls. sol pbc hält neue signierte Datensätze zurück, bis wir eine abgestimmte Veröffentlichung auf allen solstone-Oberflächen ausliefern, und dann prüfen wir die Veröffentlichung neu. jeder Datensatz, der hier schon veröffentlicht ist, bleibt veröffentlicht, unverändert und genau so überprüfbar, wie er ist.

m74727573742e636f70792e7075626c697368696e677265636f726473 = Datensätze werden veröffentlicht

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746831 = sol pbc hat seine v2-Signierwurzel angelegt und die v1-Veröffentlichungsdatensätze darin gebunden. darunter ist noch kein Veröffentlichungsdatensatz veröffentlicht. jeder v1-Datensatz bleibt veröffentlicht, unverändert und mit dem v1-Schlüssel genau so überprüfbar, wie er ist.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746832 = sol pbc hat seine v2-Signierwurzel angelegt und die v1-Veröffentlichungsdatensätze von { $products } darin gebunden; die übrigen v1-Veröffentlichungsdatensätze sind noch nicht gebunden. darunter ist noch kein Veröffentlichungsdatensatz veröffentlicht. jeder v1-Datensatz bleibt veröffentlicht, unverändert und mit dem v1-Schlüssel genau so überprüfbar, wie er ist.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f7465766572797631726563 = sol pbc hat seine v2-Signierwurzel angelegt. jeder v1-Datensatz bleibt veröffentlicht, unverändert und mit dem v1-Schlüssel genau so überprüfbar, wie er ist.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f746e6f72656c6561736572 = sol pbc hat seine v2-Signierwurzel angelegt. darunter ist noch kein Veröffentlichungsdatensatz veröffentlicht. jeder v1-Datensatz bleibt veröffentlicht, unverändert und mit dem v1-Schlüssel genau so überprüfbar, wie er ist.

m74727573742e636f70792e736f6c7062636861737075626c69736865647369676e65647265636f726473666f72736f6d656f66697473 = sol pbc hat signierte Datensätze für einen Teil seiner Software veröffentlicht, nicht unbedingt für die ganze.

m74727573742e636f70792e736f6c7062637075626c697368657372656c656173657265636f726473756e64657269747376327369676e69 = sol pbc veröffentlicht Veröffentlichungsdatensätze unter seiner v2-Signierwurzel. der erste ist { $product } { $version }. die Software-Seite nennt, welche Produkte hier Datensätze haben.

m74727573742e636f70792e736f6c73746f6e65666f726c696e7578616e64736f6c73746f6e65666f7277696e646f777361726573657061 = solstone für Linux und solstone für Windows sind vom Journal getrennt; was dieses Register für sie zeigt, gilt nur für diese Apps.

m74727573742e636f70792e736f6c73746f6e6569736174726164656d61726b6f66736f6c706263 = solstone ist eine Marke von sol pbc.

m74727573742e636f70792e746861746f7572726567697374657263757272656e746c796861736e6f7369676e65647265636f7264666f72 = dass unser Register gerade keinen signierten Datensatz für eine Windows-Veröffentlichung hat.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468657365657861637461727469 = dass sol pbc einen Datensatz signiert hat, der genau diese Artefakte, ihre Digests und ihr Veröffentlichungsdatum nennt, und dass jeder Eintrag richtig mit dem vorherigen in der Kette verknüpft ist.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468697372656c65617365736578 = dass sol pbc einen Datensatz signiert hat, der genau die Artefakte dieser Veröffentlichung, ihre Digests und das Veröffentlichungsdatum nennt.

m74727573742e636f70792e74686174736f6c706263737369676e696e676b65796174746573746564746865736565786163746172746966 = dass der Signierschlüssel von sol pbc zum genannten Zeitpunkt genau diese Artefakte bezeugt hat, die der Datensatz mit Name, Größe und Hash aufführt, und dass dieser Eintrag richtig mit dem vorherigen in der Kette verknüpft ist.

m74727573742e636f70792e74686174736f6c73746f6e656861736e657665726265656e72656c6561736564666f7277696e646f7773 = dass solstone nie für Windows veröffentlicht wurde.

m74727573742e636f70792e746861747468657365617265616c6c7468656a6f75726e616c76657273696f6e737765766572656c65617365 = dass das alle Journal-Versionen sind, die wir veröffentlicht haben, oder dass die verzeichnete Version die ist, die du gerade ausführst.

m74727573742e636f70792e74686174746865736f75726365636f64657765706f696e74746f70726f6475636564746865736565786163 = dass der Quelltext, auf den wir verweisen, genau diese Bytes erzeugt hat (das ist eine Behauptung eines reproduzierbaren Builds, die wir nicht aufstellen), oder dass dies die Version ist, die gerade installiert oder zum Herunterladen verfügbar ist.

m74727573742e636f70792e746861747468697369737468656f6e6c796c696e757872656c65617365776576656d6164656f72746861 = dass das die einzige Linux-Veröffentlichung ist, die wir gemacht haben, oder dass es das ist, was du gerade ausführst.

m74727573742e636f70792e746865636f6d6d616e6465786974656432626563617573656974636f756c646e7472656164697473696e70 = der Befehl endete mit 2, weil seine Eingaben nicht gelesen werden konnten, meist die angeheftete Root-Datei; die Prüfung fand nicht statt, was etwas anderes ist als eine fehlgeschlagene Prüfung und kein Beleg über den Datensatz ist.

m74727573742e636f70792e746865636f6d6d616e64657869746564326265636175736574686570696e6e6564726f6f74636f756c646e74 = der Befehl endete mit 2, weil die angeheftete Root nicht gelesen werden konnte; die Prüfung fand nicht statt, was etwas anderes ist als eine fehlgeschlagene Prüfung und kein Beleg über das Register ist.

m74727573742e636f70792e746865636f6d6d616e647072696e7465646163636570746564616e6465786974656430746865726567697374 = der Befehl gab { "ACCEPTED" } aus und endete mit 0: das von dir abgerufene Register stimmt mit dem überein, was die von deiner angehefteten Root autorisierten Schlüssel signiert haben, die Bytes jedes Datensatzes passen zu ihrer signierten Beschreibung, und zum Zeitpunkt der Ausführung war kein signiertes Gültigkeitsfenster abgelaufen.

m74727573742e636f70792e746865636f6d6d616e647072696e746564616363657074656472656c656173657265636f7264616e6465786974 = der Befehl gab { "accepted release record" } aus und endete mit 0: der Datensatz wurde über deine angeheftete Root überprüft, seine Signatur anhand eines autorisierten Schlüssels geprüft, und jede darin genannte Datei wurde abgerufen und stimmte mit der verzeichneten Länge sowie { "sha256" } überein.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746531 = der Befehl gab { "REJECTED" } mit einer Begründung aus und endete mit 1; lies die Begründung. "{ "expired" }" bedeutet, dass eines der signierten Gültigkeitsfenster von sol pbc abgelaufen ist (eine Tatsache über die Aussage von sol pbc, nicht über die Signatur eines Datensatzes). "{ "unavailable" }" oder "{ "retrieval-failed" }" bedeutet, dass ein Objekt nicht abgerufen werden konnte und die Prüfung nicht abgeschlossen wurde. "{ "trust-store-corrupt" }" verweist auf eine Datei auf deinem Rechner, nicht auf das Register; "{ "malformed" }" bedeutet, dass eine Datei nicht gelesen oder nicht geparst werden konnte; die Detailzeile nennt das Feld, nicht immer die Datei, prüfe beim ersten Lauf also zuerst die von dir gespeicherte Root-Datei. jede andere Begründung bedeutet, dass das, was { "transparency.solstone.app" } ausgeliefert hat, nicht stimmte.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746532 = der Befehl gab { "rejected:" } mit einer Begründung aus und endete mit 1; lies die Begründung. { "invalid-coordinate" } bedeutet, dass die eingegebene Produkt-ID oder Version kein gültiger Name ist; { "record-missing" } bedeutet, dass unter dieser Produkt-ID und Version kein Datensatz existiert, was eine Lücke im Register ist und kein Beleg über eine Veröffentlichung. eine Begründung zum Trust-Store verweist auf eine Datei auf deinem Rechner. eine Begründung zu einem Abruf bedeutet, dass eine Datei nicht geholt werden konnte und die Prüfung nicht abgeschlossen wurde. { "expired" } hat dieselbe Bedeutung wie bei Methode 2. jede andere Begründung bei diesem unveränderten Befehl bedeutet, dass das Register, der Datensatz oder eine darin genannte Datei bei der Auslieferung an dich nicht stimmte.

m74727573742e636f70792e746865646973747269627574656466696c65737468656d73656c7665736172656e74686f737465646f6e746869 = die verteilten Dateien selbst werden auf dieser Belegoberfläche nicht gehostet. ihre Namen und Digests stehen im signierten Datensatz oben. überprüfe sie, indem du den Hash deiner Datei berechnest und ihn mit dem Digest hier vergleichst, nicht indem du einem Link folgst.

m74727573742e636f70792e74686570726f647563747362656c6f776172657468656f6e6573776576657075626c697368656461746c65 = die Produkte unten sind die, für die wir mindestens einen signierten Datensatz veröffentlicht haben. ein Produkt, das nicht aufgeführt ist, oder eine Lücke zwischen zwei verzeichneten Versionen eines Produkts, das aufgeführt ist, ist kein Beleg dafür, dass nichts veröffentlicht wurde. es heißt, dass unser Register keinen Datensatz dafür hat, und das ist eine Tatsache über unser Register, nicht darüber, was wir ausgeliefert haben.

m74727573742e636f70792e7468657265617265746872656577617973746f636865636b7768617469736865726576317265636f7264 = es gibt drei Wege, das hier zu prüfen. v1-Datensätze werden mit minisign und dem v1-Schlüssel geprüft; das v2-Register wird im Ganzen mit verify-v2 anhand der angehefteten v2-Root geprüft; ein v2-Datensatz wird mit verify-release geprüft. verify-release öffnet dabei auch die eigene Signatur des Datensatzes und holt die Dateien, die er nennt. die Seite jedes Datensatzes sagt, zu welcher Kette er gehört.

m74727573742e636f70792e7468657265636f7264666f7276657273696f6e6469646e6f74766572696679726561736f6e736f6e6f7468 = der Datensatz für { $version } hat die Überprüfung nicht bestanden ({ $reason }), also wird hier nichts gezeigt, was er behauptet.

m74727573742e636f70792e7468657265636f7264737461746573776861746974646f6573616e64646f65736e6f7470726f7665626f = der Datensatz sagt, was er beweist und was er nicht beweist; beide Listen unten werden wortwörtlich aus dem signierten Datensatz wiedergegeben.

m74727573742e636f70792e74686572656769737465726d6f76657366726f6d746865763174697070726576746f7468656669727374 = das Register geht vom letzten v1-Datensatz, { $prev }, zum ersten v2-Datensatz, { $next }. Versionen zwischen den beiden haben hier keinen Datensatz; das ist eine Tatsache über dieses Register, nicht darüber, was veröffentlicht wurde.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f727468617476657273696f6e7468617469736e74657669 = für diese Version gibt es hier keinen Datensatz. das ist kein Beleg dafür, dass sie nicht veröffentlicht wurde, nur dass unser Register keinen signierten Eintrag dafür hat.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f7276657273696f6e746865636861696e72756e7366726f = für { $version } gibt es hier keinen Datensatz; die Kette läuft von { $prev } nach { $next } ohne { $version }, und eine Lücke in diesem Register ist kein Beleg dafür, dass { $version } nie veröffentlicht wurde.

m74727573742e636f70792e7468657265736e6f7468696e6761747468697361646472657373686561646261636b746f74686574727573 = an dieser Adresse ist nichts. geh zurück zum Start des Trust-Portals, oder suche im Software-Register nach einem bestimmten Produkt.

m74727573742e636f70792e74686573656c696e65736172657075626c697368656461746d6f72657468616e6f6e656c6f636174696f6e = diese Zeilen sind an mehr als einem Ort veröffentlicht, den sol pbc kontrolliert, unten aufgeführt; sie sind eine Gegenprüfung für eine Root, die du schon angeheftet hast, nicht selbst eine Vertrauenswurzel. im Zeugenprotokoll fügt jede Root-Version eine sha256-Zeile hinzu, und die Schlüssel-ID-Zeile deckt jede sha256-Zeile darunter ab und erscheint nur wieder, wenn sich der Schlüsselsatz ändert.

m74727573742e636f70792e7468657369676e6174757265636865636b736f75747468697365786163747265636f72646d61746368657377 = die Signatur stimmt. genau dieser Datensatz entspricht dem, was wir signiert haben, und wurde nicht verändert.

m74727573742e636f70792e7468657369676e6174757265646f65736e74636865636b6f7574646f6e74747275737474686973636f7079 = die Signatur stimmt nicht. vertraue dieser Kopie nicht, und sag uns, wie du sie bekommen hast.

m74727573742e636f70792e7468657631636861696e6f6670726f64756374636c6f736564617476657273696f6e6974697368697374 = die v1-Kette von { $product } wurde bei { $version } geschlossen. sie ist Historie, weiter signiert und mit dem v1-Schlüssel weiter überprüfbar; nichts darin wurde neu signiert oder verschoben.

m74727573742e636f70792e7468657631636861696e7265636f726465646e6f72656c656173656f66736f6c73746f6e65666f7277696e = die v1-Kette hat keine Veröffentlichung von solstone für Windows verzeichnet und ist geschlossen, also wird sie nie eine verzeichnen. ein Datensatz von solstone für Windows erscheint unter der v2-Signierwurzel, und diese Seite zeigt ihn dann.

m74727573742e636f70792e746865763172656c656173657265636f726473636f756e746f626a65637473617265626f756e64696e746f = { $i18nCategory ->
    [one] die v1-Veröffentlichungsdatensätze ({ NUMBER($count, useGrouping: 0) } Objekt) sind durch signierte Manifeste in die v2-Signierwurzel gebunden, und jedes davon stimmte, als diese Seite erzeugt wurde.
   *[other] die v1-Veröffentlichungsdatensätze ({ NUMBER($count, useGrouping: 0) } Objekte) sind durch signierte Manifeste in die v2-Signierwurzel gebunden, und jedes davon stimmte, als diese Seite erzeugt wurde.
}

m74727573742e636f70792e746865763172656c656173657265636f7264736f6670726f6475637473636f756e746f626a65637473617265 = { $i18nCategory ->
    [one] die v1-Veröffentlichungsdatensätze von { $products } ({ NUMBER($count, useGrouping: 0) } Objekt) sind durch signierte Manifeste, die stimmten, als diese Seite erzeugt wurde, in die v2-Signierwurzel gebunden; die übrigen v1-Veröffentlichungsdatensätze sind noch nicht gebunden.
   *[other] die v1-Veröffentlichungsdatensätze von { $products } ({ NUMBER($count, useGrouping: 0) } Objekte) sind durch signierte Manifeste, die stimmten, als diese Seite erzeugt wurde, in die v2-Signierwurzel gebunden; die übrigen v1-Veröffentlichungsdatensätze sind noch nicht gebunden.
}

m74727573742e636f70792e746865763272656769737465726469646e6f747665726966797768656e74686973706167657761736275 = das v2-Register hat die Überprüfung beim Erzeugen dieser Seite nicht bestanden ({ $reason }). deshalb wird hier nichts daraus angezeigt. das betrifft diese Überprüfung und sagt nichts über einen einzelnen Datensatz aus.

m74727573742e636f70792e7468697366696c656465736372696265737468657631636861696e696e7468657631636861696e736f77 = diese Datei beschreibt die v1-Kette, in den eigenen Worten der v1-Kette, und wird genau so gezeigt, wie sie veröffentlicht wurde.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = das ist der signierte Datensatz von { $product } { $version }, veröffentlicht { $published_utc }. der getrennt signierte Aktualitätszeiger des Produkts war gültig bis { $valid_until }; dieses Fenster ist seitdem abgelaufen, und die v1-Kette, zu der dieser Datensatz gehört, ist geschlossen, also erneuert ihn kein neuerer v1-Zeiger. der Datensatz und seine Signatur bleiben genau so wie veröffentlicht und lassen sich heute noch überprüfen.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = das ist der signierte Datensatz von { $product } { $version }, veröffentlicht { $published_utc }. der getrennt signierte Aktualitätszeiger des Produkts war gültig bis { $valid_until }; dieses Fenster ist seitdem abgelaufen, was unsere Veröffentlichungspause widerspiegelt, nicht ein Problem des Datensatzes selbst. der Datensatz und seine Signatur bleiben genau so wie veröffentlicht und lassen sich heute noch überprüfen.

m74727573742e636f70792e746869736973746865763272656c656173657265636f72646f6670726f6475637476657273696f6e736967 = das ist der v2-Veröffentlichungsdatensatz von { $product } { $version }, signiert { $issued_at }. er nennt genau die endgültigen Bytes, die sol pbc als diese Veröffentlichung verzeichnet hat: url, Länge und { "sha256" } jeder Datei. die Aktualität des Registers wird bis { $asserted_until } zugesichert.

m74727573742e636f70792e746869736b6579766572696669657365766572797369676e65647265636f72647075626c6973686564696e74 = dieser Schlüssel überprüft jeden signierten Datensatz, der in diesem Register veröffentlicht ist.

m74727573742e636f70792e746869736b657976657269666965737468657631636861696e6f6e6c7969747369676e736e6f7468696e67 = dieser Schlüssel überprüft nur die v1-Kette; er signiert nichts Neues.

m74727573742e636f70792e7468697370616765697361626f757470726f64756374746865736f6c73746f6e656170707468656a6f7572 = diese Seite handelt von { $product }, der solstone-App. das Journal ist ein eigenes Produkt, mit eigenen Datensätzen.

m74727573742e636f70792e746869737265676973746572616c736f686f6c64737265636f726473666f7270726f64756374737468697370 = dieses Register enthält auch Datensätze für { $products }; dieses Portal hat noch keine Seite für sie, also verlinkt es stattdessen die rohen Datensätze.

m74727573742e636f70792e7468697372656769737465726861736e6f7369676e65647265636f726473666f726177696e646f77737265 = dieses Register hat keine signierten Datensätze für eine Windows-Veröffentlichung. das ist eine Tatsache darüber, was wir in diesem Register veröffentlicht haben, keine Behauptung darüber, ob solstone auf Windows läuft. null Datensätze hier heißt, dass wir noch keinen verzeichnet haben, nicht dass keiner zum Verzeichnen existiert.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747631 = dieses Register enthält einen v2-Veröffentlichungsdatensatz von { $product } { $version }, signiert { $issued_at }.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747632 = dieses Register enthält einen v2-Veröffentlichungsdatensatz von { $product } { $version }, signiert { $issued_at }. der v1-Verlauf von { $product } bleibt unten, unverändert und mit dem v1-Schlüssel weiter überprüfbar.

m74727573742e636f70792e746869737265676973746572686f6c6473636f756e747369676e65647265636f7264666f72736f6c73746f6e65 = { $i18nCategory ->
    [one] dieses Register enthält { NUMBER($count, useGrouping: 0) } signierten Datensatz für die Linux-Veröffentlichung von solstone, Version { $version }, veröffentlicht { $date }.
   *[other] dieses Register enthält { NUMBER($count, useGrouping: 0) } signierte Datensätze für die Linux-Veröffentlichungen von solstone, zuletzt Version { $version }, veröffentlicht { $date }.
}

m74727573742e636f70792e746869737265676973746572686f6c64736e6f7369676e65647265636f726473666f72736f6c73746f6e6573 = dieses Register enthält keine signierten Datensätze für die Windows-Veröffentlichung von solstone.

m74727573742e636f70792e7472757374736f6c73746f6e6561707069737768657265736f6c7062636578706c61696e73696e706c6169 = trust.solstone.app ist der Ort, an dem sol pbc in einfacher Sprache erklärt, was wir über unsere eigene Software veröffentlicht haben. die eigentlichen signierten Datensätze liegen auf transparency.solstone.app; diese Website geht sie durch und verlinkt direkt zurück auf die Originale. wenn hier jemals etwas einem Datensatz auf transparency.solstone.app widerspricht, gilt dieser Datensatz.

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e6e6f76327265636f7264696e7468697372656769 = v1-Kette geschlossen bei { $version } · kein v2-Datensatz in diesem Register

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e763272656769737465726e6f74636865636b6564 = v1-Kette geschlossen bei { $version } · v2-Register nicht geprüft

m74727573742e636f70792e76316f6e6c796e6f6e65777369676e617475726573 = nur v1, keine neuen Signaturen

m74727573742e636f70792e76327265636f726473617265636f7665726564627976657269667976327768696368636865636b73746865 = v2-Datensätze deckt verify-v2 ab. verify-v2 prüft das ganze Register anhand einer angehefteten Kopie der v2-Signierwurzel von sol pbc. eine bestandene Prüfung sagt dir, dass das Register, das du geholt hast, dem entspricht, was die Schlüssel signiert haben, die deine angeheftete Root erlaubt, dass die Bytes jedes Datensatzes zu seiner signierten Beschreibung passen und dass keines der signierten Gültigkeitsfenster von sol pbc abgelaufen war, als du sie ausgeführt hast. verify-v2 öffnet nicht die eigene Signatur eines Datensatzes; das ist Methode 3 unten. es sagt dir nicht, dass die Root, die du angeheftet hast, die richtige ist; das vergleichst du selbst mit den Zeilen des Zeugenprotokolls, aufgeführt auf der Schlüssel-Seite. und es spricht nur über das Register, nicht über die Software, die die Datensätze nennen.

m74727573742e636f70792e76657269667972656c65617365636865636b736f6e6576327265636f7264697477616c6b7366726f6d796f = verify-release prüft einen v2-Datensatz. der Weg führt von deiner angehefteten Root durch das Register zum Datensatz, die eigene Signatur des Datensatzes wird anhand der Signierschlüssel geprüft, die das Register erlaubt, und dann wird jede Datei, die der Datensatz nennt, von ihrer verzeichneten url geholt und die empfangenen Bytes werden mit der verzeichneten Länge und sha256 verglichen. eine bestandene Prüfung sagt dir, dass diese Dateien, so wie sie dir in dem Moment ausgeliefert werden, die Bytes sind, die sol pbc als diese Veröffentlichung verzeichnet hat. die Prüfung sagt dir nicht, dass die Software sicher ist, und auch nicht, dass ein Build, den du schon hast, diese Bytes sind; vergleiche die sha256 deiner eigenen Kopie selbst mit der des Datensatzes.

m74727573742e636f70792e7765636f756c646e74636f6d706c657465746865636865636b757375616c6c79616e6574776f726b6f7261 = die Prüfung konnte nicht abgeschlossen werden, meist ein Netz- oder Verfügbarkeitsproblem bei uns; das ist etwas anderes als eine fehlgeschlagene Prüfung und kein Beleg dafür, dass der Datensatz falsch ist.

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

m74727573742e646961672e6f70657261746f726465636973696f6e32303236303831323138 = Betreiberentscheidung, 2026-08-12/18

m74727573742e646961672e6f70657261746f726465636973696f6e323032363038313231387075626c69636174696f6e697364656c6962 = Betreiberentscheidung, 2026-08-12/18: die Veröffentlichung ist bewusst pausiert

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
    [one] { NUMBER($count, useGrouping: 0) } genauer Link unten
   *[other] { NUMBER($count, useGrouping: 0) } genaue Links unten
}

m74727573742e686f6d652e7265676973746572726f77_v656d707479 = Veröffentlichung pausiert · keine Datensätze in diesem Register

m74727573742e686f6d652e7265676973746572726f77_v6861737265636f7264 = Veröffentlichung pausiert · zuletzt verzeichnete Veröffentlichung { $version } (veröffentlicht { $date })

m74727573742e686f6d652e7665726966796c656164_v7631 = so überprüfst du einen Datensatz selbst

m74727573742e686f6d652e7665726966796c656164_v7632 = so überprüfst du selbst, was hier steht

m74727573742e6b6579732e6c696e6b6c6162656c_v7631 = der öffentliche Schlüssel

m74727573742e6b6579732e6c696e6b6c6162656c_v7632 = die Signierschlüssel

m74727573742e6b6579732e6e616d65646173657870656374656461746275696c6474696d65 = beim Build so benannt wie erwartet

m74727573742e6b6579732e726f6f74696e74726f = { $i18nCategory ->
    [one] das ist die v2-Signierwurzel von sol pbc, Version { $root_version }: eine Schlüssel-ID, die allein signiert. sie wird jährlich erneuert, und jede frühere Zeile des Zeugenprotokolls bleibt veröffentlicht, wenn das geschieht.
   *[other] das ist die v2-Signierwurzel von sol pbc, Version { $root_version }: { NUMBER($key_count, useGrouping: 0) } Schlüssel-IDs, von denen { NUMBER($threshold, useGrouping: 0) } signieren müssen. sie wird jährlich erneuert, und jede frühere Zeile des Zeugenprotokolls bleibt veröffentlicht, wenn das geschieht.
}

m74727573742e6b6579732e74686570696e6e6564726f6f74696e7468657075626c696376657269666965727265706f7369746f7279 = die angeheftete Root im öffentlichen Prüfer-Repository

m74727573742e6b6579732e7468657769746e6573736c6f676f6e736f6c7062636f7267 = das Zeugenprotokoll auf solpbc.org

m74727573742e706167652e61626f7574746869737265676973746572 = über dieses Register

m74727573742e706167652e61626f75747468697372656769737465727472757374736f6c73746f6e65617070 = über dieses Register — trust.solstone.app

m74727573742e706167652e61636365707465646578697430 = { "ACCEPTED" }, Exit 0

m74727573742e706167652e616363657074656472656c656173657265636f72646578697430 = { "accepted release record" }, Exit 0

m74727573742e706167652e616374697665 = aktiv

m74727573742e706167652e616c676f726974686d = Algorithmus

m74727573742e706167652e617574686f72697a6174696f6e706f6c696379 = Autorisierungsrichtlinie

m74727573742e706167652e6261636b746f746865736f6674776172657265676973746572 = zurück zum Software-Register

m74727573742e706167652e62726561646372756d62 = Navigationspfad

m74727573742e706167652e6275696c64616e64766572696669636174696f6e7265706f72746964 = Build- und Prüfbericht, { $id }

m74727573742e706167652e636861696e6c656467657264657269766564 = Ketten-Ledger (abgeleitet)

m74727573742e706167652e636861696e706f736974696f6e = Position in der Kette

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e6365 = Appliance für vertrauliche Verarbeitung

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726431363330626634707562 = Datensatz der Appliance für vertrauliche Verarbeitung, 1630bf4: veröffentlicht

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438626438313733707562 = Datensatz der Appliance für vertrauliche Verarbeitung, 8bd8173: veröffentlicht

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438653432393164707562 = Datensatz der Appliance für vertrauliche Verarbeitung, 8e4291d: veröffentlicht

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726439393638633231707562 = Datensatz der Appliance für vertrauliche Verarbeitung, 9968c21: veröffentlicht

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e6777686974657061706572 = confidential processing in solstone: how your journal checks the service before it sends (Sicherheits-Whitepaper, PDF)

m74727573742e706167652e636f756c646e6f7472756e6578697432 = konnte nicht ausgeführt werden, Exit 2

m74727573742e706167652e6375726c6f7266657463686661696c73 = curl oder fetch schlägt fehl

m74727573742e706167652e6465677261646564 = eingeschränkt

m74727573742e706167652e65643235353139 = ed25519

m74727573742e706167652e656e747279736861323536 = sha256 des Eintrags

m74727573742e706167652e656e7472797369676e6174757265 = Signatur des Eintrags

m74727573742e706167652e65787065637465647265636f72646d697373696e67 = erwarteter Datensatz fehlt

m74727573742e706167652e66696e6765727072696e74 = Fingerabdruck

m74727573742e706167652e666f6f746572 = Fußzeile

m74727573742e706167652e66726573686e657373617373657274696f6e = Aktualitätsangabe

m74727573742e706167652e66756c6c7075626c69636b657974657874 = vollständiger Text des öffentlichen Schlüssels

m74727573742e706167652e676f646565706572 = tiefer gehen

m74727573742e706167652e686f6d65 = Start

m74727573742e706167652e696d6d757461626c65656e747279 = unveränderlicher Eintrag

m74727573742e706167652e6973737565646174 = ausgestellt am

m74727573742e706167652e697373756574696d65 = Ausgabezeit

m74727573742e706167652e6b657973 = Schlüssel

m74727573742e706167652e6b6579737472757374736f6c73746f6e65617070 = Schlüssel — trust.solstone.app

m74727573742e706167652e6c6162656c636f756e74 = { $label } (×{ NUMBER($count, useGrouping: 0) })

m74727573742e706167652e6c61746573747265636f72646564 = zuletzt verzeichnet

m74727573742e706167652e6c61746573747265636f7264656472656c65617365 = zuletzt verzeichnete Veröffentlichung

m74727573742e706167652e6c696e7578 = Linux

m74727573742e706167652e6d6163 = Mac

m74727573742e706167652e6d61696e6e617669676174696f6e = Hauptnavigation

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865656e747279 = minisign-Signatur des Eintrags

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865706f696e746572 = minisign-Signatur des Zeigers

m74727573742e706167652e6d697373696e677375626a656374 = fehlender Gegenstand

m74727573742e706167652e6d757461626c656c6174657374706f696e746572 = veränderlicher Zeiger auf das Neueste

m74727573742e706167652e6e616d6573616e64 = { $items }

m74727573742e706167652e6e616d65736974656d = { $head }, { $tail }

m74727573742e706167652e6e616d657370616972 = { $first } und { $last }

m74727573742e706167652e6e617469766570726f6f667265636569707473 = native Prüfbelege

m74727573742e706167652e6e6f65766964656e63656f626a65637461746e616d65 = kein Belegobjekt unter { $name }

m74727573742e706167652e6e6f7075626c69736864617465 = kein Veröffentlichungsdatum

m74727573742e706167652e6e6f7265636f7264 = kein Datensatz

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e = kein Datensatz für diese Version

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e7472757374736f6c73746f6e65617070 = kein Datensatz für diese Version — trust.solstone.app

m74727573742e706167652e6e6f7265636f726473696e746869737265676973746572 = keine Datensätze in diesem Register

m74727573742e706167652e6e6f7265636f7264776173636f6e7374727563746564666f727468697370726f64756374 = für dieses Produkt wurde kein Datensatz aufgebaut

m74727573742e706167652e6e6f74617261776c696e6b = kein Rohlink

m74727573742e706167652e6e6f74636865636b656462656361757365746865746970656e747279697473656c66636f756c646e6f7462 = nicht geprüft, weil der letzte Eintrag selbst nicht aufgebaut werden konnte

m74727573742e706167652e6e6f74666f756e647472757374736f6c73746f6e65617070 = nicht gefunden — trust.solstone.app

m74727573742e706167652e6f7574636f6d65 = Ergebnis

m74727573742e706167652e70696e6e6564726f6f74 = angeheftete Root

m74727573742e706167652e706f696e7465727369676e6174757265 = Zeigersignatur

m74727573742e706167652e706f6c696379736861323536 = sha256 der Richtlinie

m74727573742e706167652e70726f64756374 = Produkt

m74727573742e706167652e70726f6475637473 = Produkte

m74727573742e706167652e70726f647563747472757374736f6c73746f6e65617070 = { $product } — { "trust.solstone.app" }

m74727573742e706167652e70726f6475637476657273696f6e7472757374736f6c73746f6e65617070 = { $product } { $version } — { "trust.solstone.app" }

m74727573742e706167652e72617765766964656e6365 = Rohbelege

m74727573742e706167652e7261776b657966696c65 = rohe Schlüsseldatei

m74727573742e706167652e726177726f6f7466696c65 = rohe Root-Datei

m74727573742e706167652e72656164696e67746865726573756c74 = das Ergebnis lesen

m74727573742e706167652e7265636f7264 = Datensatz

m74727573742e706167652e7265636f726465646279746573 = verzeichnete Bytes

m74727573742e706167652e7265636f726470726f64756374 = Produkt des Datensatzes

m74727573742e706167652e72656a6563746564657869743131 = { "REJECTED" }, Exit 1

m74727573742e706167652e72656a6563746564657869743132 = { "rejected:" }, Exit 1

m74727573742e706167652e72656c656173656d616e696665737473 = Release-Manifeste

m74727573742e706167652e72656c656173657265636f7264 = Veröffentlichungsdatensatz

m74727573742e706167652e72657469726564 = stillgelegt

m74727573742e706167652e726f6f7466696c65736861323536 = sha256 der Root-Datei

m74727573742e706167652e726f6f746b6579696473 = Root-Schlüssel-IDs

m74727573742e706167652e726f6f7476657273696f6e = Root-Version

m74727573742e706167652e73657173657167656e65736973 = { "seq" } { NUMBER($seq, useGrouping: 0) } Genesis

m74727573742e706167652e73657173657170726576696f757376657273696f6e = { "seq" } { NUMBER($seq, useGrouping: 0) } · vorherige Version { $version }

m74727573742e706167652e7368613235366469676573746c656e6774686279746573 = { $i18nCategory ->
    [one] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } Byte
   *[other] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } Bytes
}

m74727573742e706167652e7369676e61747572656661696c73746f766572696679 = Signatur besteht die Überprüfung nicht

m74727573742e706167652e7369676e61747572657665726966696573 = Signatur stimmt

m74727573742e706167652e7369676e65646c6564676572656e747279 = signierter Ledger-Eintrag

m74727573742e706167652e7369676e6564706f696e746572 = signierter Zeiger

m74727573742e706167652e7369676e65647265636f726464737365656e76656c6f7065696e73696465 = signierter Datensatz (DSSE-Umschlag darin)

m74727573742e706167652e7369676e65726b6579696473 = IDs der Signierschlüssel

m74727573742e706167652e7369676e696e676b6579 = Signierschlüssel

m74727573742e706167652e7369676e696e676b6579736574 = Satz der Signierschlüssel

m74727573742e706167652e7369676e696e677468726573686f6c64 = Signierschwelle

m74727573742e706167652e736b6970746f636f6e74656e74 = zum Inhalt springen

m74727573742e706167652e736f667477617265 = Software

m74727573742e706167652e736f6674776172657075626c69636174696f6e726567697374657273756d6d617279 = Zusammenfassung des Registers für Software-Veröffentlichungen

m74727573742e706167652e736f6674776172657265676973746572 = Software-Register

m74727573742e706167652e736f6674776172657472757374736f6c73746f6e65617070 = Software — trust.solstone.app

m74727573742e706167652e7374617465 = { $state }

m74727573742e706167652e737461747573 = Status

m74727573742e706167652e7375626a656374 = Gegenstand

m74727573742e706167652e74617267657470617468 = Zielpfad

m74727573742e706167652e746172676574736861323536 = Ziel-sha256

m74727573742e706167652e746563686e6963616c6669656c6473 = technische Felder

m74727573742e706167652e746865636f6d6d616e64 = der Befehl

m74727573742e706167652e74686564657269766564636861696e6c6564676572 = das abgeleitete Ketten-Ledger

m74727573742e706167652e7468656a6f75726e616c737265636f726473 = die Datensätze des Journals

m74727573742e706167652e7468657265676973746572617461676c616e6365 = das Register im Überblick

m74727573742e706167652e746865736f6674776172657265676973746572 = das Software-Register

m74727573742e706167652e7468697369736e6f746173746174656d656e7461626f7574616e797265636f7264746865726177657669 = das ist keine Aussage über einen Datensatz. die Rohbelege bleiben auf transparency.solstone.app.

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473 = dieses Portal kann kollidierende Datensätze nicht darstellen

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473747275737473 = dieses Portal kann kollidierende Datensätze nicht darstellen — trust.solstone.app

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74746865726567697374657272696768746e6f77 = dieses Portal kann das Register gerade nicht darstellen

m74727573742e706167652e746869737265636f7264636f756c646e6f746265636f6e73747275637465646e6f6669656c647366726f6d = dieser Datensatz ließ sich nicht aufbauen. aus dem fehlgeschlagenen Inhalt wird kein Feld gezeigt.

m74727573742e706167652e7468726573686f6c646f666b6579636f756e74 = { NUMBER($threshold, useGrouping: 0) } von { NUMBER($key_count, useGrouping: 0) }

m74727573742e706167652e74696d657374616d70726f6c65 = Zeitstempel-Rolle

m74727573742e706167652e7472757374706f7274616c686f6d65 = Start des Trust-Portals

m74727573742e706167652e7472757374736f6c73746f6e65617070 = trust.solstone.app

m74727573742e706167652e74776f7265636f7264737265736f6c766564746f74686573616d65726f7574656c6566746c656674766572 = zwei Datensätze haben denselben Pfad: { $left } { $left_version } und { $right } { $right_version }. keiner von beiden wird angezeigt.

m74727573742e706167652e756e617661696c61626c65 = nicht verfügbar

m74727573742e706167652e756e617661696c61626c65726561736f6e = nicht verfügbar { $reason }

m74727573742e706167652e756e617661696c61626c657472757374736f6c73746f6e65617070 = nicht verfügbar — trust.solstone.app

m74727573742e706167652e7631746970746f666972737476327265636f7264 = vom letzten v1- zum ersten v2-Datensatz

m74727573742e706167652e76616c6964 = gültig

m74727573742e706167652e766572696679 = überprüfen

m74727573742e706167652e766572696679617265636f7264796f757273656c66 = einen Datensatz selbst überprüfen

m74727573742e706167652e766572696679746869737265636f7264796f757273656c66 = diesen Datensatz selbst überprüfen

m74727573742e706167652e7665726966797472757374736f6c73746f6e65617070 = überprüfen — trust.solstone.app

m74727573742e706167652e76657269667977686174697368657265796f757273656c66 = das hier selbst überprüfen

m74727573742e706167652e76657273696f6e76657273696f6e = Version { $version }

m74727573742e706167652e7669657770726f64756374 = { $product } anzeigen

m74727573742e706167652e7765646f6e7468617665617061676561747468617461646472657373 = unter dieser Adresse gibt es keine Seite

m74727573742e706167652e7768617469746d65616e73 = was das bedeutet

m74727573742e706167652e7768617474686973646f65736e6f7470726f7665 = was das nicht beweist

m74727573742e706167652e776861747468697370726f766573 = was das beweist

m74727573742e706167652e776879636f76657261676569737374617465646e6f74696d706c696564 = warum das Register ausdrücklich sagt, was es abdeckt

m74727573742e706167652e77696e646f7773 = Windows

m74727573742e7069636b65722e62726f77736572 = Browsersprache

m74727573742e7069636b65722e63757272656e74 = Sprache: { $language }

m74727573742e7069636b65722e6c6162656c = Sprache

m74727573742e70726f647563742e7265636f7264756e617661696c61626c65 = der Datensatz für { $version } konnte nicht geprüft werden ({ $reason }), also wird hier nichts gezeigt, was er behauptet.

m74727573742e70726f647563742e73756d6d617279656d707479 = dieses Register enthält keine signierten Datensätze für { $product }.

m74727573742e70726f647563742e73756d6d6172796661696c6564 = aus diesem Register ließ sich kein Datensatz für { $product } aufbauen.

m74727573742e70726f647563742e73756d6d6172796a6f75726e616c636f756e74 = { $i18nCategory ->
    [one] dieses Register enthält { NUMBER($count, useGrouping: 0) } signierten Datensatz für die Journal-Veröffentlichung von solstone, Version { $version }, veröffentlicht { $date }.
   *[other] dieses Register enthält { NUMBER($count, useGrouping: 0) } signierte Datensätze für die Journal-Veröffentlichungen von solstone, zuletzt Version { $version }, veröffentlicht { $date }.
}

m74727573742e70726f647563742e73756d6d6172796e6f76317632756e636865636b6564 = für { $product } ist kein v1-Datensatz aufgeführt; das v2-Register konnte nicht geprüft werden.

m74727573742e70726f647563742e73756d6d6172796e6f76616c69647632 = für { $product } ist kein v1-Datensatz aufgeführt; siehe die v2-Einträge unten.

m74727573742e70726f647563742e73756d6d6172797469706661696c6564 = der neueste Datensatz für { $product } ließ sich aus diesem Register nicht aufbauen.

m74727573742e70726f647563742e73756d6d617279746970696e76616c6964 = der Datensatz für { $product } ({ $version }) hat die Überprüfung beim Erzeugen dieser Seite nicht bestanden. den Grund findest du unten unter Überprüfung.

m74727573742e70726f647563742e73756d6d617279746970756e617661696c61626c65 = der Datensatz für { $product } ({ $version }) konnte beim Erzeugen dieser Seite nicht geprüft werden. den Grund findest du unten unter Überprüfung.

m74727573742e70726f647563742e73756d6d61727976316661696c6564 = aus diesem Register ließ sich kein v1-Datensatz für { $product } aufbauen.

m74727573742e70726f647563742e76657273696f6e73756d6d6172796672657368 = das ist der signierte Datensatz von { $product } { $version }, veröffentlicht { $published_utc }. der getrennt signierte Aktualitätszeiger des Produkts ist gültig bis { $valid_until }. der Datensatz und seine Signatur wurden beim Erzeugen dieser Seite erfolgreich überprüft.

m74727573742e70726f647563742e76657273696f6e73756d6d617279696e76616c6964 = dieser Eintrag für { $product } { $version } hat die Überprüfung beim Erzeugen dieser Seite nicht bestanden. den Grund findest du unten unter Überprüfung.

m74727573742e70726f647563742e76657273696f6e73756d6d617279756e617661696c61626c65 = dieser Eintrag für { $product } { $version } konnte beim Erzeugen dieser Seite nicht geprüft werden. den Grund findest du unten unter Überprüfung.

m74727573742e736f6674776172652e6a6f75726e616c706c6174666f726d73 = der neueste Datensatz des Journals, { $version }, nennt Dateien für { $platforms }.

m74727573742e7665726966792e6163636570746564 = { "ACCEPTED" }

m74727573742e7665726966792e616363657074656472656c656173657265636f726470726f6475637476657273696f6e = { "accepted release record:" } { $product } { $version }

m74727573742e7665726966792e61647669736f72696573626f6479_v6e6f6e65 = { "  " }advisories     none

m74727573742e7665726966792e61647669736f72696573626f6479_v6c697374 = { "  " }advisories     { $body }

m74727573742e7665726966792e64657461696c6c696e65 = { "  " }detail: { $detail }

m74727573742e7665726966792e6576616c75617465646174 = { "  " }evaluated at   { $when }

m74727573742e7665726966792e66657463686564636f756e746f626a65637473 = { $i18nCategory ->
    [one] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s)
   *[other] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s)
}

m74727573742e7665726966792e66657463686564636f756e746f626a656374736265666f726572656a656374696e67 = { $i18nCategory ->
    [one] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s) before rejecting
   *[other] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s) before rejecting
}

m74727573742e7665726966792e66696e6765727072696e746c696e65 = { "  " }fingerprint    { $fingerprint }

m74727573742e7665726966792e72656a65637465646c696e6b726561736f6e = { "rejected:" } { $link }/{ $reason }

m74727573742e7665726966792e72656a6563746564726561736f6e = { "REJECTED:" } { $reason }

m74727573742e7665726966792e726f6c656661696c6564726561736f6e = { "    " }{ $role } failed ({ $reason })

m74727573742e7665726966792e726f6c657374617465 = { "    " }{ $role } { $state }

m74727573742e7665726966792e726f6c6573746174657676657273696f6e = { "    " }{ $role } { $state } (v{ $version })

m74727573742e766f6361622e6166696c656469646e6f746d617463686974737369676e65646465736372697074696f6e = eine Datei passte nicht zu ihrer signierten Beschreibung

m74727573742e766f6361622e6166696c656469646e6f747061727365 = eine Datei ließ sich nicht parsen

m74727573742e766f6361622e616e6f6c64657276657273696f6e7761737365727665647468616e6f6e65616c72656164797365656e = es wurde eine ältere Version ausgeliefert als eine schon gesehene

m74727573742e766f6361622e617369676e61747572656469646e6f74636865636b6f7574 = eine Signatur stimmte nicht

m74727573742e766f6361622e6173736572746564756e74696c = als aktuell ausgewiesen bis

m74727573742e766f6361622e6176316f626a6563746469646e6f746d617463687468656d616e6966657374 = ein v1-Objekt passte nicht zum Manifest

m74727573742e766f6361622e636f756c646e6f746265636865636b6564 = konnte nicht geprüft werden

m74727573742e766f6361622e6469646e6f74766572696679 = Überprüfung fehlgeschlagen

m74727573742e766f6361622e65766964656e636566726573686e657373 = Aktualität der Belege

m74727573742e766f6361622e65787069726564 = abgelaufen

m74727573742e766f6361622e66726f6d616e7972656c656173657372617765766964656e63657461626c65646f776e6c6f61646c6564676572 = lade aus der Rohbelege-Tabelle einer Veröffentlichung ledger-entry.json, ledger-entry.json.minisig und die angeheftete Schlüsseldatei von /keys/ herunter. führe dann aus:

m74727573742e766f6361622e6974737369676e696e676b657969736d61726b6564636f6d70726f6d69736564696e746865706f6c696379 = sein Signierschlüssel ist in der Richtlinie als kompromittiert markiert

m74727573742e766f6361622e6d6574686f64316176317265636f7264776974686d696e697369676e = Methode 1: ein v1-Datensatz, mit minisign

m74727573742e766f6361622e6d6574686f643274686576327265676973746572776974687665726966797632 = Methode 2: das v2-Register, mit verify-v2

m74727573742e766f6361622e6d6574686f64336f6e6576327265636f72647769746876657269667972656c65617365 = Methode 3: ein v2-Datensatz, mit verify-release

m74727573742e766f6361622e6d696e697369676e766d6c6564676572656e7472796a736f6e7066696c656e616d65786c6564676572656e = { "minisign -Vm ledger-entry.json -p " }{ $filename }{ " -x ledger-entry.json.minisig" }

m74727573742e766f6361622e6e6f7265636f7264796574 = noch kein Datensatz

m74727573742e766f6361622e6e6f74617474656d70746564 = nicht versucht

m74727573742e766f6361622e6e6f7474696d65626f756e64 = nicht zeitlich gebunden

m74727573742e766f6361622e6f6e656f666974737369676e656476616c696469747977696e646f7773686164706173736564 = eines seiner signierten Gültigkeitsfenster war abgelaufen

m74727573742e766f6361622e706172746f667468657265676973746572636f756c646e6f746265666574636865646f72636865636b6564 = ein Teil des Registers ließ sich nicht holen oder prüfen

m74727573742e766f6361622e706175736564 = pausiert

m74727573742e766f6361622e7075626c69636174696f6e = Veröffentlichung

m74727573742e766f6361622e72656275696c64 = Neuaufbau

m74727573742e766f6361622e7265676973746572 = ▤ Register

m74727573742e766f6361622e72656c6561736574696d656c696e65 = Veröffentlichungszeitstrahl

m74727573742e766f6361622e73617665746865726177726f6f7466696c656c696e6b65646f6e6b6579736173747566726f6f746a73 = speichere die rohe Root-Datei, die unter /keys/ verlinkt ist, Byte für Byte als tuf-root.json; diese gespeicherte Kopie ist dein Pin. bevor du sie benutzt, prüfe sie am Zeugenprotokoll: suche die sha256-Zeile, die die signed.version deiner Kopie nennt, und vergleiche ihren Digest mit dem sha256 der Bytes deiner Kopie; vergleiche die Schlüssel-IDs, die deine Kopie für ihre Root-Rolle aufführt, mit der nächsten Schlüssel-ID-Zeile darüber; bestätige dann, dass keine höhere Versionszeile erscheint, weil das Protokoll die Zeile jeder früheren Version aufbewahrt, während der Pin nur eine enthält. führe dann aus:

m74727573742e766f6361622e7369676e61747572656469646e6f74766572696679 = Signatur ließ sich nicht überprüfen

m74727573742e766f6361622e7369676e6564 = ✓ signiert

m74727573742e766f6361622e7369676e696e676b657973 = Signierschlüssel

m74727573742e766f6361622e736f6c70626373617973 = ◆ sol pbc sagt

m74727573742e766f6361622e736f6c73746f6e65666f726c696e7578 = solstone für Linux

m74727573742e766f6361622e736f6c73746f6e65666f726d61636f73 = solstone für macOS

m74727573742e766f6361622e736f6c73746f6e65666f72746d7578 = solstone für tmux

m74727573742e766f6361622e736f6c73746f6e65666f7277696e646f7773 = solstone für Windows

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a31 = { "solstone-transparency verify-release --root tuf-root.json --product PRODUCT --version VERSION --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a32 = { "solstone-transparency verify-release --root tuf-root.json --product " }{ $product }{ " --version " }{ $version }{ " --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e63797665726966797632726f6f74747566726f6f746a736f6e6d = { "solstone-transparency verify-v2 --root tuf-root.json --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e746865636865636b6572736f776e736176656473746174656469646e6f74726561646261636b = der gespeicherte Zustand des Prüfprogramms ließ sich nicht erneut lesen

m74727573742e766f6361622e746865636865636b7265706f72746564726561736f6e = die Prüfung meldete "{ $reason }"

m74727573742e766f6361622e7468656a6f75726e616c = das Journal

m74727573742e766f6361622e7468657265636f7264646f65736e6f746e616d657768617469747761737075626c69736865646173 = der Datensatz nennt nicht, als was er veröffentlicht wurde

m74727573742e766f6361622e746865726f6f7473726f6c6573657475706469646e6f74636865636b6f7574 = die Rollenanordnung der Root stimmte nicht

m74727573742e766f6361622e7468657369676e696e676b65797761736e6f74617574686f72697a6564666f72746869737265636f7264 = der Signierschlüssel war für diesen Datensatz nicht autorisiert

m74727573742e766f6361622e74686576317369676e696e676b6579 = der v1-Signierschlüssel

m74727573742e766f6361622e74686576327369676e696e67726f6f74 = die v2-Signierwurzel

m74727573742e766f6361622e7468657769746e6573736c6f676c696e6573666f7274686973726f6f74 = die Zeilen des Zeugenprotokolls für diese Root

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = das ist der signierte Datensatz von { $product } { $version }, veröffentlicht { $published_utc }. er ist nicht der letzte Eintrag in der v1-Kette, also trägt er kein eigenes Aktualitätsfenster; nur der letzte Eintrag der Kette tut das. seine Signatur bleibt genau so wie veröffentlicht und lässt sich heute überprüfen.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = das ist der signierte Datensatz von { $product } { $version }, veröffentlicht { $published_utc }. abgelöste Einträge wie dieser bekommen kein eigenes Aktualitätsfenster; nur die aktuelle Spitze der Kette trägt eine getrennt signierte Aktualitätszusicherung. die eigene Signatur dieses Eintrags bleibt genau so wie veröffentlicht und lässt sich heute unabhängig überprüfen.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736833 = das ist der signierte Datensatz von { $product } { $version }, veröffentlicht { $published_utc }. das ist die aktuelle Spitze der Kette, aber ihr getrennt signierter Aktualitätszeiger konnte nicht geprüft werden ({ $reason }); das ist eine Aussage über diese Prüfung, nicht über die eigene Signatur des Eintrags, die genau so wie veröffentlicht bleibt und sich heute unabhängig überprüfen lässt.

m74727573742e766f6361622e746869737061676573686f77736f6e65666163747261746865727468616e666f7572736570617261746561 = diese Seite zeigt eine Tatsache statt vier getrennter Achsen: ohne Datensätze gibt es kein Aktualitätsfenster, nichts zu überprüfen und nichts neu aufzubauen.

m74727573742e766f6361622e74686973706f7274616c6973666f72616c6c6f66736f6c73746f6e656e6f746f6e6c797468656a6f7572 = dieses Portal ist für ganz solstone, nicht nur für das Journal. Produkte stehen hier, sobald sol pbc Veröffentlichungsdatensätze für sie veröffentlicht, und ein aufgeführtes Produkt ohne Datensätze sagt das.

m74727573742e766f6361622e76317265636f7264 = v1-Datensatz

m74727573742e766f6361622e763172656c6561736574696d656c696e65636c6f736564636861696e = v1-Veröffentlichungszeitstrahl (geschlossene Kette)

m74727573742e766f6361622e76327265636f7264 = v2-Datensatz

m74727573742e766f6361622e763272656769737465726e6f74636865636b6564 = v2-Register nicht geprüft

m74727573742e766f6361622e763272656c656173657265636f726473 = v2-Veröffentlichungsdatensätze

m74727573742e766f6361622e766572696669636174696f6e = Überprüfung

m74727573742e766f6361622e7665726966696572 = ⟳ Prüfer

m74727573742e766f6361622e776861747468657265636f726473617973697470726f766573 = was der Datensatz nach eigener Aussage beweist

m74727573742e766f6361622e7768617474686576317265636f726473646f6e6f7470726f7665 = was die v1-Datensätze nicht beweisen

m74727573742e766f6361622e7768617474686576317265636f72647370726f7665 = was die v1-Datensätze beweisen

m74727573742e766f6361622e7769746874686573616d6570696e6e6564747566726f6f746a736f6e6e616d657468657265636f726462 = mit derselben angehefteten tuf-root.json benenne den Datensatz nach seiner Produkt-ID und seiner Version, so wie sie im Pfad des Datensatzes stehen, software/PRODUCT/VERSION, nicht nach seinem Anzeigenamen, und führe dann aus:

m74727573742e77686974657061706572732e636f6c756d6e646573637269626573 = beschreibt den Dienst am

m74727573742e77686974657061706572732e636f6c756d6e7075626c6973686564 = veröffentlicht am

m74727573742e77686974657061706572732e636f6c756d6e736861323536 = SHA-256

m74727573742e77686974657061706572732e636f6c756d6e76657273696f6e = Version

m74727573742e77686974657061706572732e63757272656e7476657273696f6e = { $version } (aktuell)

m74727573742e77686974657061706572732e666f6f746e6f7465 = Version { $version } ist die erste öffentliche Version. um eine Kopie zu prüfen, vergleiche ihren SHA-256-Wert mit dem Wert hier.

m74727573742e77686974657061706572732e68656164696e67 = Whitepaper

m74727573742e77686974657061706572732e686f6d656c696e6b = alle öffentlichen Versionen dieses Whitepapers

m74727573742e77686974657061706572732e6c656164 = wir aktualisieren dieses Whitepaper, wenn sich der Dienst ändert. ältere Versionen bleiben hier so stehen, wie wir sie veröffentlicht haben. du kannst also weiterhin die Version lesen, die in einer Quellenangabe genannt wird. jede ältere Version beschreibt den Stand des Dienstes zu ihrem Datum, und manches darin stimmt nicht mehr.

m74727573742e77686974657061706572732e70617065727469746c65 = confidential processing in solstone: how your journal checks the service before it sends

m74727573742e77686974657061706572732e7265616463757272656e74 = die aktuelle Version lesen (Version { $version }, PDF)

m74727573742e77686974657061706572732e7469746c65 = whitepapers · trust.solstone.app

