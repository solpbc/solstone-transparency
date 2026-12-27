m74727573742e61626f75742e626f6479 = sol pbc release transparency — { "https://transparency.solstone.app/releases/" }{ "\u000a" }{ "\u000a" }what this surface attests:{ "\u000a" }- what sol pbc released: for each product release, a signed ledger entry{ "\u000a" }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ "\u000a" }  the companion release manifests and install/smoke proof receipts.{ "\u000a" }- that it is immutable: release entries and keys live under create-only,{ "\u000a" }  indefinitely retained object paths; nothing under releases/{ "<product>" }/v/{ "\u000a" }  or releases/keys/ is ever overwritten or deleted.{ "\u000a" }- that history is publicly reconstructible: entries are hash-chained,{ "\u000a" }  signed with the key below, and independently witnessed; anyone can{ "\u000a" }  re-derive and verify the full chain from this surface alone.{ "\u000a" }{ "\u000a" }what this surface does NOT claim:{ "\u000a" }- it does not claim the released binaries provably match their source (no{ "\u000a" }  reproducible-build claim). the guarantee is that any later rewrite of{ "\u000a" }  history is detectable, not that the original attestation is infallible.{ "\u000a" }{ "\u000a" }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ "\u000a" }publishes a successor key cross-signed by its predecessor in the same{ "\u000a" }directory.{ "\u000a" }{ "\u000a" }delivery surfaces (where the attested bytes are actually served):{ "\u000a" }- solstone-journal: { "https://pypi.org/project/solstone-journal/" } (with the{ "\u000a" }  solstone, solstone-core, solstone-journal-cuda, and{ "\u000a" }  solstone-journal-models packages on the same index){ "\u000a" }- solstone-windows: { "https://solstone.app/download/windows" }{ "\u000a" }- solstone-linux: { "https://github.com/solpbc/solstone-linux/releases" }{ "\u000a" }{ "\u000a" }note: "schema" URLs inside ledger entries are version identifiers, not{ "\u000a" }dereferenceable documents.

m74727573742e617869732e6173736572746564756e74696c7768656e = dichiarato aggiornato fino al { $when }

m74727573742e617869732e64657461696c = dettaglio

m74727573742e617869732e6672657368756e74696c7768656e = aggiornato fino al { $when }

m74727573742e617869732e686f7774686973776173636865636b6564 = come è stato controllato

m74727573742e617869732e6974656d = elemento

m74727573742e617869732e6b6579 = chiave

m74727573742e617869732e6e6f746573686132353664696765737462797465736c656e677468 = { $i18nCategory ->
    [one] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } byte
    [many] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } di byte
   *[other] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } byte
}

m74727573742e617869732e726177 = grezzo

m74727573742e617869732e7369676e6564 = firmato

m74727573742e617869732e7369676e65647768656e = firmato il { $when }

m74727573742e617869732e7374616d70 = scaduto il { $when }

m74727573742e617869732e7665726966696564 = verificato

m74727573742e617869732e76657269666965647768656e = verificato il { $when }

m74727573742e6368726f6d652e6261636b746f = torna a { $product }

m74727573742e636c61696d732e646f65736e6f7470726f7665 = { $claim }

m74727573742e636c61696d732e646f657370726f7665 = { $claim }

m74727573742e636f70792e616d616e696665737462696e64696e67746865763172656c656173657265636f726473696e746f74686576 = un manifest che vincola i registri di versione v1 nella radice v2 non ha superato la verifica quando questa pagina è stata generata ({ $reason }); questo controllo si è fermato lì, e non è un verdetto su nessun registro v1; il controllo di ogni registro è sulla sua pagina.

m74727573742e636f70792e617265636f72646f6670726f6475637476657273696f6e77617365787065637465646261736973616e6469 = un registro di { $product } { $version } era atteso ({ $basis }) e non è in questo albo. è una lacuna nell'albo, non una prova sulla versione.

m74727573742e636f70792e617369676e656476616c696469747977696e646f776f6e746869737265676973746572686164706173736564 = una finestra di validità firmata su questo albo era scaduta entro il { $date }; i registri non sono stati ricontrollati dopo quella data. è un'affermazione su quanto è vecchia l'asserzione di sol pbc, non sulla firma di alcun registro.

m74727573742e636f70792e6561636870726f6475637462656c6f7773686f7773776865746865726974686173617369676e6564726563 = ogni prodotto sotto mostra se ha un registro firmato in questo albo, v1 o v2, e ogni registro elenca i file esatti che copre. le app distribuite tramite store di app (ios, android) non hanno un url di artefatto di sol pbc e non hanno un registro qui; è un fatto su come quelle build vengono consegnate, non un'affermazione su di esse. un prodotto che non è elencato, o una versione senza registro, non è una prova che non sia stato rilasciato niente. vuol dire che questo albo non ne ha un registro.

m74727573742e636f70792e65766572797265636f72646f6e746869737369746569737369676e6564616e64796f7563616e63686563 = ogni registro su questo sito è firmato, e puoi controllare quella firma da te con la chiave pubblica che pubblichiamo accanto a esso. una firma valida ti dice che il registro non è stato alterato da quando l'abbiamo firmato; non ti dice niente sul fatto che il software stesso sia sicuro o si comporti come descritto.

m74727573742e636f70792e6e65776573747265636f7264656472656c6561736576657273696f6e7369676e656464617465 = versione più recente messa a registro { $version } (firmata il { $date })

m74727573742e636f70792e6e6f6e657075626c6973686564796574 = nessun registro pubblicato

m74727573742e636f70792e7075626c69636174696f6e746f746869737265676973746572697370617573656472696768746e6f776279 = la pubblicazione in questo albo è in pausa in questo momento, per una decisione deliberata, non per un incidente o un'interruzione. sol pbc trattiene i nuovi registri firmati finché non distribuiamo una versione coordinata su ogni superficie di solstone, e a quel punto rivaluteremo la pubblicazione. ogni registro già pubblicato qui resta pubblicato, invariato e verificabile esattamente com'è.

m74727573742e636f70792e7075626c697368696e677265636f726473 = pubblicazione dei registri

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746831 = sol pbc ha creato la sua radice di firma v2 e ha vincolato in essa i registri di versione v1. sotto di essa non è ancora stato pubblicato nessun registro di versione. ogni registro v1 resta pubblicato, invariato e verificabile esattamente com'è, con la chiave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746832 = sol pbc ha creato la sua radice di firma v2 e ha vincolato in essa i registri di versione v1 di { $products }; il resto dei registri di versione v1 non è ancora vincolato. sotto di essa non è ancora stato pubblicato nessun registro di versione. ogni registro v1 resta pubblicato, invariato e verificabile esattamente com'è, con la chiave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f7465766572797631726563 = sol pbc ha creato la sua radice di firma v2. ogni registro v1 resta pubblicato, invariato e verificabile esattamente com'è, con la chiave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f746e6f72656c6561736572 = sol pbc ha creato la sua radice di firma v2. sotto di essa non è ancora stato pubblicato nessun registro di versione. ogni registro v1 resta pubblicato, invariato e verificabile esattamente com'è, con la chiave v1.

