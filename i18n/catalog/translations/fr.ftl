trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = déclaré à jour jusqu’au { $when }

trust.axis.detail = détail

trust.axis.freshuntilwhen = à jour jusqu’au { $when }

trust.axis.howthiswaschecked = comment la vérification a été faite

trust.axis.item = élément

trust.axis.key = clé

trust.axis.notesha256digestbyteslength = { $length ->
    [one] { $note } { $tok } { $digest } · { $length } octet
    [many] { $note } { $tok } { $digest } · { $length } d’octets
   *[other] { $note } { $tok } { $digest } · { $length } octets
}

trust.axis.raw = brut

trust.axis.signed = signé

trust.axis.signedwhen = signé le { $when }

trust.axis.stamp = expiré le { $when }

trust.axis.verified = vérifié

trust.axis.verifiedwhen = vérifié le { $when }

trust.chrome.backto = retour à la page { $product }

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = un manifeste qui rattache les fiches de publication v1 à la racine v2 n’a pas passé la vérification à la génération de cette page ({ $reason }). la vérification s’est arrêtée là et ne statue sur aucune fiche v1. la vérification de chaque fiche figure sur sa page.

trust.copy.arecordofproductversionwasexpectedbasisandi = la fiche attendue pour { $product } { $version } ({ $basis }) manque dans ce registre. cette lacune concerne le registre et ne dit rien sur la publication.

trust.copy.asignedvaliditywindowonthisregisterhadpassed = au { $date }, une période de validité signée de ce registre avait expiré. les fiches n’ont pas été vérifiées de nouveau depuis cette date. cela indique l’âge de l’affirmation de sol pbc, sans rien dire sur la signature des fiches.

trust.copy.eachproductbelowshowswhetherithasasignedrec = pour chaque produit ci-dessous, tu peux voir s’il existe une fiche signée v1 ou v2 dans ce registre. chaque fiche indique précisément les fichiers qu’elle couvre. les apps distribuées par des boutiques d’apps (ios, android) n’ont ni URL d’artefact chez sol pbc ni fiche ici. cela décrit le mode de distribution de ces builds, sans rien dire sur les apps elles-mêmes. si un produit ou une version n’a pas de fiche ici, cela indique seulement son absence du registre. cela ne prouve pas qu’aucune version n’a été publiée.

trust.copy.everyrecordonthissiteissignedandyoucanchec = chaque fiche sur ce site est signée. tu peux vérifier la signature avec la clé publique que nous publions à côté. une signature valide indique que la fiche n’a pas été modifiée depuis que nous l’avons signée. elle ne dit rien sur la sûreté du logiciel ni sur sa conformité à sa description.

trust.copy.newestrecordedreleaseversionsigneddate = dernière version consignée : { $version } (signature du { $date })

trust.copy.nonepublishedyet = aucune publication pour l’instant

trust.copy.publicationtothisregisterispausedrightnowby = nous avons délibérément suspendu la publication dans ce registre. aucun incident ni aucune panne n’en est la cause. sol pbc retient les nouvelles fiches signées jusqu’à la publication d’une version coordonnée sur toutes les surfaces solstone. nous réexaminerons alors la publication des fiches. chaque fiche déjà publiée reste en ligne, intacte et vérifiable telle quelle.

trust.copy.publishingrecords = publication des fiches

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc a créé sa racine de signature v2 et y a rattaché les fiches de publication v1. aucune fiche de publication n’a encore été publiée sous cette racine. chaque fiche v1 reste en ligne, intacte et vérifiable telle quelle avec la clé v1.

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc a créé sa racine de signature v2 et y a rattaché les fiches de publication v1 pour { $products }. les autres fiches v1 restent à rattacher. aucune fiche de publication n’a encore été publiée sous cette racine. chaque fiche v1 reste en ligne, intacte et vérifiable telle quelle avec la clé v1.

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc a créé sa racine de signature v2. chaque fiche v1 reste en ligne, intacte et vérifiable telle quelle avec la clé v1.

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc a créé sa racine de signature v2. aucune fiche de publication n’a encore été publiée sous cette racine. chaque fiche v1 reste en ligne, intacte et vérifiable telle quelle avec la clé v1.

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc a publié des fiches signées pour certains de ses logiciels, sans nécessairement les couvrir tous.

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc publie des fiches de publication sous sa racine de signature v2. la première concerne { $product } { $version }. la page des logiciels indique quels produits ont des fiches ici.

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = solstone pour linux et solstone pour windows sont distincts du journal. ce que le registre indique à leur sujet concerne uniquement ces apps.

trust.copy.solstoneisatrademarkofsolpbc = solstone est une marque de sol pbc.

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = que notre registre ne contient actuellement aucune fiche signée pour une version windows.

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = que sol pbc a signé une fiche qui désigne précisément ces artefacts, leurs empreintes et leur date de publication, et que chaque entrée est correctement reliée à la précédente dans la chaîne.

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = que sol pbc a signé une fiche qui désigne précisément les artefacts de cette version, leurs empreintes et leur date de publication.

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = que la clé de signature de sol pbc a attesté à la date indiquée ces artefacts précis, dont la fiche indique les noms, les tailles et les empreintes, et que cette entrée est correctement reliée à la précédente dans la chaîne.

trust.copy.thatsolstonehasneverbeenreleasedforwindows = que solstone n’a jamais été publié pour windows.

trust.copy.thattheseareallthejournalversionsweverelease = que ce sont toutes les versions du journal que nous avons publiées, ou que tu utilises la version consignée.

trust.copy.thatthesourcecodewepointtoproducedtheseexac = que le code source indiqué a produit exactement ces octets (nous n’affirmons pas que la compilation est reproductible), ou qu’il s’agit de la version installée ou actuellement disponible au téléchargement.

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = que c’est la seule version linux que nous avons publiée, ou que tu l’utilises actuellement.

trust.copy.thecommandexited2becauseitcouldntreaditsinp = la commande s’est terminée avec le code 2, car elle n’a pas pu lire ses entrées, le plus souvent le fichier de racine épinglé. la vérification n’a pas eu lieu. cela se distingue d’un échec de vérification et ne permet pas de conclure sur la fiche.

trust.copy.thecommandexited2becausethepinnedrootcouldnt = la commande s’est terminée avec le code 2, car la racine épinglée n’a pas pu être lue. la vérification n’a pas eu lieu. cela se distingue d’un échec de vérification et ne permet pas de conclure sur le registre.

trust.copy.thecommandprintedacceptedandexited0theregist = la commande a affiché { $tok } et s’est terminée avec le code 0 : le registre récupéré correspond à ce qu’ont signé les clés autorisées par ta racine épinglée, les octets de chaque fiche correspondent à leur description signée, et aucune période de validité signée n’était expirée quand tu l’as lancée.

trust.copy.thecommandprintedacceptedreleaserecordandexit = la commande a affiché { $tok } et s’est terminée avec le code 0 : la fiche a passé la vérification via ta racine épinglée, sa signature a été contrôlée avec une clé autorisée, et chaque fichier qu’elle nomme a été récupéré et correspondait à sa taille et à son { $tok2 } consignés.

trust.copy.thecommandprintedrejectedwithareasonandexite1 = la commande a affiché { $tok } avec un motif et s’est terminée avec le code 1 ; lis le motif. "{ $tok2 }" signifie qu’une des périodes de validité signées de sol pbc a expiré (un fait sur la déclaration de sol pbc, pas sur la signature d’une fiche). "{ $tok3 }" ou "{ $tok4 }" signifie qu’un objet n’a pas pu être récupéré et que la vérification ne s’est pas terminée. "{ $tok5 }" désigne un fichier sur ta machine, pas le registre ; "{ $tok6 }" signifie qu’un fichier n’a pas pu être lu ou analysé ; la ligne de détail nomme le champ, pas toujours le fichier, donc lors d’une première exécution, vérifie d’abord le fichier de racine que tu as enregistré. tout autre motif signifie que ce que { $tok7 } a servi n’était pas conforme.

trust.copy.thecommandprintedrejectedwithareasonandexite2 = la commande a affiché { $tok } avec un motif et s’est terminée avec le code 1 ; lis le motif. { $tok2 } signifie que l’identifiant de produit ou la version saisis ne sont pas un nom valide ; { $tok3 } signifie qu’aucune fiche n’existe sous cet identifiant de produit et cette version, ce qui indique une lacune du registre et non un constat sur une publication. un motif lié au magasin de confiance désigne un fichier sur ta machine. un motif lié à une récupération signifie qu’un fichier n’a pas pu être récupéré et que la vérification ne s’est pas terminée. { $tok4 } a le même sens que dans la méthode 2. tout autre motif, avec la commande telle qu’elle figure ici, signifie que le registre, la fiche ou un fichier qu’elle nomme n’a pas passé la vérification, tel qu’il t’a été servi.

trust.copy.thedistributedfilesthemselvesarenthostedonthi = ce site de preuves n’héberge pas les fichiers distribués. la fiche signée ci-dessus indique leurs noms et leurs empreintes. pour vérifier un fichier, calcule son empreinte et compare-la à celle indiquée ici, sans suivre de lien.

trust.copy.theproductsbelowaretheoneswevepublishedatle = nous avons publié au moins une fiche signée pour chacun des produits ci-dessous. l’absence d’un produit ou une lacune entre deux versions consignées n’indique pas qu’il n’y a eu aucune publication. cela indique uniquement l’absence d’une fiche dans notre registre, pas ce que nous avons publié.