m74727573742e636f70792e736f6c7062636861737075626c69736865647369676e65647265636f726473666f72736f6d656f66697473 = sol pbc ha pubblicato registri firmati per parte del suo software, non necessariamente per tutto.

m74727573742e636f70792e736f6c7062637075626c697368657372656c656173657265636f726473756e64657269747376327369676e69 = sol pbc pubblica registri di versione sotto la sua radice di firma v2. il primo è { $product } { $version }. la pagina del software elenca quali prodotti hanno registri qui.

m74727573742e636f70792e736f6c73746f6e65666f726c696e7578616e64736f6c73746f6e65666f7277696e646f777361726573657061 = solstone per linux e solstone per windows sono separati dal diario; ciò che questo albo mostra per loro riguarda solo quelle app.

m74727573742e636f70792e736f6c73746f6e6569736174726164656d61726b6f66736f6c706263 = solstone è un marchio di sol pbc.

m74727573742e636f70792e746861746f7572726567697374657263757272656e746c796861736e6f7369676e65647265636f7264666f72 = che il nostro albo non ha attualmente un registro firmato per una versione windows.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468657365657861637461727469 = che sol pbc ha firmato un registro che nomina questi artefatti esatti, i loro hash e la loro data di versione, e che ogni elemento è collegato correttamente a quello precedente nella catena.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468697372656c65617365736578 = che sol pbc ha firmato un registro che nomina gli artefatti esatti di questa versione, gli hash e la data di versione.

m74727573742e636f70792e74686174736f6c706263737369676e696e676b65796174746573746564746865736565786163746172746966 = che la chiave di firma di sol pbc ha attestato questi artefatti esatti, con nome, dimensione e hash nel registro, al momento indicato, e che questo elemento è collegato correttamente a quello precedente nella catena.

m74727573742e636f70792e74686174736f6c73746f6e656861736e657665726265656e72656c6561736564666f7277696e646f7773 = che solstone non è mai stato rilasciato per windows.

m74727573742e636f70792e746861747468657365617265616c6c7468656a6f75726e616c76657273696f6e737765766572656c65617365 = che queste sono tutte le versioni del diario che abbiamo rilasciato, o che la versione messa a registro è quella che stai eseguendo ora.

m74727573742e636f70792e74686174746865736f75726365636f64657765706f696e74746f70726f6475636564746865736565786163 = che il codice sorgente che indichiamo abbia prodotto questi byte esatti (non rivendichiamo una build riproducibile), o che questa sia la versione attualmente installata o disponibile da scaricare.

m74727573742e636f70792e746861747468697369737468656f6e6c796c696e757872656c65617365776576656d6164656f72746861 = che questa è l'unica versione linux che abbiamo fatto, o che è ciò che stai eseguendo ora.

m74727573742e636f70792e746865636f6d6d616e6465786974656432626563617573656974636f756c646e7472656164697473696e70 = il comando è terminato con codice 2 perché non è stato possibile leggerne gli input, il più delle volte il file della radice fissata; il controllo non è avvenuto, il che è diverso da un controllo non riuscito e non è una prova sul registro.

m74727573742e636f70792e746865636f6d6d616e64657869746564326265636175736574686570696e6e6564726f6f74636f756c646e74 = il comando è terminato con codice 2 perché non è stato possibile leggere la radice fissata; il controllo non è avvenuto, il che è diverso da un controllo non riuscito e non è una prova sull'albo.

m74727573742e636f70792e746865636f6d6d616e647072696e7465646163636570746564616e6465786974656430746865726567697374 = il comando ha stampato { "ACCEPTED" } ed è terminato con codice 0: l'albo che hai recuperato corrisponde a ciò che è stato firmato dalle chiavi autorizzate dalla tua radice fissata, i byte di ogni registro corrispondono alla loro descrizione firmata e nessuna finestra di validità firmata era scaduta quando lo hai eseguito.