trust.copy.therearethreewaystocheckwhatisherev1record = tu peux vérifier ce qui figure ici de trois façons. pour une fiche v1, utilise minisign et la clé v1. pour le registre v2 entier, utilise verify-v2 avec la racine v2 épinglée. pour une fiche v2, utilise verify-release, qui vérifie aussi la signature propre à la fiche et récupère les fichiers qu’elle désigne. la page de chaque fiche indique à quelle chaîne elle appartient.

trust.copy.therecordforversiondidnotverifyreasonsonoth = la fiche de la version { $version } n’a pas passé la vérification ({ $reason }). aucune de ses affirmations n’est donc affichée ici.

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = la fiche énonce ce qu’elle prouve et ce qu’elle ne prouve pas. les deux listes ci-dessous reprennent mot pour mot la fiche signée.

trust.copy.theregistermovesfromthev1tipprevtothefirst = le registre passe de { $prev }, dernière fiche v1, à { $next }, première fiche v2. les versions intermédiaires n’ont pas de fiche ici. cela décrit le registre sans indiquer quelles versions ont été publiées.

trust.copy.theresnorecordhereforthatversionthatisntevi = il n’y a pas de fiche ici pour cette version. cela ne prouve pas qu’elle n’a pas été publiée. seule l’absence d’entrée signée dans notre registre est établie.

trust.copy.theresnorecordhereforversionthechainrunsfro = il n’y a pas de fiche ici pour { $version }. la chaîne passe de { $prev } à { $next } sans elle. cette lacune ne prouve pas que { $version } n’a jamais été publiée.

trust.copy.theresnothingatthisaddressheadbacktothetrus = il n’y a rien à cette adresse. retourne à l’accueil du portail de confiance ou consulte le registre des logiciels pour trouver un produit précis.

trust.copy.theselinesarepublishedatmorethanonelocation = ces lignes sont publiées à plusieurs adresses contrôlées par sol pbc, indiquées ci-dessous. elles servent à recouper une racine que tu as déjà épinglée et ne constituent pas elles-mêmes une racine de confiance. dans le registre des témoins, chaque nouvelle version de la racine ajoute une ligne sha256. la ligne d’identifiant de clé couvre toutes les lignes sha256 sous elle et ne réapparaît que lorsque le jeu de clés change.

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = la signature est valide. cette fiche correspond exactement à ce que nous avons signé et n’a pas été modifiée.

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = la signature n’est pas valide. ne te fie pas à cette copie et indique-nous comment tu l’as obtenue.

trust.copy.thev1chainofproductclosedatversionitishist = la chaîne v1 pour { $product } s’est close à la version { $version }. elle fait partie de l’historique et reste signée et vérifiable avec la clé v1. rien n’y a été re-signé ni déplacé.

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = la chaîne v1 n’a consigné aucune version de solstone pour windows. elle est close et n’en consignera donc jamais. toute fiche de solstone pour windows apparaîtra sous la racine v2 et sera indiquée sur cette page.

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    [one] les fiches de publication v1 ({ $count } objet) sont rattachées à la racine v2 par des manifestes signés. toutes ont passé la vérification à la génération de cette page.
    [many] les fiches de publication v1 ({ $count } d’objets) sont rattachées à la racine v2 par des manifestes signés. toutes ont passé la vérification à la génération de cette page.
   *[other] les fiches de publication v1 ({ $count } objets) sont rattachées à la racine v2 par des manifestes signés. toutes ont passé la vérification à la génération de cette page.
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    [one] les fiches de publication v1 pour { $products } ({ $count } objet) sont rattachées à la racine v2 par des manifestes signés qui ont passé la vérification à la génération de cette page. les autres fiches v1 restent à rattacher.
    [many] les fiches de publication v1 pour { $products } ({ $count } d’objets) sont rattachées à la racine v2 par des manifestes signés qui ont passé la vérification à la génération de cette page. les autres fiches v1 restent à rattacher.
   *[other] les fiches de publication v1 pour { $products } ({ $count } objets) sont rattachées à la racine v2 par des manifestes signés qui ont passé la vérification à la génération de cette page. les autres fiches v1 restent à rattacher.
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = le registre v2 n’a pas passé la vérification à la génération de cette page ({ $reason }). aucun élément de ce registre ne s’affiche ici. cela décrit le résultat de la vérification et ne dit rien d’une fiche particulière.

trust.copy.thisfiledescribesthev1chaininthev1chainsow = ce fichier décrit la chaîne v1 dans ses propres termes et s’affiche exactement tel qu’il a été publié.

trust.copy.thisisthesignedrecordofproductversionpublish1 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. le pointeur d’actualité du produit, signé séparément, était valide jusqu’au { $valid_until }. ce délai a expiré et la chaîne v1 à laquelle appartient la fiche est close, donc aucun pointeur v1 plus récent ne le renouvelle. la fiche et sa signature restent telles que publiées et sont toujours vérifiables.

trust.copy.thisisthesignedrecordofproductversionpublish2 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. le pointeur d’actualité du produit, signé séparément, était valide jusqu’au { $valid_until }. ce délai a expiré en raison de la suspension des publications. cela n’indique aucun problème avec la fiche elle-même. la fiche et sa signature restent telles que publiées et sont toujours vérifiables.

trust.copy.thisisthev2releaserecordofproductversionsig = voici la fiche de publication v2 pour { $product } { $version }, signée le { $issued_at }. elle identifie exactement les octets définitifs consignés par sol pbc pour cette version : l’URL, la taille et le { $tok } de chaque fichier. le registre est déclaré à jour jusqu’au { $asserted_until }.

trust.copy.thiskeyverifieseverysignedrecordpublishedint = cette clé permet de vérifier chaque fiche signée publiée dans ce registre.

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = cette clé permet de vérifier uniquement la chaîne v1. elle ne signe rien de nouveau.

trust.copy.thispageisaboutproductthesolstoneappthejour = cette page concerne { $product }, l’app solstone. le journal est un produit distinct, avec ses propres fiches.

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = ce registre contient aussi des fiches pour { $products }. elles n’ont pas encore de page sur ce portail, qui renvoie donc vers les fiches brutes.

trust.copy.thisregisterhasnosignedrecordsforawindowsre = ce registre n’a aucune fiche signée pour une version windows. cela indique ce que nous y avons publié, sans dire si solstone fonctionne sous windows. l’absence de fiche ici signifie que nous n’en avons pas encore consigné, pas qu’il n’en existe aucune.

trust.copy.thisregisterholdsav2releaserecordofproductv1 = ce registre contient une fiche de publication v2 pour { $product } { $version }, signée le { $issued_at }.

trust.copy.thisregisterholdsav2releaserecordofproductv2 = ce registre contient une fiche de publication v2 pour { $product } { $version }, signée le { $issued_at }. l’historique v1 de { $product } reste ci-dessous, intact et toujours vérifiable avec la clé v1.

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    [one] ce registre contient { $count } fiche signée de la publication de solstone pour linux, version { $version }, publiée le { $date }.
    [many] ce registre contient { $count } de fiches signées des publications de solstone pour linux, la plus récente étant la version { $version }, publiée le { $date }.
   *[other] ce registre contient { $count } fiches signées des publications de solstone pour linux, la plus récente étant la version { $version }, publiée le { $date }.
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = ce registre ne contient aucune fiche signée pour la version windows de solstone.

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = sur trust.solstone.app, sol pbc explique en termes simples ce que nous avons publié à propos de nos logiciels. les fiches signées se trouvent sur transparency.solstone.app. ce site les explique et renvoie directement aux originaux. en cas de divergence avec une fiche sur transparency.solstone.app, c’est cette dernière qui fait foi.

trust.copy.v1chainclosedatversionnov2recordinthisregi = chaîne v1 close à la version { $version } · aucune fiche v2 dans ce registre

trust.copy.v1chainclosedatversionv2registernotchecked = chaîne v1 close à la version { $version } · registre v2 non vérifié

trust.copy.v1onlynonewsignatures = v1 seulement, aucune nouvelle signature

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = les fiches v2 sont couvertes par verify-v2, qui vérifie l’ensemble du registre par rapport à une copie épinglée de la racine de signature v2 de sol pbc. si la vérification réussit, le registre que tu as récupéré correspond à ce qu’ont signé les clés autorisées par ta racine épinglée, les octets de chaque fiche correspondent à leur description signée, et aucune période de validité signée par sol pbc n’avait expiré au moment où tu l’as lancée. elle n’ouvre pas la signature propre à chaque fiche. c’est la méthode 3, ci-dessous. elle ne te dit pas si la racine que tu as épinglée est la bonne. compare-la toi-même aux lignes du registre des témoins, indiquées sur la page des clés. elle ne porte que sur le registre, pas sur les logiciels que les fiches désignent.

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release vérifie une fiche v2. il parcourt le registre depuis ta racine épinglée jusqu’à la fiche. il contrôle la signature propre à la fiche avec les clés que le registre autorise. puis il récupère chaque fichier désigné à l’URL consignée et compare les octets reçus à la taille et au sha256 consignés. si la vérification réussit, les fichiers que tu as reçus à cet instant sont les octets que sol pbc a consignés pour cette version. cela ne te dit pas que le logiciel est sûr, ni qu’un build que tu as déjà correspond à ces octets. compare toi-même le sha256 de ta copie à celui de la fiche.

trust.copy.wecouldntcompletethecheckusuallyanetworkora = nous n’avons pas pu terminer la vérification, généralement à cause d’un problème de réseau ou de disponibilité de notre côté. cela se distingue d’un échec de vérification et ne prouve pas que la fiche est incorrecte.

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

trust.diag.operatordecision2026081218 = décision de l’opérateur, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = décision de l’opérateur, 2026-08-12/18 : publication délibérément suspendue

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
    [one] { $count } lien exact ci-dessous
    [many] { $count } de liens exacts ci-dessous
   *[other] { $count } liens exacts ci-dessous
}