m74727573742e636f70792e746865636f6d6d616e647072696e746564616363657074656472656c656173657265636f7264616e6465786974 = il comando ha stampato { "accepted release record" } ed è terminato con codice 0: il registro ha superato la verifica attraverso la tua radice fissata, la sua firma è risultata valida rispetto a una chiave autorizzata e ogni file che nomina è stato recuperato e corrispondeva alla lunghezza registrata e allo { "sha256" }.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746531 = il comando ha stampato { "REJECTED" } con un motivo ed è terminato con codice 1; leggi il motivo. "{ "expired" }" significa che una delle finestre di validità firmate di sol pbc è scaduta (un fatto sull'asserzione di sol pbc, non sulla firma di alcun registro). "{ "unavailable" }" o "{ "retrieval-failed" }" significa che non è stato possibile recuperare un oggetto e il controllo non è stato completato. "{ "trust-store-corrupt" }" indica un file sulla tua macchina, non l'albo; "{ "malformed" }" significa che non è stato possibile leggere o interpretare un file; la riga di dettaglio nomina il campo, non sempre il file, quindi alla prima esecuzione controlla per primo il file della radice che hai salvato. qualsiasi altro motivo significa che ciò che { "transparency.solstone.app" } ha servito non ha superato il controllo.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746532 = il comando ha stampato { "rejected:" } con un motivo ed è terminato con codice 1; leggi il motivo. { "invalid-coordinate" } significa che l'id del prodotto o la versione che hai digitato non è un nome valido; { "record-missing" } significa che non esiste nessun registro con quell'id di prodotto e quella versione, il che è una lacuna nell'albo, non una prova su una versione. un motivo legato al trust-store indica un file sulla tua macchina. un motivo legato a un recupero significa che non è stato possibile recuperare un file e il controllo non è stato completato. { "expired" } significa lo stesso che nel metodo 2. qualsiasi altro motivo, con il comando stampato qui, significa che l'albo, il registro o un file che esso nomina non ha superato il controllo per come ti è stato servito.

m74727573742e636f70792e746865646973747269627574656466696c65737468656d73656c7665736172656e74686f737465646f6e746869 = i file distribuiti stessi non sono ospitati su questa superficie di prova. i loro nomi e hash sono dichiarati nel registro firmato sopra. verificali calcolando l'hash del file che hai e confrontandolo con l'hash qui, non seguendo un link.

m74727573742e636f70792e74686570726f647563747362656c6f776172657468656f6e6573776576657075626c697368656461746c65 = i prodotti sotto sono quelli per cui abbiamo pubblicato almeno un registro firmato. un prodotto che non è elencato, o una lacuna tra due versioni messe a registro di un prodotto che lo è, non è una prova che non sia stato rilasciato niente. vuol dire che il nostro albo non ne ha un registro, il che è un fatto sul nostro albo, non su ciò che abbiamo distribuito.

m74727573742e636f70792e7468657265617265746872656577617973746f636865636b7768617469736865726576317265636f7264 = ci sono tre modi per controllare ciò che c'è qui. i registri v1 si controllano con minisign e la chiave v1; l'albo v2 si controlla per intero con verify-v2 contro la radice v2 fissata; un registro v2 si controlla con verify-release, che apre anche la firma propria del registro e recupera i file che esso nomina. la pagina di ogni registro dice a quale catena appartiene.

m74727573742e636f70792e7468657265636f7264666f7276657273696f6e6469646e6f74766572696679726561736f6e736f6e6f7468 = il registro di { $version } non ha superato la verifica ({ $reason }), quindi niente di ciò che esso afferma è mostrato qui.

m74727573742e636f70792e7468657265636f7264737461746573776861746974646f6573616e64646f65736e6f7470726f7665626f = il registro dichiara ciò che prova e ciò che non prova; entrambi gli elenchi sotto sono riportati dal registro firmato, parola per parola.

m74727573742e636f70792e74686572656769737465726d6f76657366726f6d746865763174697070726576746f7468656669727374 = l'albo passa dall'ultimo registro v1, { $prev }, al primo registro v2, { $next }. qui non ci sono registri delle versioni intermedie. questo riguarda l'albo, non ciò che è stato rilasciato.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f727468617476657273696f6e7468617469736e74657669 = qui non c'è un registro per quella versione. non è una prova che non sia stata rilasciata, solo che il nostro albo non ha un elemento firmato per essa.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f7276657273696f6e746865636861696e72756e7366726f = qui non c'è un registro per { $version }; la catena va da { $prev } a { $next } senza di essa, e una lacuna in questo albo non è una prova che { $version } non sia mai stata rilasciata.

m74727573742e636f70792e7468657265736e6f7468696e6761747468697361646472657373686561646261636b746f74686574727573 = a questo indirizzo non c'è niente. torna all'inizio del portale di fiducia, o controlla l'albo del software per un prodotto specifico.

m74727573742e636f70792e74686573656c696e65736172657075626c697368656461746d6f72657468616e6f6e656c6f636174696f6e = queste righe sono pubblicate in più di una posizione che sol pbc controlla, elencate sotto; sono un controllo incrociato per una radice che hai già fissato, e non sono esse stesse una radice di fiducia. nel registro dei testimoni, ogni versione della radice aggiunge una riga sha256, e la riga dell'id di chiave copre ogni riga sha256 sotto di essa, e riappare solo quando cambia l'insieme delle chiavi.

m74727573742e636f70792e7468657369676e6174757265636865636b736f75747468697365786163747265636f72646d61746368657377 = la firma risulta valida. questo registro esatto corrisponde a ciò che abbiamo firmato e non è stato alterato.

m74727573742e636f70792e7468657369676e6174757265646f65736e74636865636b6f7574646f6e74747275737474686973636f7079 = la firma non risulta valida. non fidarti di questa copia, e facci sapere come l'hai ottenuta.

m74727573742e636f70792e7468657631636861696e6f6670726f64756374636c6f736564617476657273696f6e6974697368697374 = la catena v1 di { $product } è chiusa a { $version }. è storia, ancora firmata e ancora verificabile con la chiave v1; niente al suo interno è stato rifirmato o spostato.

m74727573742e636f70792e7468657631636861696e7265636f726465646e6f72656c656173656f66736f6c73746f6e65666f7277696e = la catena v1 non ha messo a registro alcuna versione di solstone per windows ed è chiusa, quindi non ne metterà mai una a registro. ogni registro di solstone per windows apparirà sotto la radice v2 e questa pagina lo mostrerà.

m74727573742e636f70792e746865763172656c656173657265636f726473636f756e746f626a65637473617265626f756e64696e746f = { $i18nCategory ->
    [one] i registri di versione v1 ({ NUMBER($count, useGrouping: 0) } oggetto) sono vincolati nella radice v2 da manifest firmati, e ognuno di essi è risultato valido quando questa pagina è stata generata.
    [many] i registri di versione v1 ({ NUMBER($count, useGrouping: 0) } di oggetti) sono vincolati nella radice v2 da manifest firmati, e ognuno di essi è risultato valido quando questa pagina è stata generata.
   *[other] i registri di versione v1 ({ NUMBER($count, useGrouping: 0) } oggetti) sono vincolati nella radice v2 da manifest firmati, e ognuno di essi è risultato valido quando questa pagina è stata generata.
}

m74727573742e636f70792e746865763172656c656173657265636f7264736f6670726f6475637473636f756e746f626a65637473617265 = { $i18nCategory ->
    [one] i registri di versione v1 di { $products } ({ NUMBER($count, useGrouping: 0) } oggetto) sono vincolati nella radice v2 da manifest firmati che sono risultati validi quando questa pagina è stata generata; il resto dei registri di versione v1 non è ancora vincolato.
    [many] i registri di versione v1 di { $products } ({ NUMBER($count, useGrouping: 0) } di oggetti) sono vincolati nella radice v2 da manifest firmati che sono risultati validi quando questa pagina è stata generata; il resto dei registri di versione v1 non è ancora vincolato.
   *[other] i registri di versione v1 di { $products } ({ NUMBER($count, useGrouping: 0) } oggetti) sono vincolati nella radice v2 da manifest firmati che sono risultati validi quando questa pagina è stata generata; il resto dei registri di versione v1 non è ancora vincolato.
}

m74727573742e636f70792e746865763272656769737465726469646e6f747665726966797768656e74686973706167657761736275 = l'albo v2 non ha superato la verifica quando questa pagina è stata generata ({ $reason }), quindi qui non è mostrato niente di esso. è un'affermazione su questo controllo, non su alcun registro.

m74727573742e636f70792e7468697366696c656465736372696265737468657631636861696e696e7468657631636861696e736f77 = questo file descrive la catena v1, con le parole proprie della catena v1, ed è mostrato esattamente come pubblicato.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = questo è il registro firmato di { $product } { $version }, pubblicato il { $published_utc }. il puntatore di attualità del prodotto, firmato separatamente, era valido fino al { $valid_until }; quella finestra è scaduta da allora, e la catena v1 a cui questo registro appartiene è chiusa, quindi nessun puntatore v1 più recente lo rinnova. il registro e la sua firma restano esattamente come pubblicati e restano verificabili oggi.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = questo è il registro firmato di { $product } { $version }, pubblicato il { $published_utc }. il puntatore di attualità del prodotto, firmato separatamente, era valido fino al { $valid_until }; quella finestra è scaduta da allora, il che riflette la nostra pausa della pubblicazione, non un problema del registro stesso. il registro e la sua firma restano esattamente come pubblicati e restano verificabili oggi.

m74727573742e636f70792e746869736973746865763272656c656173657265636f72646f6670726f6475637476657273696f6e736967 = questo è il registro v2 della versione { $product } { $version }, firmato il { $issued_at }. indica i byte finali esatti che sol pbc ha registrato per questa versione: url, lunghezza e { "sha256" } di ogni file. l'albo è dichiarato aggiornato fino al { $asserted_until }.

m74727573742e636f70792e746869736b6579766572696669657365766572797369676e65647265636f72647075626c6973686564696e74 = questa chiave verifica ogni registro firmato pubblicato in questo albo.

m74727573742e636f70792e746869736b657976657269666965737468657631636861696e6f6e6c7969747369676e736e6f7468696e67 = questa chiave verifica solo la catena v1; non firma niente di nuovo.

m74727573742e636f70792e7468697370616765697361626f757470726f64756374746865736f6c73746f6e656170707468656a6f7572 = questa pagina riguarda { $product }, l'app di solstone. il diario è un prodotto separato, con i suoi registri.

m74727573742e636f70792e746869737265676973746572616c736f686f6c64737265636f726473666f7270726f64756374737468697370 = questo albo contiene anche registri per { $products }; questo portale non ha ancora una pagina per loro, quindi collega invece i registri grezzi.

m74727573742e636f70792e7468697372656769737465726861736e6f7369676e65647265636f726473666f726177696e646f77737265 = questo albo non ha registri firmati per una versione windows. è un fatto su ciò che abbiamo pubblicato in questo albo, non un'affermazione sul fatto che solstone funziona su windows. zero registri qui vuol dire che non ne abbiamo ancora messo uno a registro, non che non ne esista uno da mettere a registro.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747631 = questo albo contiene un registro di versione v2 di { $product } { $version }, firmato il { $issued_at }.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747632 = questo albo contiene un registro di versione v2 di { $product } { $version }, firmato il { $issued_at }. la cronologia v1 di { $product } resta sotto, invariata e ancora verificabile con la chiave v1.

m74727573742e636f70792e746869737265676973746572686f6c6473636f756e747369676e65647265636f7264666f72736f6c73746f6e65 = { $i18nCategory ->
    [one] questo albo contiene { NUMBER($count, useGrouping: 0) } registro firmato per la versione linux di solstone, versione { $version }, pubblicata il { $date }.
    [many] questo albo contiene { NUMBER($count, useGrouping: 0) } di registri firmati per le versioni linux di solstone, più recentemente la versione { $version }, pubblicata il { $date }.
   *[other] questo albo contiene { NUMBER($count, useGrouping: 0) } registri firmati per le versioni linux di solstone, più recentemente la versione { $version }, pubblicata il { $date }.
}

m74727573742e636f70792e746869737265676973746572686f6c64736e6f7369676e65647265636f726473666f72736f6c73746f6e6573 = questo albo non contiene registri firmati per la versione windows di solstone.

m74727573742e636f70792e7472757374736f6c73746f6e6561707069737768657265736f6c7062636578706c61696e73696e706c6169 = su trust.solstone.app, sol pbc spiega con parole semplici ciò che abbiamo pubblicato sul nostro software. i registri firmati sono su transparency.solstone.app. qui li spieghiamo e forniamo i link diretti agli originali. se qualcosa qui non coincide con un registro su transparency.solstone.app, fa fede quel registro.

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e6e6f76327265636f7264696e7468697372656769 = catena v1 chiusa a { $version } · nessun registro v2 in questo albo

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e763272656769737465726e6f74636865636b6564 = catena v1 chiusa a { $version } · albo v2 non controllato

m74727573742e636f70792e76316f6e6c796e6f6e65777369676e617475726573 = solo v1, nessuna firma nuova

m74727573742e636f70792e76327265636f726473617265636f7665726564627976657269667976327768696368636865636b73746865 = i registri v2 sono coperti da verify-v2, che controlla l'intero albo contro una copia fissata della radice di firma v2 di sol pbc. un controllo che riesce ti dice che l'albo che hai recuperato corrisponde a ciò che è stato firmato dalle chiavi che la tua radice fissata autorizza, che i byte di ogni registro corrispondono alla loro descrizione firmata, e che nessuna finestra di validità firmata di sol pbc era scaduta quando l'hai eseguito. non apre la firma propria di un registro; quello è il metodo 3 sotto. non ti dice che la radice che hai fissato sia quella giusta; la confronti tu con le righe del registro dei testimoni, elencate sulla pagina delle chiavi. e parla solo dell'albo, non del software che i registri nominano.

m74727573742e636f70792e76657269667972656c65617365636865636b736f6e6576327265636f7264697477616c6b7366726f6d796f = verify-release controlla un registro v2. parte dalla tua radice fissata fino al registro attraverso l'albo, controlla la firma propria del registro contro le chiavi di firma che l'albo autorizza, e poi recupera ogni file che il registro nomina dal suo url messo a registro e confronta i byte che riceve con la lunghezza messa a registro e lo sha256. un controllo che riesce ti dice che quei file, come ti sono stati serviti in quel momento, sono i byte che sol pbc ha messo a registro come quella versione. non ti dice che il software sia sicuro, o che una build che hai già sia questi byte; confronta tu lo sha256 della tua copia con quello del registro.

m74727573742e636f70792e7765636f756c646e74636f6d706c657465746865636865636b757375616c6c79616e6574776f726b6f7261 = non è stato possibile completare il controllo, di solito un problema di rete o di disponibilità dalla nostra parte; è diverso da un controllo non riuscito e non è una prova che il registro sia sbagliato.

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

m74727573742e646961672e6f70657261746f726465636973696f6e32303236303831323138 = decisione dell'operatore, 2026-08-12/18

m74727573742e646961672e6f70657261746f726465636973696f6e323032363038313231387075626c69636174696f6e697364656c6962 = decisione dell'operatore, 2026-08-12/18: la pubblicazione è deliberatamente in pausa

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
    [one] { NUMBER($count, useGrouping: 0) } link esatto sotto
    [many] { NUMBER($count, useGrouping: 0) } di link esatti sotto
   *[other] { NUMBER($count, useGrouping: 0) } link esatti sotto
}