trust.home.registerrow = { $state ->
   *[empty] publication suspendue · aucune fiche dans ce registre
    [hasrecord] publication suspendue · dernière version consignée { $version } (publiée le { $date })
}

trust.home.verifylead = { $lead ->
   *[v1] comment vérifier une fiche toi-même
    [v2] comment vérifier toi-même ce qui figure ici
}

trust.keys.linklabel = { $label ->
   *[v1] la clé publique
    [v2] les clés de signature
}

trust.keys.namedasexpectedatbuildtime = nommé comme attendu à la génération

trust.keys.rootintro = { $key_count ->
    [one] voici la racine de signature v2 de sol pbc, version { $root_version } : un identifiant de clé, et cette clé signe seule. la racine est renouvelée chaque année et toutes les lignes précédentes du registre des témoins restent publiées.
    [many] voici la racine de signature v2 de sol pbc, version { $root_version } : { $key_count } d’identifiants de clé. { $threshold } clés doivent signer. la racine est renouvelée chaque année et toutes les lignes précédentes du registre des témoins restent publiées.
   *[other] voici la racine de signature v2 de sol pbc, version { $root_version } : { $key_count } identifiants de clé. { $threshold } clés doivent signer. la racine est renouvelée chaque année et toutes les lignes précédentes du registre des témoins restent publiées.
}

trust.keys.thepinnedrootinthepublicverifierrepository = la racine épinglée dans le dépôt public du vérificateur

trust.keys.thewitnesslogonsolpbcorg = le registre des témoins sur solpbc.org

trust.page.aboutthisregister = à propos de ce registre

trust.page.aboutthisregistertrustsolstoneapp = à propos de ce registre — trust.solstone.app

trust.page.acceptedexit0 = { $tok }, code de sortie 0

trust.page.acceptedreleaserecordexit0 = { $tok }, code de sortie 0

trust.page.active = actif

trust.page.algorithm = algorithme

trust.page.authorizationpolicy = politique d’autorisation

trust.page.backtothesoftwareregister = retour au registre des logiciels

trust.page.breadcrumb = fil d’Ariane

trust.page.buildandverificationreportid = rapport de compilation et de vérification, { $id }

trust.page.chainledgerderived = registre dérivé de la chaîne

trust.page.chainposition = position dans la chaîne

trust.page.confidentialprocessingappliance = appareil de traitement confidentiel

trust.page.confidentialprocessingappliancerecord1630bf4pub = fiche de l’appareil de traitement confidentiel, 1630bf4 : publiée

trust.page.confidentialprocessingappliancerecord8bd8173pub = fiche de l’appareil de traitement confidentiel, 8bd8173 : publiée

trust.page.confidentialprocessingappliancerecord8e4291dpub = fiche de l’appareil de traitement confidentiel, 8e4291d : publiée

trust.page.confidentialprocessingappliancerecord9968c21pub = fiche de l’appareil de traitement confidentiel, 9968c21 : publiée

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (livre blanc sur la sécurité, PDF)

trust.page.couldnotrunexit2 = exécution impossible, code de sortie 2

trust.page.curlorfetchfails = curl ou fetch échoue

trust.page.degraded = dégradé

trust.page.ed25519 = ed25519

trust.page.entrysha256 = sha256 de l’entrée

trust.page.entrysignature = signature de l’entrée

trust.page.expectedrecordmissing = fiche attendue manquante

trust.page.fingerprint = empreinte

trust.page.footer = pied de page

trust.page.freshnessassertion = déclaration d’actualité

trust.page.fullpublickeytext = texte intégral de la clé publique

trust.page.godeeper = aller plus loin

trust.page.home = accueil

trust.page.immutableentry = entrée immuable

trust.page.issuedat = émis le

trust.page.issuetime = heure d’émission

trust.page.keys = clés

trust.page.keystrustsolstoneapp = clés — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = dernière version consignée

trust.page.latestrecordedrelease = dernière version consignée

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = navigation principale

trust.page.minisignsignatureovertheentry = signature minisign de l’entrée

trust.page.minisignsignatureoverthepointer = signature minisign du pointeur

trust.page.missingsubject = sujet manquant

trust.page.mutablelatestpointer = pointeur modifiable vers la dernière version

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } et { $last }

trust.page.nativeproofreceipts = justificatifs de vérification native

trust.page.noevidenceobjectatname = aucun objet de preuve à { $name }

trust.page.nopublishdate = aucune date de publication

trust.page.norecord = aucune fiche

trust.page.norecordatthisversion = aucune fiche pour cette version

trust.page.norecordatthisversiontrustsolstoneapp = aucune fiche pour cette version — trust.solstone.app

trust.page.norecordsinthisregister = aucune fiche dans ce registre

trust.page.norecordwasconstructedforthisproduct = aucune fiche n’a été construite pour ce produit

trust.page.notarawlink = pas un lien brut

trust.page.notcheckedbecausethetipentryitselfcouldnotb = non vérifié, car la dernière entrée elle-même n’a pas pu être construite

trust.page.notfoundtrustsolstoneapp = introuvable — trust.solstone.app

trust.page.outcome = résultat

trust.page.pinnedroot = racine épinglée

trust.page.pointersignature = signature du pointeur

trust.page.policysha256 = sha256 de la politique

trust.page.product = produit

trust.page.products = produits

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = preuves brutes

trust.page.rawkeyfile = fichier de clé brut

trust.page.rawrootfile = fichier de racine brut

trust.page.readingtheresult = lire le résultat

trust.page.record = fiche

trust.page.recordedbytes = octets consignés

trust.page.recordproduct = produit de la fiche

trust.page.rejectedexit11 = { $tok }, code de sortie 1

trust.page.rejectedexit12 = { $tok }, code de sortie 1

trust.page.releasemanifests = manifestes de publication

trust.page.releaserecord = fiche de publication

trust.page.retired = retiré

trust.page.rootfilesha256 = sha256 du fichier de racine

trust.page.rootkeyids = identifiants des clés de la racine

trust.page.rootversion = version de la racine

trust.page.seqseqgenesis = { $tok } { $seq } origine

trust.page.seqseqpreviousversion = { $tok } { $seq } · version précédente { $version }

trust.page.sha256digestlengthbytes = { $length ->
    [one] { $tok } { $digest } · { $length } octet
    [many] { $tok } { $digest } · { $length } d’octets
   *[other] { $tok } { $digest } · { $length } octets
}

trust.page.signaturefailstoverify = la signature ne passe pas la vérification

trust.page.signatureverifies = la signature passe la vérification

trust.page.signedledgerentry = entrée signée du registre

trust.page.signedpointer = pointeur signé

trust.page.signedrecorddsseenvelopeinside = fiche signée (contient une enveloppe DSSE)

trust.page.signerkeyids = identifiants des clés des signataires

trust.page.signingkey = clé de signature

trust.page.signingkeyset = jeu de clés de signature

trust.page.signingthreshold = seuil de signature

trust.page.skiptocontent = aller au contenu

trust.page.software = logiciels

trust.page.softwarepublicationregistersummary = résumé du registre des publications logicielles

trust.page.softwareregister = registre des logiciels

trust.page.softwaretrustsolstoneapp = logiciels — trust.solstone.app

trust.page.state = { $state }

trust.page.status = état

trust.page.subject = sujet

trust.page.targetpath = chemin de la cible

trust.page.targetsha256 = sha256 de la cible

trust.page.technicalfields = champs techniques

trust.page.thecommand = la commande

trust.page.thederivedchainledger = le registre dérivé de la chaîne

trust.page.thejournalsrecords = les fiches du journal

trust.page.theregisterataglance = le registre en bref

trust.page.thesoftwareregister = le registre des logiciels

trust.page.thisisnotastatementaboutanyrecordtherawevi = cela ne dit rien sur une fiche en particulier. les preuves brutes restent sur transparency.solstone.app.

trust.page.thisportalcannotpresentcollidingrecords = ce portail ne peut pas présenter les fiches en conflit

trust.page.thisportalcannotpresentcollidingrecordstrusts = ce portail ne peut pas présenter les fiches en conflit — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = ce portail ne peut pas présenter le registre pour le moment

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = impossible de construire cette fiche. aucun champ du contenu qui a échoué ne s’affiche.

trust.page.thresholdofkeycount = { $threshold } sur { $key_count }

trust.page.timestamprole = rôle d’horodatage

trust.page.trustportalhome = accueil du portail de confiance

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = deux fiches mènent à la même route : { $left } { $left_version } et { $right } { $right_version}. aucune des deux ne s’affiche.

trust.page.unavailable = indisponible

trust.page.unavailablereason = indisponible { $reason }

trust.page.unavailabletrustsolstoneapp = indisponible — trust.solstone.app

trust.page.v1tiptofirstv2record = de la dernière fiche v1 à la première fiche v2

trust.page.valid = valide

trust.page.verify = vérifier

trust.page.verifyarecordyourself = vérifier une fiche toi-même

trust.page.verifythisrecordyourself = vérifier cette fiche toi-même

trust.page.verifytrustsolstoneapp = vérifier — trust.solstone.app

trust.page.verifywhatishereyourself = vérifier toi-même ce qui figure ici

trust.page.versionversion = version { $version }

trust.page.viewproduct = voir { $product }

trust.page.wedonthaveapageatthataddress = nous n’avons pas de page à cette adresse

trust.page.whatitmeans = ce que ça veut dire

trust.page.whatthisdoesnotprove = ce que cela ne prouve pas

trust.page.whatthisproves = ce que cela prouve