m74727573742e686f6d652e7265676973746572726f77_v656d707479 = pubblicazione in pausa · nessun registro in questo albo

m74727573742e686f6d652e7265676973746572726f77_v6861737265636f7264 = pubblicazione in pausa · versione più recente messa a registro { $version } (pubblicata il { $date })

m74727573742e686f6d652e7665726966796c656164_v7631 = come verificare un registro da te

m74727573742e686f6d652e7665726966796c656164_v7632 = come verificare da te ciò che c'è qui

m74727573742e6b6579732e6c696e6b6c6162656c_v7631 = la chiave pubblica

m74727573742e6b6579732e6c696e6b6c6162656c_v7632 = le chiavi di firma

m74727573742e6b6579732e6e616d65646173657870656374656461746275696c6474696d65 = con il nome atteso al momento della build

m74727573742e6b6579732e726f6f74696e74726f = { $i18nCategory ->
    [one] questa è la radice di firma v2 di sol pbc, versione { $root_version }: un id di chiave, che firma da solo. viene rinnovata ogni anno, e ogni riga precedente del registro dei testimoni resta pubblicata quando la radice viene rinnovata.
    [many] questa è la radice di firma v2 di sol pbc, versione { $root_version }: { NUMBER($key_count, useGrouping: 0) } di id di chiave, di cui { NUMBER($threshold, useGrouping: 0) } devono firmare. viene rinnovata ogni anno, e ogni riga precedente del registro dei testimoni resta pubblicata quando la radice viene rinnovata.
   *[other] questa è la radice di firma v2 di sol pbc, versione { $root_version }: { NUMBER($key_count, useGrouping: 0) } id di chiave, di cui { NUMBER($threshold, useGrouping: 0) } devono firmare. viene rinnovata ogni anno, e ogni riga precedente del registro dei testimoni resta pubblicata quando la radice viene rinnovata.
}