trust.page.whycoverageisstatednotimplied = pourquoi la couverture est énoncée, pas implicite

trust.page.windows = windows

trust.picker.browser = langue du navigateur

trust.picker.current = langue : { $language }

trust.picker.label = langue

trust.product.recordunavailable = la fiche de la version { $version } n’a pas pu être vérifiée ({ $reason }). aucune de ses affirmations n’est donc affichée ici.

trust.product.summaryempty = ce registre ne contient aucune fiche signée pour { $product }.

trust.product.summaryfailed = aucune fiche pour { $product } n’a pu être construite à partir de ce registre.

trust.product.summaryjournalcount = { $count ->
    [one] ce registre contient { $count } fiche signée de la publication du journal de solstone, version { $version }, publiée le { $date }.
    [many] ce registre contient { $count } de fiches signées des publications du journal de solstone, la plus récente étant la version { $version }, publiée le { $date }.
   *[other] ce registre contient { $count } fiches signées des publications du journal de solstone, la plus récente étant la version { $version }, publiée le { $date }.
}

trust.product.summarynov1v2unchecked = aucune fiche v1 n’est répertoriée pour { $product } ; le registre v2 n’a pas pu être vérifié.

trust.product.summarynovalidv2 = aucune fiche v1 n’est répertoriée pour { $product } ; voir les entrées v2 ci-dessous.

trust.product.summarytipfailed = la dernière fiche pour { $product } n’a pu être construite à partir de ce registre.

trust.product.summarytipinvalid = la fiche pour { $product } ({ $version }) n’a pas passé la vérification à la génération de cette page. voir le motif ci-dessous dans vérification.

trust.product.summarytipunavailable = la fiche pour { $product } ({ $version }) n’a pas pu être vérifiée à la génération de cette page. voir le motif ci-dessous dans vérification.

trust.product.summaryv1failed = une fiche v1 pour { $product } n’a pu être construite à partir de ce registre.

trust.product.versionsummaryfresh = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. le pointeur d’actualité du produit, signé séparément, est valide jusqu’au { $valid_until }. la fiche et sa signature ont été vérifiées à la génération de cette page.

trust.product.versionsummaryinvalid = cette entrée pour { $product } { $version } n’a pas passé la vérification à la génération de cette page. voir le motif ci-dessous dans vérification.

trust.product.versionsummaryunavailable = cette entrée pour { $product } { $version } n’a pas pu être vérifiée à la génération de cette page. voir le motif ci-dessous dans vérification.

trust.software.journalplatforms = la dernière fiche du journal, { $version }, désigne des fichiers pour { $platforms }.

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

trust.vocab.afiledidnotmatchitssigneddescription = un fichier ne correspondait pas à sa description signée

trust.vocab.afiledidnotparse = un fichier n’a pas pu être analysé

trust.vocab.anolderversionwasservedthanonealreadyseen = une version antérieure à celle déjà vue a été servie

trust.vocab.asignaturedidnotcheckout = une signature n’a pas passé la vérification

trust.vocab.asserteduntil = déclaré jusqu’à

trust.vocab.av1objectdidnotmatchthemanifest = un objet v1 ne correspondait pas au manifeste

trust.vocab.couldnotbechecked = vérification impossible

trust.vocab.didnotverify = n’a pas passé la vérification

trust.vocab.evidencefreshness = actualité des preuves

trust.vocab.expired = expiré

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = dans le tableau des preuves brutes de n’importe quelle version, télécharge ledger-entry.json, ledger-entry.json.minisig et le fichier de clé épinglé indiqué sur /keys/. lance ensuite la commande :

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = la politique indique que sa clé de signature est compromise

trust.vocab.method1av1recordwithminisign = méthode 1 : une fiche v1, avec minisign

trust.vocab.method2thev2registerwithverifyv2 = méthode 2 : le registre v2, avec verify-v2

trust.vocab.method3onev2recordwithverifyrelease = méthode 3 : une fiche v2, avec verify-release

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = aucune fiche pour l’instant

trust.vocab.notattempted = aucune tentative

trust.vocab.nottimebound = non lié au temps

trust.vocab.oneofitssignedvaliditywindowshadpassed = une de ses périodes de validité signées avait expiré

trust.vocab.partoftheregistercouldnotbefetchedorchecked = impossible de récupérer ou de vérifier une partie du registre

trust.vocab.paused = en pause

trust.vocab.publication = publication

trust.vocab.rebuild = reconstruction

trust.vocab.register = ▤ registre

trust.vocab.releasetimeline = chronologie des publications

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = enregistre à l’identique le fichier de racine brut indiqué sur /keys/ sous le nom tuf-root.json. cette copie est ta racine épinglée. avant de l’utiliser, compare-la au registre des témoins : repère la ligne sha256 qui indique la valeur signed.version de ta copie et compare son empreinte au sha256 des octets de ta copie. compare les identifiants de clé que ta copie indique pour le rôle racine à la ligne d’identifiants de clé la plus proche au-dessus. vérifie enfin qu’aucune ligne ne porte de version supérieure : le registre conserve la ligne de chaque version antérieure, mais la copie épinglée n’en contient qu’une. lance ensuite la commande :

trust.vocab.signaturedidnotverify = la signature n’a pas passé la vérification

trust.vocab.signed = ✓ signé

trust.vocab.signingkeys = clés de signature

trust.vocab.solpbcsays = ◆ sol pbc déclare

trust.vocab.solstoneforlinux = solstone pour linux

trust.vocab.solstoneformacos = solstone pour macos

trust.vocab.solstonefortmux = solstone pour tmux

trust.vocab.solstoneforwindows = solstone pour windows

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = impossible de relire l’état enregistré par le vérificateur

trust.vocab.thecheckreportedreason = la vérification a signalé "{ $reason }"

trust.vocab.thejournal = le journal

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = la fiche n’indique pas sous quel nom elle a été publiée

trust.vocab.therootsrolesetupdidnotcheckout = la configuration des rôles de la racine n’a pas passé la vérification

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = la clé de signature n’était pas autorisée pour cette fiche

trust.vocab.thev1signingkey = la clé de signature v1

trust.vocab.thev2signingroot = la racine de signature v2

trust.vocab.thewitnessloglinesforthisroot = les lignes du registre des témoins pour cette racine

trust.vocab.thisisthesignedrecordofproductversionpublish1 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. comme elle n’est pas la dernière entrée de la chaîne v1, elle n’a pas de période d’actualité qui lui soit propre. seule la dernière entrée en a une. sa signature reste identique à celle publiée et peut être vérifiée aujourd’hui.

trust.vocab.thisisthesignedrecordofproductversionpublish2 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. les entrées dépassées comme celle-ci n’ont pas de période d’actualité qui leur soit propre. seule la dernière entrée de la chaîne porte une déclaration d’actualité signée séparément. la signature propre à cette entrée reste identique à celle publiée et peut être vérifiée indépendamment aujourd’hui.

trust.vocab.thisisthesignedrecordofproductversionpublish3 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. c’est la dernière entrée de la chaîne, mais son pointeur d’actualité, signé séparément, n’a pas pu être vérifié ({ $reason }). cela porte sur cette vérification, pas sur la signature propre à l’entrée. cette signature reste identique à celle publiée et peut être vérifiée indépendamment aujourd’hui.

trust.vocab.thispageshowsonefactratherthanfourseparatea = cette page présente un seul fait au lieu de quatre axes : en l’absence de fiches, il n’y a aucune période d’actualité, rien à vérifier et rien à reconstruire.

trust.vocab.thisportalisforallofsolstonenotonlythejour = ce portail concerne tout solstone, pas seulement le journal. les produits y figurent au fur et à mesure que sol pbc publie leurs fiches de publication. quand un produit répertorié n’a pas de fiche, c’est indiqué.

trust.vocab.v1record = fiche v1

trust.vocab.v1releasetimelineclosedchain = chronologie des publications v1 (chaîne close)

trust.vocab.v2record = fiche v2

trust.vocab.v2registernotchecked = registre v2 non vérifié

trust.vocab.v2releaserecords = fiches de publication v2

trust.vocab.verification = vérification

trust.vocab.verifier = ⟳ vérificateur

trust.vocab.whattherecordsaysitproves = ce que la fiche dit prouver

trust.vocab.whatthev1recordsdonotprove = ce que les fiches v1 ne prouvent pas

trust.vocab.whatthev1recordsprove = ce que les fiches v1 prouvent

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = avec le même tuf-root.json épinglé, désigne la fiche par l’identifiant du produit et la version tels qu’ils figurent dans son chemin software/PRODUCT/VERSION, sans utiliser son nom d’affichage. lance ensuite la commande :

trust.diag.pointerdoesnotmatchtipdetail = the pointer does not name this release: { $detail }

trust.whitepapers.title = livres blancs — trust.solstone.app

trust.whitepapers.heading = livres blancs

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.lead = nous mettons ce livre blanc à jour quand le service change. les versions antérieures restent ici telles que nous les avons publiées, pour que tu puisses toujours lire la version à laquelle renvoie un autre document. chacune décrit le service tel qu’il était à sa date, et une partie de ce qu’elle dit n’est plus vraie.

trust.whitepapers.readcurrent = lire la version actuelle (version { $version }, PDF)

trust.whitepapers.columnversion = version

trust.whitepapers.columndescribes = décrit le service au

trust.whitepapers.columnpublished = publiée le

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.currentversion = { $version } (actuelle)

trust.whitepapers.footnote = la version { $version } est la première version publique. pour vérifier une copie, compare son SHA-256 à celui indiqué ici.

trust.whitepapers.homelink = toutes les versions publiques de ce livre blanc