m74727573742e6b6579732e74686570696e6e6564726f6f74696e7468657075626c696376657269666965727265706f7369746f7279 = la radice fissata nel repository pubblico del verificatore

m74727573742e6b6579732e7468657769746e6573736c6f676f6e736f6c7062636f7267 = il registro dei testimoni su solpbc.org

m74727573742e706167652e61626f7574746869737265676973746572 = informazioni su questo albo

m74727573742e706167652e61626f75747468697372656769737465727472757374736f6c73746f6e65617070 = informazioni su questo albo — trust.solstone.app

m74727573742e706167652e61636365707465646578697430 = { "ACCEPTED" }, exit 0

m74727573742e706167652e616363657074656472656c656173657265636f72646578697430 = { "accepted release record" }, exit 0

m74727573742e706167652e616374697665 = attivo

m74727573742e706167652e616c676f726974686d = algoritmo

m74727573742e706167652e617574686f72697a6174696f6e706f6c696379 = criterio di autorizzazione

m74727573742e706167652e6261636b746f746865736f6674776172657265676973746572 = torna all'albo del software

m74727573742e706167652e62726561646372756d62 = percorso di navigazione

m74727573742e706167652e6275696c64616e64766572696669636174696f6e7265706f72746964 = rapporto di build e di verifica, { $id }

m74727573742e706167652e636861696e6c656467657264657269766564 = registro della catena (derivato)

m74727573742e706167652e636861696e706f736974696f6e = posizione nella catena

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e6365 = apparato di elaborazione confidenziale

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726431363330626634707562 = registro dell'apparato di elaborazione confidenziale, 1630bf4: pubblicato

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438626438313733707562 = registro dell'apparato di elaborazione confidenziale, 8bd8173: pubblicato

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438653432393164707562 = registro dell'apparato di elaborazione confidenziale, 8e4291d: pubblicato

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726439393638633231707562 = registro dell'apparato di elaborazione confidenziale, 9968c21: pubblicato

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e6777686974657061706572 = confidential processing in solstone: how your journal checks the service before it sends (whitepaper sulla sicurezza, PDF)

m74727573742e706167652e636f756c646e6f7472756e6578697432 = non è stato possibile eseguire, exit 2

m74727573742e706167652e6375726c6f7266657463686661696c73 = curl o fetch fallisce

m74727573742e706167652e6465677261646564 = degradato

m74727573742e706167652e65643235353139 = ed25519

m74727573742e706167652e656e747279736861323536 = sha256 dell'elemento

m74727573742e706167652e656e7472797369676e6174757265 = firma dell'elemento

m74727573742e706167652e65787065637465647265636f72646d697373696e67 = registro atteso mancante

m74727573742e706167652e66696e6765727072696e74 = impronta

m74727573742e706167652e666f6f746572 = piè di pagina

m74727573742e706167652e66726573686e657373617373657274696f6e = dichiarazione di attualità

m74727573742e706167652e66756c6c7075626c69636b657974657874 = testo completo della chiave pubblica

m74727573742e706167652e676f646565706572 = vai più a fondo

m74727573742e706167652e686f6d65 = inizio

m74727573742e706167652e696d6d757461626c65656e747279 = elemento immutabile

m74727573742e706167652e6973737565646174 = emesso il

m74727573742e706167652e697373756574696d65 = ora di emissione

m74727573742e706167652e6b657973 = chiavi

m74727573742e706167652e6b6579737472757374736f6c73746f6e65617070 = chiavi — trust.solstone.app

m74727573742e706167652e6c6162656c636f756e74 = { $label } (×{ NUMBER($count, useGrouping: 0) })

m74727573742e706167652e6c61746573747265636f72646564 = ultimo messo a registro

m74727573742e706167652e6c61746573747265636f7264656472656c65617365 = versione più recente messa a registro

m74727573742e706167652e6c696e7578 = linux

m74727573742e706167652e6d6163 = mac

m74727573742e706167652e6d61696e6e617669676174696f6e = navigazione principale

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865656e747279 = firma minisign sull'elemento

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865706f696e746572 = firma minisign sul puntatore

m74727573742e706167652e6d697373696e677375626a656374 = soggetto mancante

m74727573742e706167652e6d757461626c656c6174657374706f696e746572 = puntatore mutabile all'ultimo

m74727573742e706167652e6e616d6573616e64 = { $items }

m74727573742e706167652e6e616d65736974656d = { $head }, { $tail }

m74727573742e706167652e6e616d657370616972 = { $first } e { $last }

m74727573742e706167652e6e617469766570726f6f667265636569707473 = ricevute di prova native

m74727573742e706167652e6e6f65766964656e63656f626a65637461746e616d65 = nessun oggetto di prova in { $name }

m74727573742e706167652e6e6f7075626c69736864617465 = nessuna data di pubblicazione

m74727573742e706167652e6e6f7265636f7264 = nessun registro

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e = nessun registro per questa versione

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e7472757374736f6c73746f6e65617070 = nessun registro per questa versione — trust.solstone.app

m74727573742e706167652e6e6f7265636f726473696e746869737265676973746572 = nessun registro in questo albo

m74727573742e706167652e6e6f7265636f7264776173636f6e7374727563746564666f727468697370726f64756374 = nessun registro è stato costruito per questo prodotto

m74727573742e706167652e6e6f74617261776c696e6b = non un link grezzo

m74727573742e706167652e6e6f74636865636b656462656361757365746865746970656e747279697473656c66636f756c646e6f7462 = non controllato perché non è stato possibile costruire l'ultimo elemento stesso

m74727573742e706167652e6e6f74666f756e647472757374736f6c73746f6e65617070 = non trovato — trust.solstone.app

m74727573742e706167652e6f7574636f6d65 = esito

m74727573742e706167652e70696e6e6564726f6f74 = radice fissata

m74727573742e706167652e706f696e7465727369676e6174757265 = firma del puntatore

m74727573742e706167652e706f6c696379736861323536 = sha256 della politica

m74727573742e706167652e70726f64756374 = prodotto

m74727573742e706167652e70726f6475637473 = prodotti

m74727573742e706167652e70726f647563747472757374736f6c73746f6e65617070 = { $product } — { "trust.solstone.app" }

m74727573742e706167652e70726f6475637476657273696f6e7472757374736f6c73746f6e65617070 = { $product } { $version } — { "trust.solstone.app" }

m74727573742e706167652e72617765766964656e6365 = prova grezza

m74727573742e706167652e7261776b657966696c65 = file grezzo della chiave

m74727573742e706167652e726177726f6f7466696c65 = file grezzo della radice

m74727573742e706167652e72656164696e67746865726573756c74 = come leggere l'esito

m74727573742e706167652e7265636f7264 = registro

m74727573742e706167652e7265636f726465646279746573 = byte registrati

m74727573742e706167652e7265636f726470726f64756374 = prodotto del registro

m74727573742e706167652e72656a6563746564657869743131 = { "REJECTED" }, exit 1

m74727573742e706167652e72656a6563746564657869743132 = { "rejected:" }, exit 1

m74727573742e706167652e72656c656173656d616e696665737473 = manifest delle versioni

m74727573742e706167652e72656c656173657265636f7264 = registro di versione

m74727573742e706167652e72657469726564 = ritirato

m74727573742e706167652e726f6f7466696c65736861323536 = sha256 del file della radice

m74727573742e706167652e726f6f746b6579696473 = id delle chiavi della radice

m74727573742e706167652e726f6f7476657273696f6e = versione della radice

m74727573742e706167652e73657173657167656e65736973 = { "seq" } { NUMBER($seq, useGrouping: 0) } genesi

m74727573742e706167652e73657173657170726576696f757376657273696f6e = { "seq" } { NUMBER($seq, useGrouping: 0) } precedente { $version }

m74727573742e706167652e7368613235366469676573746c656e6774686279746573 = { $i18nCategory ->
    [one] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } byte
    [many] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } di byte
   *[other] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } byte
}

m74727573742e706167652e7369676e61747572656661696c73746f766572696679 = la firma non supera la verifica

m74727573742e706167652e7369676e61747572657665726966696573 = la firma supera la verifica

m74727573742e706167652e7369676e65646c6564676572656e747279 = elemento firmato del registro

m74727573742e706167652e7369676e6564706f696e746572 = puntatore firmato

m74727573742e706167652e7369676e65647265636f726464737365656e76656c6f7065696e73696465 = registro firmato (contiene la busta DSSE)

m74727573742e706167652e7369676e65726b6579696473 = id delle chiavi firmatarie

m74727573742e706167652e7369676e696e676b6579 = chiave di firma

m74727573742e706167652e7369676e696e676b6579736574 = insieme di chiavi di firma

m74727573742e706167652e7369676e696e677468726573686f6c64 = soglia di firma

m74727573742e706167652e736b6970746f636f6e74656e74 = vai al contenuto

m74727573742e706167652e736f667477617265 = software

m74727573742e706167652e736f6674776172657075626c69636174696f6e726567697374657273756d6d617279 = riepilogo dell'albo di pubblicazione del software

m74727573742e706167652e736f6674776172657265676973746572 = albo del software

m74727573742e706167652e736f6674776172657472757374736f6c73746f6e65617070 = software — trust.solstone.app

m74727573742e706167652e7374617465 = { $state }

m74727573742e706167652e737461747573 = stato

m74727573742e706167652e7375626a656374 = soggetto

m74727573742e706167652e74617267657470617468 = percorso di destinazione

m74727573742e706167652e746172676574736861323536 = sha256 di destinazione

m74727573742e706167652e746563686e6963616c6669656c6473 = campi tecnici

m74727573742e706167652e746865636f6d6d616e64 = il comando

m74727573742e706167652e74686564657269766564636861696e6c6564676572 = il registro derivato della catena

m74727573742e706167652e7468656a6f75726e616c737265636f726473 = i registri del diario

m74727573742e706167652e7468657265676973746572617461676c616e6365 = l'albo, a colpo d'occhio

m74727573742e706167652e746865736f6674776172657265676973746572 = l'albo del software

m74727573742e706167652e7468697369736e6f746173746174656d656e7461626f7574616e797265636f7264746865726177657669 = questa non è un'affermazione su nessun registro. la prova grezza resta su transparency.solstone.app.

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473 = questo portale non può presentare registri in collisione

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473747275737473 = questo portale non può presentare registri in collisione — trust.solstone.app

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74746865726567697374657272696768746e6f77 = questo portale non può presentare l'albo in questo momento

m74727573742e706167652e746869737265636f7264636f756c646e6f746265636f6e73747275637465646e6f6669656c647366726f6d = non è stato possibile costruire questo registro. nessun campo del corpo fallito è mostrato.

m74727573742e706167652e7468726573686f6c646f666b6579636f756e74 = { NUMBER($threshold, useGrouping: 0) } di { NUMBER($key_count, useGrouping: 0) }

m74727573742e706167652e74696d657374616d70726f6c65 = ruolo di marca temporale

m74727573742e706167652e7472757374706f7274616c686f6d65 = inizio del portale di fiducia

m74727573742e706167652e7472757374736f6c73746f6e65617070 = trust.solstone.app

m74727573742e706167652e74776f7265636f7264737265736f6c766564746f74686573616d65726f7574656c6566746c656674766572 = due registri hanno lo stesso percorso: { $left } { $left_version } e { $right } { $right_version }. non ne viene mostrato nessuno.

m74727573742e706167652e756e617661696c61626c65 = non disponibile

m74727573742e706167652e756e617661696c61626c65726561736f6e = non disponibile { $reason }

m74727573742e706167652e756e617661696c61626c657472757374736f6c73746f6e65617070 = non disponibile — trust.solstone.app

m74727573742e706167652e7631746970746f666972737476327265636f7264 = dall'ultimo registro v1 al primo v2

m74727573742e706167652e76616c6964 = valido

m74727573742e706167652e766572696679 = verifica

m74727573742e706167652e766572696679617265636f7264796f757273656c66 = verifica un registro da te

m74727573742e706167652e766572696679746869737265636f7264796f757273656c66 = verifica questo registro da te

m74727573742e706167652e7665726966797472757374736f6c73746f6e65617070 = verifica — trust.solstone.app

m74727573742e706167652e76657269667977686174697368657265796f757273656c66 = verifica da te ciò che trovi qui

m74727573742e706167652e76657273696f6e76657273696f6e = versione { $version }

m74727573742e706167652e7669657770726f64756374 = vedi { $product }

m74727573742e706167652e7765646f6e7468617665617061676561747468617461646472657373 = non abbiamo una pagina a quell'indirizzo

m74727573742e706167652e7768617469746d65616e73 = cosa significa

m74727573742e706167652e7768617474686973646f65736e6f7470726f7665 = cosa non dimostra questo

m74727573742e706167652e776861747468697370726f766573 = cosa dimostra questo

m74727573742e706167652e776879636f76657261676569737374617465646e6f74696d706c696564 = perché la copertura è dichiarata, non implicita

m74727573742e706167652e77696e646f7773 = windows

m74727573742e7069636b65722e62726f77736572 = lingua del browser

m74727573742e7069636b65722e63757272656e74 = lingua: { $language }

m74727573742e7069636b65722e6c6162656c = lingua

m74727573742e70726f647563742e7265636f7264756e617661696c61626c65 = non è stato possibile controllare il registro di { $version } ({ $reason }), quindi qui non è mostrato niente di ciò che afferma.

m74727573742e70726f647563742e73756d6d617279656d707479 = questo albo non contiene registri firmati per { $product }.

m74727573742e70726f647563742e73756d6d6172796661696c6564 = non è stato possibile costruire alcun registro per { $product } da questo albo.

m74727573742e70726f647563742e73756d6d6172796a6f75726e616c636f756e74 = { $i18nCategory ->
    [one] questo albo contiene { NUMBER($count, useGrouping: 0) } registro firmato per la versione { $version } del diario di solstone, pubblicata il { $date }.
    [many] questo albo contiene { NUMBER($count, useGrouping: 0) } di registri firmati per le versioni del diario di solstone, più recentemente la versione { $version }, pubblicata il { $date }.
   *[other] questo albo contiene { NUMBER($count, useGrouping: 0) } registri firmati per le versioni del diario di solstone, più recentemente la versione { $version }, pubblicata il { $date }.
}

m74727573742e70726f647563742e73756d6d6172796e6f76317632756e636865636b6564 = non risulta alcun registro v1 per { $product }; non è stato possibile controllare l'albo v2.

m74727573742e70726f647563742e73756d6d6172796e6f76616c69647632 = non risulta alcun registro v1 per { $product }; vedi le voci v2 sotto.

m74727573742e70726f647563742e73756d6d6172797469706661696c6564 = non è stato possibile costruire il registro più recente per { $product } da questo albo.

m74727573742e70726f647563742e73756d6d617279746970696e76616c6964 = il registro di { $product } ({ $version }) non ha superato la verifica quando questa pagina è stata generata. vedi il motivo sotto in verifica.

m74727573742e70726f647563742e73756d6d617279746970756e617661696c61626c65 = non è stato possibile controllare il registro di { $product } ({ $version }) quando questa pagina è stata generata. vedi il motivo sotto in verifica.

m74727573742e70726f647563742e73756d6d61727976316661696c6564 = non è stato possibile costruire un registro v1 per { $product } da questo albo.

m74727573742e70726f647563742e76657273696f6e73756d6d6172796672657368 = questo è il registro firmato di { $product } { $version }, pubblicato il { $published_utc }. il puntatore di attualità del prodotto, firmato separatamente, è valido fino al { $valid_until }. il registro e la sua firma hanno superato la verifica quando questa pagina è stata generata.

m74727573742e70726f647563742e76657273696f6e73756d6d617279696e76616c6964 = questa voce per { $product } { $version } non ha superato la verifica quando questa pagina è stata generata. vedi il motivo sotto in verifica.

m74727573742e70726f647563742e76657273696f6e73756d6d617279756e617661696c61626c65 = non è stato possibile controllare questa voce per { $product } { $version } quando questa pagina è stata generata. vedi il motivo sotto in verifica.

m74727573742e736f6674776172652e6a6f75726e616c706c6174666f726d73 = il registro più recente del diario, { $version }, nomina i file per { $platforms }.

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

m74727573742e766f6361622e6166696c656469646e6f746d617463686974737369676e65646465736372697074696f6e = un file non corrispondeva alla sua descrizione firmata

m74727573742e766f6361622e6166696c656469646e6f747061727365 = non è stato possibile interpretare il formato di un file

m74727573742e766f6361622e616e6f6c64657276657273696f6e7761737365727665647468616e6f6e65616c72656164797365656e = è stata fornita una versione precedente a una già vista

m74727573742e766f6361622e617369676e61747572656469646e6f74636865636b6f7574 = una firma non ha superato il controllo

m74727573742e766f6361622e6173736572746564756e74696c = dichiarato fino al

m74727573742e766f6361622e6176316f626a6563746469646e6f746d617463687468656d616e6966657374 = un oggetto v1 non corrispondeva al manifest

m74727573742e766f6361622e636f756c646e6f746265636865636b6564 = non è stato possibile controllare

m74727573742e766f6361622e6469646e6f74766572696679 = non ha superato la verifica

m74727573742e766f6361622e65766964656e636566726573686e657373 = attualità della prova

m74727573742e766f6361622e65787069726564 = scaduto

m74727573742e766f6361622e66726f6d616e7972656c656173657372617765766964656e63657461626c65646f776e6c6f61646c6564676572 = dalla tabella della prova grezza di qualsiasi versione, scarica ledger-entry.json, ledger-entry.json.minisig e il file della chiave fissato nominato su /keys/. poi esegui:

m74727573742e766f6361622e6974737369676e696e676b657969736d61726b6564636f6d70726f6d69736564696e746865706f6c696379 = la sua chiave di firma è segnata come compromessa nella politica

m74727573742e766f6361622e6d6574686f64316176317265636f7264776974686d696e697369676e = metodo 1: un registro v1, con minisign

m74727573742e766f6361622e6d6574686f643274686576327265676973746572776974687665726966797632 = metodo 2: l'albo v2, con verify-v2

m74727573742e766f6361622e6d6574686f64336f6e6576327265636f72647769746876657269667972656c65617365 = metodo 3: un registro v2, con verify-release

m74727573742e766f6361622e6d696e697369676e766d6c6564676572656e7472796a736f6e7066696c656e616d65786c6564676572656e = { "minisign -Vm ledger-entry.json -p " }{ $filename }{ " -x ledger-entry.json.minisig" }

m74727573742e766f6361622e6e6f7265636f7264796574 = ancora nessun registro

m74727573742e766f6361622e6e6f74617474656d70746564 = non tentato

m74727573742e766f6361622e6e6f7474696d65626f756e64 = senza scadenza

m74727573742e766f6361622e6f6e656f666974737369676e656476616c696469747977696e646f7773686164706173736564 = una delle sue finestre di validità firmate era passata

m74727573742e766f6361622e706172746f667468657265676973746572636f756c646e6f746265666574636865646f72636865636b6564 = non è stato possibile recuperare o controllare parte dell'albo

m74727573742e766f6361622e706175736564 = in pausa

m74727573742e766f6361622e7075626c69636174696f6e = pubblicazione

m74727573742e766f6361622e72656275696c64 = ricostruzione

m74727573742e766f6361622e7265676973746572 = ▤ albo

m74727573742e766f6361622e72656c6561736574696d656c696e65 = linea temporale delle versioni

m74727573742e766f6361622e73617665746865726177726f6f7466696c656c696e6b65646f6e6b6579736173747566726f6f746a73 = salva il file grezzo della radice collegato su /keys/ come tuf-root.json, byte per byte; quella copia salvata è la tua radice fissata. prima di usarla, confrontala con il registro dei testimoni: trova la riga sha256 che nomina il signed.version della tua copia e fai corrispondere il suo hash allo sha256 dei byte della tua copia; fai corrispondere gli id delle chiavi che la tua copia elenca per il suo ruolo root alla riga di id di chiave più vicina sopra quella; poi conferma che non compare nessuna riga di versione più alta, perché il registro dei testimoni conserva la riga di ogni versione precedente mentre la copia fissata contiene una sola versione. poi esegui:

m74727573742e766f6361622e7369676e61747572656469646e6f74766572696679 = la firma non ha superato la verifica

m74727573742e766f6361622e7369676e6564 = ✓ firmato

m74727573742e766f6361622e7369676e696e676b657973 = chiavi di firma

m74727573742e766f6361622e736f6c70626373617973 = ◆ sol pbc dice

m74727573742e766f6361622e736f6c73746f6e65666f726c696e7578 = solstone per linux

m74727573742e766f6361622e736f6c73746f6e65666f726d61636f73 = solstone per macos

m74727573742e766f6361622e736f6c73746f6e65666f72746d7578 = solstone per tmux

m74727573742e766f6361622e736f6c73746f6e65666f7277696e646f7773 = solstone per windows

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a31 = { "solstone-transparency verify-release --root tuf-root.json --product PRODUCT --version VERSION --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a32 = { "solstone-transparency verify-release --root tuf-root.json --product " }{ $product }{ " --version " }{ $version }{ " --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e63797665726966797632726f6f74747566726f6f746a736f6e6d = { "solstone-transparency verify-v2 --root tuf-root.json --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e746865636865636b6572736f776e736176656473746174656469646e6f74726561646261636b = il verificatore non è riuscito a rileggere il proprio stato salvato

m74727573742e766f6361622e746865636865636b7265706f72746564726561736f6e = il controllo ha riportato "{ $reason }"

m74727573742e766f6361622e7468656a6f75726e616c = il diario

m74727573742e766f6361622e7468657265636f7264646f65736e6f746e616d657768617469747761737075626c69736865646173 = il registro non indica il prodotto e la versione con cui è stato pubblicato

m74727573742e766f6361622e746865726f6f7473726f6c6573657475706469646e6f74636865636b6f7574 = la configurazione dei ruoli della radice non ha superato il controllo

m74727573742e766f6361622e7468657369676e696e676b65797761736e6f74617574686f72697a6564666f72746869737265636f7264 = la chiave di firma non era autorizzata per questo registro

m74727573742e766f6361622e74686576317369676e696e676b6579 = la chiave di firma v1

m74727573742e766f6361622e74686576327369676e696e67726f6f74 = la radice di firma v2

m74727573742e766f6361622e7468657769746e6573736c6f676c696e6573666f7274686973726f6f74 = le righe del registro dei testimoni per questa radice

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = questo è il registro firmato di { $product } { $version }, pubblicato il { $published_utc }. non è l'ultimo elemento della catena v1, quindi non porta una finestra di freschezza propria; la porta solo l'ultimo elemento della catena. la sua firma resta esattamente come è stata pubblicata ed è verificabile oggi.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = questo è il registro firmato di { $product } { $version }, pubblicato il { $published_utc }. le voci superate, come questa, non hanno un periodo di validità proprio. solo l'ultima voce della catena ha una dichiarazione di attualità firmata separatamente. la firma di questa voce è rimasta com'è stata pubblicata e si può verificare ancora oggi in modo indipendente.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736833 = questo è il registro firmato di { $product } { $version }, pubblicato il { $published_utc }. è l'ultimo elemento della catena, ma non è stato possibile controllare il puntatore di attualità, firmato separatamente ({ $reason }). questo riguarda il controllo, non la firma dell'elemento, che resta com'è stata pubblicata e si può verificare ancora oggi in modo indipendente.

m74727573742e766f6361622e746869737061676573686f77736f6e65666163747261746865727468616e666f7572736570617261746561 = questa pagina mostra un fatto piuttosto che quattro assi separati: senza registri, non c'è una finestra di freschezza, niente da verificare e niente da ricostruire.

m74727573742e766f6361622e74686973706f7274616c6973666f72616c6c6f66736f6c73746f6e656e6f746f6e6c797468656a6f7572 = questo portale è per tutto solstone, non solo per il diario. i prodotti sono elencati qui man mano che sol pbc pubblica registri di versione per loro, e un prodotto elencato senza registri lo dice.

m74727573742e766f6361622e76317265636f7264 = registro v1

m74727573742e766f6361622e763172656c6561736574696d656c696e65636c6f736564636861696e = linea temporale delle versioni v1 (catena chiusa)

m74727573742e766f6361622e76327265636f7264 = registro v2

m74727573742e766f6361622e763272656769737465726e6f74636865636b6564 = albo v2 non controllato

m74727573742e766f6361622e763272656c656173657265636f726473 = registri di versione v2

m74727573742e766f6361622e766572696669636174696f6e = verifica

m74727573742e766f6361622e7665726966696572 = ⟳ verificatore

m74727573742e766f6361622e776861747468657265636f726473617973697470726f766573 = cosa il registro dice di dimostrare

m74727573742e766f6361622e7768617474686576317265636f726473646f6e6f7470726f7665 = cosa non dimostrano i registri v1

m74727573742e766f6361622e7768617474686576317265636f72647370726f7665 = cosa dimostrano i registri v1

m74727573742e766f6361622e7769746874686573616d6570696e6e6564747566726f6f746a736f6e6e616d657468657265636f726462 = con lo stesso tuf-root.json fissato, nomina il registro in base al suo id di prodotto e alla sua versione come compaiono nel percorso del registro, software/PRODUCT/VERSION, non in base al suo nome visibile, poi esegui:

m74727573742e77686974657061706572732e636f6c756d6e646573637269626573 = descrive il servizio alla data

m74727573742e77686974657061706572732e636f6c756d6e7075626c6973686564 = pubblicazione

m74727573742e77686974657061706572732e636f6c756d6e736861323536 = SHA-256

m74727573742e77686974657061706572732e636f6c756d6e76657273696f6e = versione

m74727573742e77686974657061706572732e63757272656e7476657273696f6e = { $version } (attuale)

m74727573742e77686974657061706572732e666f6f746e6f7465 = la versione { $version } è la prima versione pubblica. per controllare una copia, confronta il suo SHA-256 con quello indicato qui.

m74727573742e77686974657061706572732e68656164696e67 = whitepaper

m74727573742e77686974657061706572732e686f6d656c696e6b = tutte le versioni pubbliche di questo whitepaper

m74727573742e77686974657061706572732e6c656164 = aggiorniamo questo whitepaper quando il servizio cambia. le versioni precedenti restano qui come le abbiamo pubblicate, così puoi ancora leggere la versione indicata in una citazione. ognuna descrive il servizio com'era alla sua data, e una parte di quello che dice non è più vera.

m74727573742e77686974657061706572732e70617065727469746c65 = confidential processing in solstone: how your journal checks the service before it sends

m74727573742e77686974657061706572732e7265616463757272656e74 = leggi la versione attuale (versione { $version }, PDF)

m74727573742e77686974657061706572732e7469746c65 = whitepapers · trust.solstone.app

