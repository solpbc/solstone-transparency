m74727573742e61626f75742e626f6479 = sol pbc release transparency — { "https://transparency.solstone.app/releases/" }{ "\u000a" }{ "\u000a" }what this surface attests:{ "\u000a" }- what sol pbc released: for each product release, a signed ledger entry{ "\u000a" }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ "\u000a" }  the companion release manifests and install/smoke proof receipts.{ "\u000a" }- that it is immutable: release entries and keys live under create-only,{ "\u000a" }  indefinitely retained object paths; nothing under releases/{ "<product>" }/v/{ "\u000a" }  or releases/keys/ is ever overwritten or deleted.{ "\u000a" }- that history is publicly reconstructible: entries are hash-chained,{ "\u000a" }  signed with the key below, and independently witnessed; anyone can{ "\u000a" }  re-derive and verify the full chain from this surface alone.{ "\u000a" }{ "\u000a" }what this surface does NOT claim:{ "\u000a" }- it does not claim the released binaries provably match their source (no{ "\u000a" }  reproducible-build claim). the guarantee is that any later rewrite of{ "\u000a" }  history is detectable, not that the original attestation is infallible.{ "\u000a" }{ "\u000a" }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ "\u000a" }publishes a successor key cross-signed by its predecessor in the same{ "\u000a" }directory.{ "\u000a" }{ "\u000a" }delivery surfaces (where the attested bytes are actually served):{ "\u000a" }- solstone-journal: { "https://pypi.org/project/solstone-journal/" } (with the{ "\u000a" }  solstone, solstone-core, solstone-journal-cuda, and{ "\u000a" }  solstone-journal-models packages on the same index){ "\u000a" }- solstone-windows: { "https://solstone.app/download/windows" }{ "\u000a" }- solstone-linux: { "https://github.com/solpbc/solstone-linux/releases" }{ "\u000a" }{ "\u000a" }note: "schema" URLs inside ledger entries are version identifiers, not{ "\u000a" }dereferenceable documents.

m74727573742e617869732e6173736572746564756e74696c7768656e = déclaré à jour jusqu’au { $when }

m74727573742e617869732e64657461696c = détail

m74727573742e617869732e6672657368756e74696c7768656e = à jour jusqu’au { $when }

m74727573742e617869732e686f7774686973776173636865636b6564 = comment la vérification a été faite

m74727573742e617869732e6974656d = élément

m74727573742e617869732e6b6579 = clé

m74727573742e617869732e6e6f746573686132353664696765737462797465736c656e677468 = { $i18nCategory ->
    [one] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } octet
    [many] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } d’octets
   *[other] { $note } { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } octets
}

m74727573742e617869732e726177 = brut

m74727573742e617869732e7369676e6564 = signé

m74727573742e617869732e7369676e65647768656e = signé le { $when }

m74727573742e617869732e7374616d70 = expiré le { $when }

m74727573742e617869732e7665726966696564 = vérifié

m74727573742e617869732e76657269666965647768656e = vérifié le { $when }

m74727573742e6368726f6d652e6261636b746f = retour à la page { $product }

m74727573742e636c61696d732e646f65736e6f7470726f7665 = { $claim }

m74727573742e636c61696d732e646f657370726f7665 = { $claim }

m74727573742e636f70792e616d616e696665737462696e64696e67746865763172656c656173657265636f726473696e746f74686576 = un manifeste qui rattache les fiches de publication v1 à la racine v2 n’a pas passé la vérification à la génération de cette page ({ $reason }). la vérification s’est arrêtée là et ne statue sur aucune fiche v1. la vérification de chaque fiche figure sur sa page.

m74727573742e636f70792e617265636f72646f6670726f6475637476657273696f6e77617365787065637465646261736973616e6469 = la fiche attendue pour { $product } { $version } ({ $basis }) manque dans ce registre. cette lacune concerne le registre et ne dit rien sur la publication.

m74727573742e636f70792e617369676e656476616c696469747977696e646f776f6e746869737265676973746572686164706173736564 = au { $date }, une période de validité signée de ce registre avait expiré. les fiches n’ont pas été vérifiées de nouveau depuis cette date. cela indique l’âge de l’affirmation de sol pbc, sans rien dire sur la signature des fiches.

m74727573742e636f70792e6561636870726f6475637462656c6f7773686f7773776865746865726974686173617369676e6564726563 = pour chaque produit ci-dessous, tu peux voir s’il existe une fiche signée v1 ou v2 dans ce registre. chaque fiche indique précisément les fichiers qu’elle couvre. les apps distribuées par des boutiques d’apps (ios, android) n’ont ni URL d’artefact chez sol pbc ni fiche ici. cela décrit le mode de distribution de ces builds, sans rien dire sur les apps elles-mêmes. si un produit ou une version n’a pas de fiche ici, cela indique seulement son absence du registre. cela ne prouve pas qu’aucune version n’a été publiée.

m74727573742e636f70792e65766572797265636f72646f6e746869737369746569737369676e6564616e64796f7563616e63686563 = chaque fiche sur ce site est signée. tu peux vérifier la signature avec la clé publique que nous publions à côté. une signature valide indique que la fiche n’a pas été modifiée depuis que nous l’avons signée. elle ne dit rien sur la sûreté du logiciel ni sur sa conformité à sa description.

m74727573742e636f70792e6e65776573747265636f7264656472656c6561736576657273696f6e7369676e656464617465 = dernière version consignée : { $version } (signature du { $date })

m74727573742e636f70792e6e6f6e657075626c6973686564796574 = aucune publication pour l’instant

m74727573742e636f70792e7075626c69636174696f6e746f746869737265676973746572697370617573656472696768746e6f776279 = nous avons délibérément suspendu la publication dans ce registre. aucun incident ni aucune panne n’en est la cause. sol pbc retient les nouvelles fiches signées jusqu’à la publication d’une version coordonnée sur toutes les surfaces solstone. nous réexaminerons alors la publication des fiches. chaque fiche déjà publiée reste en ligne, intacte et vérifiable telle quelle.

m74727573742e636f70792e7075626c697368696e677265636f726473 = publication des fiches

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746831 = sol pbc a créé sa racine de signature v2 et y a rattaché les fiches de publication v1. aucune fiche de publication n’a encore été publiée sous cette racine. chaque fiche v1 reste en ligne, intacte et vérifiable telle quelle avec la clé v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746832 = sol pbc a créé sa racine de signature v2 et y a rattaché les fiches de publication v1 pour { $products }. les autres fiches v1 restent à rattacher. aucune fiche de publication n’a encore été publiée sous cette racine. chaque fiche v1 reste en ligne, intacte et vérifiable telle quelle avec la clé v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f7465766572797631726563 = sol pbc a créé sa racine de signature v2. chaque fiche v1 reste en ligne, intacte et vérifiable telle quelle avec la clé v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f746e6f72656c6561736572 = sol pbc a créé sa racine de signature v2. aucune fiche de publication n’a encore été publiée sous cette racine. chaque fiche v1 reste en ligne, intacte et vérifiable telle quelle avec la clé v1.

m74727573742e636f70792e736f6c7062636861737075626c69736865647369676e65647265636f726473666f72736f6d656f66697473 = sol pbc a publié des fiches signées pour certains de ses logiciels, sans nécessairement les couvrir tous.

m74727573742e636f70792e736f6c7062637075626c697368657372656c656173657265636f726473756e64657269747376327369676e69 = sol pbc publie des fiches de publication sous sa racine de signature v2. la première concerne { $product } { $version }. la page des logiciels indique quels produits ont des fiches ici.

m74727573742e636f70792e736f6c73746f6e65666f726c696e7578616e64736f6c73746f6e65666f7277696e646f777361726573657061 = solstone pour linux et solstone pour windows sont distincts du journal. ce que le registre indique à leur sujet concerne uniquement ces apps.

m74727573742e636f70792e736f6c73746f6e6569736174726164656d61726b6f66736f6c706263 = solstone est une marque de sol pbc.

m74727573742e636f70792e746861746f7572726567697374657263757272656e746c796861736e6f7369676e65647265636f7264666f72 = que notre registre ne contient actuellement aucune fiche signée pour une version windows.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468657365657861637461727469 = que sol pbc a signé une fiche qui désigne précisément ces artefacts, leurs empreintes et leur date de publication, et que chaque entrée est correctement reliée à la précédente dans la chaîne.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468697372656c65617365736578 = que sol pbc a signé une fiche qui désigne précisément les artefacts de cette version, leurs empreintes et leur date de publication.

m74727573742e636f70792e74686174736f6c706263737369676e696e676b65796174746573746564746865736565786163746172746966 = que la clé de signature de sol pbc a attesté à la date indiquée ces artefacts précis, dont la fiche indique les noms, les tailles et les empreintes, et que cette entrée est correctement reliée à la précédente dans la chaîne.

m74727573742e636f70792e74686174736f6c73746f6e656861736e657665726265656e72656c6561736564666f7277696e646f7773 = que solstone n’a jamais été publié pour windows.

m74727573742e636f70792e746861747468657365617265616c6c7468656a6f75726e616c76657273696f6e737765766572656c65617365 = que ce sont toutes les versions du journal que nous avons publiées, ou que tu utilises la version consignée.

m74727573742e636f70792e74686174746865736f75726365636f64657765706f696e74746f70726f6475636564746865736565786163 = que le code source indiqué a produit exactement ces octets (nous n’affirmons pas que la compilation est reproductible), ou qu’il s’agit de la version installée ou actuellement disponible au téléchargement.

m74727573742e636f70792e746861747468697369737468656f6e6c796c696e757872656c65617365776576656d6164656f72746861 = que c’est la seule version linux que nous avons publiée, ou que tu l’utilises actuellement.

m74727573742e636f70792e746865636f6d6d616e6465786974656432626563617573656974636f756c646e7472656164697473696e70 = la commande s’est terminée avec le code 2, car elle n’a pas pu lire ses entrées, le plus souvent le fichier de racine épinglé. la vérification n’a pas eu lieu. cela se distingue d’un échec de vérification et ne permet pas de conclure sur la fiche.

m74727573742e636f70792e746865636f6d6d616e64657869746564326265636175736574686570696e6e6564726f6f74636f756c646e74 = la commande s’est terminée avec le code 2, car la racine épinglée n’a pas pu être lue. la vérification n’a pas eu lieu. cela se distingue d’un échec de vérification et ne permet pas de conclure sur le registre.

m74727573742e636f70792e746865636f6d6d616e647072696e7465646163636570746564616e6465786974656430746865726567697374 = la commande a affiché { "ACCEPTED" } et s’est terminée avec le code 0 : le registre récupéré correspond à ce qu’ont signé les clés autorisées par ta racine épinglée, les octets de chaque fiche correspondent à leur description signée, et aucune période de validité signée n’était expirée quand tu l’as lancée.

m74727573742e636f70792e746865636f6d6d616e647072696e746564616363657074656472656c656173657265636f7264616e6465786974 = la commande a affiché { "accepted release record" } et s’est terminée avec le code 0 : la fiche a passé la vérification via ta racine épinglée, sa signature a été contrôlée avec une clé autorisée, et chaque fichier qu’elle nomme a été récupéré et correspondait à sa taille et à son { "sha256" } consignés.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746531 = la commande a affiché { "REJECTED" } avec un motif et s’est terminée avec le code 1 ; lis le motif. "{ "expired" }" signifie qu’une des périodes de validité signées de sol pbc a expiré (un fait sur la déclaration de sol pbc, pas sur la signature d’une fiche). "{ "unavailable" }" ou "{ "retrieval-failed" }" signifie qu’un objet n’a pas pu être récupéré et que la vérification ne s’est pas terminée. "{ "trust-store-corrupt" }" désigne un fichier sur ta machine, pas le registre ; "{ "malformed" }" signifie qu’un fichier n’a pas pu être lu ou analysé ; la ligne de détail nomme le champ, pas toujours le fichier, donc lors d’une première exécution, vérifie d’abord le fichier de racine que tu as enregistré. tout autre motif signifie que ce que { "transparency.solstone.app" } a servi n’était pas conforme.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746532 = la commande a affiché { "rejected:" } avec un motif et s’est terminée avec le code 1 ; lis le motif. { "invalid-coordinate" } signifie que l’identifiant de produit ou la version saisis ne sont pas un nom valide ; { "record-missing" } signifie qu’aucune fiche n’existe sous cet identifiant de produit et cette version, ce qui indique une lacune du registre et non un constat sur une publication. un motif lié au magasin de confiance désigne un fichier sur ta machine. un motif lié à une récupération signifie qu’un fichier n’a pas pu être récupéré et que la vérification ne s’est pas terminée. { "expired" } a le même sens que dans la méthode 2. tout autre motif, avec la commande telle qu’elle figure ici, signifie que le registre, la fiche ou un fichier qu’elle nomme n’a pas passé la vérification, tel qu’il t’a été servi.

m74727573742e636f70792e746865646973747269627574656466696c65737468656d73656c7665736172656e74686f737465646f6e746869 = ce site de preuves n’héberge pas les fichiers distribués. la fiche signée ci-dessus indique leurs noms et leurs empreintes. pour vérifier un fichier, calcule son empreinte et compare-la à celle indiquée ici, sans suivre de lien.

m74727573742e636f70792e74686570726f647563747362656c6f776172657468656f6e6573776576657075626c697368656461746c65 = nous avons publié au moins une fiche signée pour chacun des produits ci-dessous. l’absence d’un produit ou une lacune entre deux versions consignées n’indique pas qu’il n’y a eu aucune publication. cela indique uniquement l’absence d’une fiche dans notre registre, pas ce que nous avons publié.

m74727573742e636f70792e7468657265617265746872656577617973746f636865636b7768617469736865726576317265636f7264 = tu peux vérifier ce qui figure ici de trois façons. pour une fiche v1, utilise minisign et la clé v1. pour le registre v2 entier, utilise verify-v2 avec la racine v2 épinglée. pour une fiche v2, utilise verify-release, qui vérifie aussi la signature propre à la fiche et récupère les fichiers qu’elle désigne. la page de chaque fiche indique à quelle chaîne elle appartient.

m74727573742e636f70792e7468657265636f7264666f7276657273696f6e6469646e6f74766572696679726561736f6e736f6e6f7468 = la fiche de la version { $version } n’a pas passé la vérification ({ $reason }). aucune de ses affirmations n’est donc affichée ici.

m74727573742e636f70792e7468657265636f7264737461746573776861746974646f6573616e64646f65736e6f7470726f7665626f = la fiche énonce ce qu’elle prouve et ce qu’elle ne prouve pas. les deux listes ci-dessous reprennent mot pour mot la fiche signée.

m74727573742e636f70792e74686572656769737465726d6f76657366726f6d746865763174697070726576746f7468656669727374 = le registre passe de { $prev }, dernière fiche v1, à { $next }, première fiche v2. les versions intermédiaires n’ont pas de fiche ici. cela décrit le registre sans indiquer quelles versions ont été publiées.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f727468617476657273696f6e7468617469736e74657669 = il n’y a pas de fiche ici pour cette version. cela ne prouve pas qu’elle n’a pas été publiée. seule l’absence d’entrée signée dans notre registre est établie.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f7276657273696f6e746865636861696e72756e7366726f = il n’y a pas de fiche ici pour { $version }. la chaîne passe de { $prev } à { $next } sans elle. cette lacune ne prouve pas que { $version } n’a jamais été publiée.

m74727573742e636f70792e7468657265736e6f7468696e6761747468697361646472657373686561646261636b746f74686574727573 = il n’y a rien à cette adresse. retourne à l’accueil du portail de confiance ou consulte le registre des logiciels pour trouver un produit précis.

m74727573742e636f70792e74686573656c696e65736172657075626c697368656461746d6f72657468616e6f6e656c6f636174696f6e = ces lignes sont publiées à plusieurs adresses contrôlées par sol pbc, indiquées ci-dessous. elles servent à recouper une racine que tu as déjà épinglée et ne constituent pas elles-mêmes une racine de confiance. dans le registre des témoins, chaque nouvelle version de la racine ajoute une ligne sha256. la ligne d’identifiant de clé couvre toutes les lignes sha256 sous elle et ne réapparaît que lorsque le jeu de clés change.

m74727573742e636f70792e7468657369676e6174757265636865636b736f75747468697365786163747265636f72646d61746368657377 = la signature est valide. cette fiche correspond exactement à ce que nous avons signé et n’a pas été modifiée.

m74727573742e636f70792e7468657369676e6174757265646f65736e74636865636b6f7574646f6e74747275737474686973636f7079 = la signature n’est pas valide. ne te fie pas à cette copie et indique-nous comment tu l’as obtenue.

m74727573742e636f70792e7468657631636861696e6f6670726f64756374636c6f736564617476657273696f6e6974697368697374 = la chaîne v1 pour { $product } s’est close à la version { $version }. elle fait partie de l’historique et reste signée et vérifiable avec la clé v1. rien n’y a été re-signé ni déplacé.

m74727573742e636f70792e7468657631636861696e7265636f726465646e6f72656c656173656f66736f6c73746f6e65666f7277696e = la chaîne v1 n’a consigné aucune version de solstone pour windows. elle est close et n’en consignera donc jamais. toute fiche de solstone pour windows apparaîtra sous la racine v2 et sera indiquée sur cette page.

m74727573742e636f70792e746865763172656c656173657265636f726473636f756e746f626a65637473617265626f756e64696e746f = { $i18nCategory ->
    [one] les fiches de publication v1 ({ NUMBER($count, useGrouping: 0) } objet) sont rattachées à la racine v2 par des manifestes signés. toutes ont passé la vérification à la génération de cette page.
    [many] les fiches de publication v1 ({ NUMBER($count, useGrouping: 0) } d’objets) sont rattachées à la racine v2 par des manifestes signés. toutes ont passé la vérification à la génération de cette page.
   *[other] les fiches de publication v1 ({ NUMBER($count, useGrouping: 0) } objets) sont rattachées à la racine v2 par des manifestes signés. toutes ont passé la vérification à la génération de cette page.
}

m74727573742e636f70792e746865763172656c656173657265636f7264736f6670726f6475637473636f756e746f626a65637473617265 = { $i18nCategory ->
    [one] les fiches de publication v1 pour { $products } ({ NUMBER($count, useGrouping: 0) } objet) sont rattachées à la racine v2 par des manifestes signés qui ont passé la vérification à la génération de cette page. les autres fiches v1 restent à rattacher.
    [many] les fiches de publication v1 pour { $products } ({ NUMBER($count, useGrouping: 0) } d’objets) sont rattachées à la racine v2 par des manifestes signés qui ont passé la vérification à la génération de cette page. les autres fiches v1 restent à rattacher.
   *[other] les fiches de publication v1 pour { $products } ({ NUMBER($count, useGrouping: 0) } objets) sont rattachées à la racine v2 par des manifestes signés qui ont passé la vérification à la génération de cette page. les autres fiches v1 restent à rattacher.
}

m74727573742e636f70792e746865763272656769737465726469646e6f747665726966797768656e74686973706167657761736275 = le registre v2 n’a pas passé la vérification à la génération de cette page ({ $reason }). aucun élément de ce registre ne s’affiche ici. cela décrit le résultat de la vérification et ne dit rien d’une fiche particulière.

m74727573742e636f70792e7468697366696c656465736372696265737468657631636861696e696e7468657631636861696e736f77 = ce fichier décrit la chaîne v1 dans ses propres termes et s’affiche exactement tel qu’il a été publié.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. le pointeur d’actualité du produit, signé séparément, était valide jusqu’au { $valid_until }. ce délai a expiré et la chaîne v1 à laquelle appartient la fiche est close, donc aucun pointeur v1 plus récent ne le renouvelle. la fiche et sa signature restent telles que publiées et sont toujours vérifiables.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. le pointeur d’actualité du produit, signé séparément, était valide jusqu’au { $valid_until }. ce délai a expiré en raison de la suspension des publications. cela n’indique aucun problème avec la fiche elle-même. la fiche et sa signature restent telles que publiées et sont toujours vérifiables.

m74727573742e636f70792e746869736973746865763272656c656173657265636f72646f6670726f6475637476657273696f6e736967 = voici la fiche de publication v2 pour { $product } { $version }, signée le { $issued_at }. elle identifie exactement les octets définitifs consignés par sol pbc pour cette version : l’URL, la taille et le { "sha256" } de chaque fichier. le registre est déclaré à jour jusqu’au { $asserted_until }.

m74727573742e636f70792e746869736b6579766572696669657365766572797369676e65647265636f72647075626c6973686564696e74 = cette clé permet de vérifier chaque fiche signée publiée dans ce registre.

m74727573742e636f70792e746869736b657976657269666965737468657631636861696e6f6e6c7969747369676e736e6f7468696e67 = cette clé permet de vérifier uniquement la chaîne v1. elle ne signe rien de nouveau.

m74727573742e636f70792e7468697370616765697361626f757470726f64756374746865736f6c73746f6e656170707468656a6f7572 = cette page concerne { $product }, l’app solstone. le journal est un produit distinct, avec ses propres fiches.

m74727573742e636f70792e746869737265676973746572616c736f686f6c64737265636f726473666f7270726f64756374737468697370 = ce registre contient aussi des fiches pour { $products }. elles n’ont pas encore de page sur ce portail, qui renvoie donc vers les fiches brutes.

m74727573742e636f70792e7468697372656769737465726861736e6f7369676e65647265636f726473666f726177696e646f77737265 = ce registre n’a aucune fiche signée pour une version windows. cela indique ce que nous y avons publié, sans dire si solstone fonctionne sous windows. l’absence de fiche ici signifie que nous n’en avons pas encore consigné, pas qu’il n’en existe aucune.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747631 = ce registre contient une fiche de publication v2 pour { $product } { $version }, signée le { $issued_at }.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747632 = ce registre contient une fiche de publication v2 pour { $product } { $version }, signée le { $issued_at }. l’historique v1 de { $product } reste ci-dessous, intact et toujours vérifiable avec la clé v1.

m74727573742e636f70792e746869737265676973746572686f6c6473636f756e747369676e65647265636f7264666f72736f6c73746f6e65 = { $i18nCategory ->
    [one] ce registre contient { NUMBER($count, useGrouping: 0) } fiche signée de la publication de solstone pour linux, version { $version }, publiée le { $date }.
    [many] ce registre contient { NUMBER($count, useGrouping: 0) } de fiches signées des publications de solstone pour linux, la plus récente étant la version { $version }, publiée le { $date }.
   *[other] ce registre contient { NUMBER($count, useGrouping: 0) } fiches signées des publications de solstone pour linux, la plus récente étant la version { $version }, publiée le { $date }.
}

m74727573742e636f70792e746869737265676973746572686f6c64736e6f7369676e65647265636f726473666f72736f6c73746f6e6573 = ce registre ne contient aucune fiche signée pour la version windows de solstone.

m74727573742e636f70792e7472757374736f6c73746f6e6561707069737768657265736f6c7062636578706c61696e73696e706c6169 = sur trust.solstone.app, sol pbc explique en termes simples ce que nous avons publié à propos de nos logiciels. les fiches signées se trouvent sur transparency.solstone.app. ce site les explique et renvoie directement aux originaux. en cas de divergence avec une fiche sur transparency.solstone.app, c’est cette dernière qui fait foi.

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e6e6f76327265636f7264696e7468697372656769 = chaîne v1 close à la version { $version } · aucune fiche v2 dans ce registre

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e763272656769737465726e6f74636865636b6564 = chaîne v1 close à la version { $version } · registre v2 non vérifié

m74727573742e636f70792e76316f6e6c796e6f6e65777369676e617475726573 = v1 seulement, aucune nouvelle signature

m74727573742e636f70792e76327265636f726473617265636f7665726564627976657269667976327768696368636865636b73746865 = les fiches v2 sont couvertes par verify-v2, qui vérifie l’ensemble du registre par rapport à une copie épinglée de la racine de signature v2 de sol pbc. si la vérification réussit, le registre que tu as récupéré correspond à ce qu’ont signé les clés autorisées par ta racine épinglée, les octets de chaque fiche correspondent à leur description signée, et aucune période de validité signée par sol pbc n’avait expiré au moment où tu l’as lancée. elle n’ouvre pas la signature propre à chaque fiche. c’est la méthode 3, ci-dessous. elle ne te dit pas si la racine que tu as épinglée est la bonne. compare-la toi-même aux lignes du registre des témoins, indiquées sur la page des clés. elle ne porte que sur le registre, pas sur les logiciels que les fiches désignent.

m74727573742e636f70792e76657269667972656c65617365636865636b736f6e6576327265636f7264697477616c6b7366726f6d796f = verify-release vérifie une fiche v2. il parcourt le registre depuis ta racine épinglée jusqu’à la fiche. il contrôle la signature propre à la fiche avec les clés que le registre autorise. puis il récupère chaque fichier désigné à l’URL consignée et compare les octets reçus à la taille et au sha256 consignés. si la vérification réussit, les fichiers que tu as reçus à cet instant sont les octets que sol pbc a consignés pour cette version. cela ne te dit pas que le logiciel est sûr, ni qu’un build que tu as déjà correspond à ces octets. compare toi-même le sha256 de ta copie à celui de la fiche.

m74727573742e636f70792e7765636f756c646e74636f6d706c657465746865636865636b757375616c6c79616e6574776f726b6f7261 = nous n’avons pas pu terminer la vérification, généralement à cause d’un problème de réseau ou de disponibilité de notre côté. cela se distingue d’un échec de vérification et ne prouve pas que la fiche est incorrecte.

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

m74727573742e646961672e6f70657261746f726465636973696f6e32303236303831323138 = décision de l’opérateur, 2026-08-12/18

m74727573742e646961672e6f70657261746f726465636973696f6e323032363038313231387075626c69636174696f6e697364656c6962 = décision de l’opérateur, 2026-08-12/18 : publication délibérément suspendue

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
    [one] { NUMBER($count, useGrouping: 0) } lien exact ci-dessous
    [many] { NUMBER($count, useGrouping: 0) } de liens exacts ci-dessous
   *[other] { NUMBER($count, useGrouping: 0) } liens exacts ci-dessous
}

m74727573742e686f6d652e7265676973746572726f77_v656d707479 = publication suspendue · aucune fiche dans ce registre

m74727573742e686f6d652e7265676973746572726f77_v6861737265636f7264 = publication suspendue · dernière version consignée { $version } (publiée le { $date })

m74727573742e686f6d652e7665726966796c656164_v7631 = comment vérifier une fiche toi-même

m74727573742e686f6d652e7665726966796c656164_v7632 = comment vérifier toi-même ce qui figure ici

m74727573742e6b6579732e6c696e6b6c6162656c_v7631 = la clé publique

m74727573742e6b6579732e6c696e6b6c6162656c_v7632 = les clés de signature

m74727573742e6b6579732e6e616d65646173657870656374656461746275696c6474696d65 = nommé comme attendu à la génération

m74727573742e6b6579732e726f6f74696e74726f = { $i18nCategory ->
    [one] voici la racine de signature v2 de sol pbc, version { $root_version } : un identifiant de clé, et cette clé signe seule. la racine est renouvelée chaque année et toutes les lignes précédentes du registre des témoins restent publiées.
    [many] voici la racine de signature v2 de sol pbc, version { $root_version } : { NUMBER($key_count, useGrouping: 0) } d’identifiants de clé. { NUMBER($threshold, useGrouping: 0) } clés doivent signer. la racine est renouvelée chaque année et toutes les lignes précédentes du registre des témoins restent publiées.
   *[other] voici la racine de signature v2 de sol pbc, version { $root_version } : { NUMBER($key_count, useGrouping: 0) } identifiants de clé. { NUMBER($threshold, useGrouping: 0) } clés doivent signer. la racine est renouvelée chaque année et toutes les lignes précédentes du registre des témoins restent publiées.
}

m74727573742e6b6579732e74686570696e6e6564726f6f74696e7468657075626c696376657269666965727265706f7369746f7279 = la racine épinglée dans le dépôt public du vérificateur

m74727573742e6b6579732e7468657769746e6573736c6f676f6e736f6c7062636f7267 = le registre des témoins sur solpbc.org

m74727573742e706167652e61626f7574746869737265676973746572 = à propos de ce registre

m74727573742e706167652e61626f75747468697372656769737465727472757374736f6c73746f6e65617070 = à propos de ce registre — trust.solstone.app

m74727573742e706167652e61636365707465646578697430 = { "ACCEPTED" }, code de sortie 0

m74727573742e706167652e616363657074656472656c656173657265636f72646578697430 = { "accepted release record" }, code de sortie 0

m74727573742e706167652e616374697665 = actif

m74727573742e706167652e616c676f726974686d = algorithme

m74727573742e706167652e617574686f72697a6174696f6e706f6c696379 = politique d’autorisation

m74727573742e706167652e6261636b746f746865736f6674776172657265676973746572 = retour au registre des logiciels

m74727573742e706167652e62726561646372756d62 = fil d’Ariane

m74727573742e706167652e6275696c64616e64766572696669636174696f6e7265706f72746964 = rapport de compilation et de vérification, { $id }

m74727573742e706167652e636861696e6c656467657264657269766564 = registre dérivé de la chaîne

m74727573742e706167652e636861696e706f736974696f6e = position dans la chaîne

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e6365 = appareil de traitement confidentiel

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726431363330626634707562 = fiche de l’appareil de traitement confidentiel, 1630bf4 : publiée

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438626438313733707562 = fiche de l’appareil de traitement confidentiel, 8bd8173 : publiée

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438653432393164707562 = fiche de l’appareil de traitement confidentiel, 8e4291d : publiée

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726439393638633231707562 = fiche de l’appareil de traitement confidentiel, 9968c21 : publiée

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e6777686974657061706572 = confidential processing in solstone: how your journal checks the service before it sends (livre blanc sur la sécurité, PDF)

m74727573742e706167652e636f756c646e6f7472756e6578697432 = exécution impossible, code de sortie 2

m74727573742e706167652e6375726c6f7266657463686661696c73 = curl ou fetch échoue

m74727573742e706167652e6465677261646564 = dégradé

m74727573742e706167652e65643235353139 = ed25519

m74727573742e706167652e656e747279736861323536 = sha256 de l’entrée

m74727573742e706167652e656e7472797369676e6174757265 = signature de l’entrée

m74727573742e706167652e65787065637465647265636f72646d697373696e67 = fiche attendue manquante

m74727573742e706167652e66696e6765727072696e74 = empreinte

m74727573742e706167652e666f6f746572 = pied de page

m74727573742e706167652e66726573686e657373617373657274696f6e = déclaration d’actualité

m74727573742e706167652e66756c6c7075626c69636b657974657874 = texte intégral de la clé publique

m74727573742e706167652e676f646565706572 = aller plus loin

m74727573742e706167652e686f6d65 = accueil

m74727573742e706167652e696d6d757461626c65656e747279 = entrée immuable

m74727573742e706167652e6973737565646174 = émis le

m74727573742e706167652e697373756574696d65 = heure d’émission

m74727573742e706167652e6b657973 = clés

m74727573742e706167652e6b6579737472757374736f6c73746f6e65617070 = clés — trust.solstone.app

m74727573742e706167652e6c6162656c636f756e74 = { $label } (×{ NUMBER($count, useGrouping: 0) })

m74727573742e706167652e6c61746573747265636f72646564 = dernière version consignée

m74727573742e706167652e6c61746573747265636f7264656472656c65617365 = dernière version consignée

m74727573742e706167652e6c696e7578 = linux

m74727573742e706167652e6d6163 = mac

m74727573742e706167652e6d61696e6e617669676174696f6e = navigation principale

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865656e747279 = signature minisign de l’entrée

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865706f696e746572 = signature minisign du pointeur

m74727573742e706167652e6d697373696e677375626a656374 = sujet manquant

m74727573742e706167652e6d757461626c656c6174657374706f696e746572 = pointeur modifiable vers la dernière version

m74727573742e706167652e6e616d6573616e64 = { $items }

m74727573742e706167652e6e616d65736974656d = { $head }, { $tail }

m74727573742e706167652e6e616d657370616972 = { $first } et { $last }

m74727573742e706167652e6e617469766570726f6f667265636569707473 = justificatifs de vérification native

m74727573742e706167652e6e6f65766964656e63656f626a65637461746e616d65 = aucun objet de preuve à { $name }

m74727573742e706167652e6e6f7075626c69736864617465 = aucune date de publication

m74727573742e706167652e6e6f7265636f7264 = aucune fiche

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e = aucune fiche pour cette version

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e7472757374736f6c73746f6e65617070 = aucune fiche pour cette version — trust.solstone.app

m74727573742e706167652e6e6f7265636f726473696e746869737265676973746572 = aucune fiche dans ce registre

m74727573742e706167652e6e6f7265636f7264776173636f6e7374727563746564666f727468697370726f64756374 = aucune fiche n’a été construite pour ce produit

m74727573742e706167652e6e6f74617261776c696e6b = pas un lien brut

m74727573742e706167652e6e6f74636865636b656462656361757365746865746970656e747279697473656c66636f756c646e6f7462 = non vérifié, car la dernière entrée elle-même n’a pas pu être construite

m74727573742e706167652e6e6f74666f756e647472757374736f6c73746f6e65617070 = introuvable — trust.solstone.app

m74727573742e706167652e6f7574636f6d65 = résultat

m74727573742e706167652e70696e6e6564726f6f74 = racine épinglée

m74727573742e706167652e706f696e7465727369676e6174757265 = signature du pointeur

m74727573742e706167652e706f6c696379736861323536 = sha256 de la politique

m74727573742e706167652e70726f64756374 = produit

m74727573742e706167652e70726f6475637473 = produits

m74727573742e706167652e70726f647563747472757374736f6c73746f6e65617070 = { $product } — { "trust.solstone.app" }

m74727573742e706167652e70726f6475637476657273696f6e7472757374736f6c73746f6e65617070 = { $product } { $version } — { "trust.solstone.app" }

m74727573742e706167652e72617765766964656e6365 = preuves brutes

m74727573742e706167652e7261776b657966696c65 = fichier de clé brut

m74727573742e706167652e726177726f6f7466696c65 = fichier de racine brut

m74727573742e706167652e72656164696e67746865726573756c74 = lire le résultat

m74727573742e706167652e7265636f7264 = fiche

m74727573742e706167652e7265636f726465646279746573 = octets consignés

m74727573742e706167652e7265636f726470726f64756374 = produit de la fiche

m74727573742e706167652e72656a6563746564657869743131 = { "REJECTED" }, code de sortie 1

m74727573742e706167652e72656a6563746564657869743132 = { "rejected:" }, code de sortie 1

m74727573742e706167652e72656c656173656d616e696665737473 = manifestes de publication

m74727573742e706167652e72656c656173657265636f7264 = fiche de publication

m74727573742e706167652e72657469726564 = retiré

m74727573742e706167652e726f6f7466696c65736861323536 = sha256 du fichier de racine

m74727573742e706167652e726f6f746b6579696473 = identifiants des clés de la racine

m74727573742e706167652e726f6f7476657273696f6e = version de la racine

m74727573742e706167652e73657173657167656e65736973 = { "seq" } { NUMBER($seq, useGrouping: 0) } origine

m74727573742e706167652e73657173657170726576696f757376657273696f6e = { "seq" } { NUMBER($seq, useGrouping: 0) } · version précédente { $version }

m74727573742e706167652e7368613235366469676573746c656e6774686279746573 = { $i18nCategory ->
    [one] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } octet
    [many] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } d’octets
   *[other] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } octets
}

m74727573742e706167652e7369676e61747572656661696c73746f766572696679 = la signature ne passe pas la vérification

m74727573742e706167652e7369676e61747572657665726966696573 = la signature passe la vérification

m74727573742e706167652e7369676e65646c6564676572656e747279 = entrée signée du registre

m74727573742e706167652e7369676e6564706f696e746572 = pointeur signé

m74727573742e706167652e7369676e65647265636f726464737365656e76656c6f7065696e73696465 = fiche signée (contient une enveloppe DSSE)

m74727573742e706167652e7369676e65726b6579696473 = identifiants des clés des signataires

m74727573742e706167652e7369676e696e676b6579 = clé de signature

m74727573742e706167652e7369676e696e676b6579736574 = jeu de clés de signature

m74727573742e706167652e7369676e696e677468726573686f6c64 = seuil de signature

m74727573742e706167652e736b6970746f636f6e74656e74 = aller au contenu

m74727573742e706167652e736f667477617265 = logiciels

m74727573742e706167652e736f6674776172657075626c69636174696f6e726567697374657273756d6d617279 = résumé du registre des publications logicielles

m74727573742e706167652e736f6674776172657265676973746572 = registre des logiciels

m74727573742e706167652e736f6674776172657472757374736f6c73746f6e65617070 = logiciels — trust.solstone.app

m74727573742e706167652e7374617465 = { $state }

m74727573742e706167652e737461747573 = état

m74727573742e706167652e7375626a656374 = sujet

m74727573742e706167652e74617267657470617468 = chemin de la cible

m74727573742e706167652e746172676574736861323536 = sha256 de la cible

m74727573742e706167652e746563686e6963616c6669656c6473 = champs techniques

m74727573742e706167652e746865636f6d6d616e64 = la commande

m74727573742e706167652e74686564657269766564636861696e6c6564676572 = le registre dérivé de la chaîne

m74727573742e706167652e7468656a6f75726e616c737265636f726473 = les fiches du journal

m74727573742e706167652e7468657265676973746572617461676c616e6365 = le registre en bref

m74727573742e706167652e746865736f6674776172657265676973746572 = le registre des logiciels

m74727573742e706167652e7468697369736e6f746173746174656d656e7461626f7574616e797265636f7264746865726177657669 = cela ne dit rien sur une fiche en particulier. les preuves brutes restent sur transparency.solstone.app.

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473 = ce portail ne peut pas présenter les fiches en conflit

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473747275737473 = ce portail ne peut pas présenter les fiches en conflit — trust.solstone.app

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74746865726567697374657272696768746e6f77 = ce portail ne peut pas présenter le registre pour le moment

m74727573742e706167652e746869737265636f7264636f756c646e6f746265636f6e73747275637465646e6f6669656c647366726f6d = impossible de construire cette fiche. aucun champ du contenu qui a échoué ne s’affiche.

m74727573742e706167652e7468726573686f6c646f666b6579636f756e74 = { NUMBER($threshold, useGrouping: 0) } sur { NUMBER($key_count, useGrouping: 0) }

m74727573742e706167652e74696d657374616d70726f6c65 = rôle d’horodatage

m74727573742e706167652e7472757374706f7274616c686f6d65 = accueil du portail de confiance

m74727573742e706167652e7472757374736f6c73746f6e65617070 = trust.solstone.app

m74727573742e706167652e74776f7265636f7264737265736f6c766564746f74686573616d65726f7574656c6566746c656674766572 = deux fiches mènent à la même route : { $left } { $left_version } et { $right } { $right_version }. aucune des deux ne s’affiche.

m74727573742e706167652e756e617661696c61626c65 = indisponible

m74727573742e706167652e756e617661696c61626c65726561736f6e = indisponible { $reason }

m74727573742e706167652e756e617661696c61626c657472757374736f6c73746f6e65617070 = indisponible — trust.solstone.app

m74727573742e706167652e7631746970746f666972737476327265636f7264 = de la dernière fiche v1 à la première fiche v2

m74727573742e706167652e76616c6964 = valide

m74727573742e706167652e766572696679 = vérifier

m74727573742e706167652e766572696679617265636f7264796f757273656c66 = vérifier une fiche toi-même

m74727573742e706167652e766572696679746869737265636f7264796f757273656c66 = vérifier cette fiche toi-même

m74727573742e706167652e7665726966797472757374736f6c73746f6e65617070 = vérifier — trust.solstone.app

m74727573742e706167652e76657269667977686174697368657265796f757273656c66 = vérifier toi-même ce qui figure ici

m74727573742e706167652e76657273696f6e76657273696f6e = version { $version }

m74727573742e706167652e7669657770726f64756374 = voir { $product }

m74727573742e706167652e7765646f6e7468617665617061676561747468617461646472657373 = nous n’avons pas de page à cette adresse

m74727573742e706167652e7768617469746d65616e73 = ce que ça veut dire

m74727573742e706167652e7768617474686973646f65736e6f7470726f7665 = ce que cela ne prouve pas

m74727573742e706167652e776861747468697370726f766573 = ce que cela prouve

m74727573742e706167652e776879636f76657261676569737374617465646e6f74696d706c696564 = pourquoi la couverture est énoncée, pas implicite

m74727573742e706167652e77696e646f7773 = windows

m74727573742e7069636b65722e62726f77736572 = langue du navigateur

m74727573742e7069636b65722e63757272656e74 = langue : { $language }

m74727573742e7069636b65722e6c6162656c = langue

m74727573742e70726f647563742e7265636f7264756e617661696c61626c65 = la fiche de la version { $version } n’a pas pu être vérifiée ({ $reason }). aucune de ses affirmations n’est donc affichée ici.

m74727573742e70726f647563742e73756d6d617279656d707479 = ce registre ne contient aucune fiche signée pour { $product }.

m74727573742e70726f647563742e73756d6d6172796661696c6564 = aucune fiche pour { $product } n’a pu être construite à partir de ce registre.

m74727573742e70726f647563742e73756d6d6172796a6f75726e616c636f756e74 = { $i18nCategory ->
    [one] ce registre contient { NUMBER($count, useGrouping: 0) } fiche signée de la publication du journal de solstone, version { $version }, publiée le { $date }.
    [many] ce registre contient { NUMBER($count, useGrouping: 0) } de fiches signées des publications du journal de solstone, la plus récente étant la version { $version }, publiée le { $date }.
   *[other] ce registre contient { NUMBER($count, useGrouping: 0) } fiches signées des publications du journal de solstone, la plus récente étant la version { $version }, publiée le { $date }.
}

m74727573742e70726f647563742e73756d6d6172796e6f76317632756e636865636b6564 = aucune fiche v1 n’est répertoriée pour { $product } ; le registre v2 n’a pas pu être vérifié.

m74727573742e70726f647563742e73756d6d6172796e6f76616c69647632 = aucune fiche v1 n’est répertoriée pour { $product } ; voir les entrées v2 ci-dessous.

m74727573742e70726f647563742e73756d6d6172797469706661696c6564 = la dernière fiche pour { $product } n’a pu être construite à partir de ce registre.

m74727573742e70726f647563742e73756d6d617279746970696e76616c6964 = la fiche pour { $product } ({ $version }) n’a pas passé la vérification à la génération de cette page. voir le motif ci-dessous dans vérification.

m74727573742e70726f647563742e73756d6d617279746970756e617661696c61626c65 = la fiche pour { $product } ({ $version }) n’a pas pu être vérifiée à la génération de cette page. voir le motif ci-dessous dans vérification.

m74727573742e70726f647563742e73756d6d61727976316661696c6564 = une fiche v1 pour { $product } n’a pu être construite à partir de ce registre.

m74727573742e70726f647563742e76657273696f6e73756d6d6172796672657368 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. le pointeur d’actualité du produit, signé séparément, est valide jusqu’au { $valid_until }. la fiche et sa signature ont été vérifiées à la génération de cette page.

m74727573742e70726f647563742e76657273696f6e73756d6d617279696e76616c6964 = cette entrée pour { $product } { $version } n’a pas passé la vérification à la génération de cette page. voir le motif ci-dessous dans vérification.

m74727573742e70726f647563742e76657273696f6e73756d6d617279756e617661696c61626c65 = cette entrée pour { $product } { $version } n’a pas pu être vérifiée à la génération de cette page. voir le motif ci-dessous dans vérification.

m74727573742e736f6674776172652e6a6f75726e616c706c6174666f726d73 = la dernière fiche du journal, { $version }, désigne des fichiers pour { $platforms }.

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

m74727573742e766f6361622e6166696c656469646e6f746d617463686974737369676e65646465736372697074696f6e = un fichier ne correspondait pas à sa description signée

m74727573742e766f6361622e6166696c656469646e6f747061727365 = un fichier n’a pas pu être analysé

m74727573742e766f6361622e616e6f6c64657276657273696f6e7761737365727665647468616e6f6e65616c72656164797365656e = une version antérieure à celle déjà vue a été servie

m74727573742e766f6361622e617369676e61747572656469646e6f74636865636b6f7574 = une signature n’a pas passé la vérification

m74727573742e766f6361622e6173736572746564756e74696c = déclaré jusqu’à

m74727573742e766f6361622e6176316f626a6563746469646e6f746d617463687468656d616e6966657374 = un objet v1 ne correspondait pas au manifeste

m74727573742e766f6361622e636f756c646e6f746265636865636b6564 = vérification impossible

m74727573742e766f6361622e6469646e6f74766572696679 = n’a pas passé la vérification

m74727573742e766f6361622e65766964656e636566726573686e657373 = actualité des preuves

m74727573742e766f6361622e65787069726564 = expiré

m74727573742e766f6361622e66726f6d616e7972656c656173657372617765766964656e63657461626c65646f776e6c6f61646c6564676572 = dans le tableau des preuves brutes de n’importe quelle version, télécharge ledger-entry.json, ledger-entry.json.minisig et le fichier de clé épinglé indiqué sur /keys/. lance ensuite la commande :

m74727573742e766f6361622e6974737369676e696e676b657969736d61726b6564636f6d70726f6d69736564696e746865706f6c696379 = la politique indique que sa clé de signature est compromise

m74727573742e766f6361622e6d6574686f64316176317265636f7264776974686d696e697369676e = méthode 1 : une fiche v1, avec minisign

m74727573742e766f6361622e6d6574686f643274686576327265676973746572776974687665726966797632 = méthode 2 : le registre v2, avec verify-v2

m74727573742e766f6361622e6d6574686f64336f6e6576327265636f72647769746876657269667972656c65617365 = méthode 3 : une fiche v2, avec verify-release

m74727573742e766f6361622e6d696e697369676e766d6c6564676572656e7472796a736f6e7066696c656e616d65786c6564676572656e = { "minisign -Vm ledger-entry.json -p " }{ $filename }{ " -x ledger-entry.json.minisig" }

m74727573742e766f6361622e6e6f7265636f7264796574 = aucune fiche pour l’instant

m74727573742e766f6361622e6e6f74617474656d70746564 = aucune tentative

m74727573742e766f6361622e6e6f7474696d65626f756e64 = non lié au temps

m74727573742e766f6361622e6f6e656f666974737369676e656476616c696469747977696e646f7773686164706173736564 = une de ses périodes de validité signées avait expiré

m74727573742e766f6361622e706172746f667468657265676973746572636f756c646e6f746265666574636865646f72636865636b6564 = impossible de récupérer ou de vérifier une partie du registre

m74727573742e766f6361622e706175736564 = en pause

m74727573742e766f6361622e7075626c69636174696f6e = publication

m74727573742e766f6361622e72656275696c64 = reconstruction

m74727573742e766f6361622e7265676973746572 = ▤ registre

m74727573742e766f6361622e72656c6561736574696d656c696e65 = chronologie des publications

m74727573742e766f6361622e73617665746865726177726f6f7466696c656c696e6b65646f6e6b6579736173747566726f6f746a73 = enregistre à l’identique le fichier de racine brut indiqué sur /keys/ sous le nom tuf-root.json. cette copie est ta racine épinglée. avant de l’utiliser, compare-la au registre des témoins : repère la ligne sha256 qui indique la valeur signed.version de ta copie et compare son empreinte au sha256 des octets de ta copie. compare les identifiants de clé que ta copie indique pour le rôle racine à la ligne d’identifiants de clé la plus proche au-dessus. vérifie enfin qu’aucune ligne ne porte de version supérieure : le registre conserve la ligne de chaque version antérieure, mais la copie épinglée n’en contient qu’une. lance ensuite la commande :

m74727573742e766f6361622e7369676e61747572656469646e6f74766572696679 = la signature n’a pas passé la vérification

m74727573742e766f6361622e7369676e6564 = ✓ signé

m74727573742e766f6361622e7369676e696e676b657973 = clés de signature

m74727573742e766f6361622e736f6c70626373617973 = ◆ sol pbc déclare

m74727573742e766f6361622e736f6c73746f6e65666f726c696e7578 = solstone pour linux

m74727573742e766f6361622e736f6c73746f6e65666f726d61636f73 = solstone pour macos

m74727573742e766f6361622e736f6c73746f6e65666f72746d7578 = solstone pour tmux

m74727573742e766f6361622e736f6c73746f6e65666f7277696e646f7773 = solstone pour windows

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a31 = { "solstone-transparency verify-release --root tuf-root.json --product PRODUCT --version VERSION --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a32 = { "solstone-transparency verify-release --root tuf-root.json --product " }{ $product }{ " --version " }{ $version }{ " --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e63797665726966797632726f6f74747566726f6f746a736f6e6d = { "solstone-transparency verify-v2 --root tuf-root.json --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e746865636865636b6572736f776e736176656473746174656469646e6f74726561646261636b = impossible de relire l’état enregistré par le vérificateur

m74727573742e766f6361622e746865636865636b7265706f72746564726561736f6e = la vérification a signalé "{ $reason }"

m74727573742e766f6361622e7468656a6f75726e616c = le journal

m74727573742e766f6361622e7468657265636f7264646f65736e6f746e616d657768617469747761737075626c69736865646173 = la fiche n’indique pas sous quel nom elle a été publiée

m74727573742e766f6361622e746865726f6f7473726f6c6573657475706469646e6f74636865636b6f7574 = la configuration des rôles de la racine n’a pas passé la vérification

m74727573742e766f6361622e7468657369676e696e676b65797761736e6f74617574686f72697a6564666f72746869737265636f7264 = la clé de signature n’était pas autorisée pour cette fiche

m74727573742e766f6361622e74686576317369676e696e676b6579 = la clé de signature v1

m74727573742e766f6361622e74686576327369676e696e67726f6f74 = la racine de signature v2

m74727573742e766f6361622e7468657769746e6573736c6f676c696e6573666f7274686973726f6f74 = les lignes du registre des témoins pour cette racine

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. comme elle n’est pas la dernière entrée de la chaîne v1, elle n’a pas de période d’actualité qui lui soit propre. seule la dernière entrée en a une. sa signature reste identique à celle publiée et peut être vérifiée aujourd’hui.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. les entrées dépassées comme celle-ci n’ont pas de période d’actualité qui leur soit propre. seule la dernière entrée de la chaîne porte une déclaration d’actualité signée séparément. la signature propre à cette entrée reste identique à celle publiée et peut être vérifiée indépendamment aujourd’hui.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736833 = voici la fiche signée pour { $product } { $version }, publiée le { $published_utc }. c’est la dernière entrée de la chaîne, mais son pointeur d’actualité, signé séparément, n’a pas pu être vérifié ({ $reason }). cela porte sur cette vérification, pas sur la signature propre à l’entrée. cette signature reste identique à celle publiée et peut être vérifiée indépendamment aujourd’hui.

m74727573742e766f6361622e746869737061676573686f77736f6e65666163747261746865727468616e666f7572736570617261746561 = cette page présente un seul fait au lieu de quatre axes : en l’absence de fiches, il n’y a aucune période d’actualité, rien à vérifier et rien à reconstruire.

m74727573742e766f6361622e74686973706f7274616c6973666f72616c6c6f66736f6c73746f6e656e6f746f6e6c797468656a6f7572 = ce portail concerne tout solstone, pas seulement le journal. les produits y figurent au fur et à mesure que sol pbc publie leurs fiches de publication. quand un produit répertorié n’a pas de fiche, c’est indiqué.

m74727573742e766f6361622e76317265636f7264 = fiche v1

m74727573742e766f6361622e763172656c6561736574696d656c696e65636c6f736564636861696e = chronologie des publications v1 (chaîne close)

m74727573742e766f6361622e76327265636f7264 = fiche v2

m74727573742e766f6361622e763272656769737465726e6f74636865636b6564 = registre v2 non vérifié

m74727573742e766f6361622e763272656c656173657265636f726473 = fiches de publication v2

m74727573742e766f6361622e766572696669636174696f6e = vérification

m74727573742e766f6361622e7665726966696572 = ⟳ vérificateur

m74727573742e766f6361622e776861747468657265636f726473617973697470726f766573 = ce que la fiche dit prouver

m74727573742e766f6361622e7768617474686576317265636f726473646f6e6f7470726f7665 = ce que les fiches v1 ne prouvent pas

m74727573742e766f6361622e7768617474686576317265636f72647370726f7665 = ce que les fiches v1 prouvent

m74727573742e766f6361622e7769746874686573616d6570696e6e6564747566726f6f746a736f6e6e616d657468657265636f726462 = avec le même tuf-root.json épinglé, désigne la fiche par l’identifiant du produit et la version tels qu’ils figurent dans son chemin software/PRODUCT/VERSION, sans utiliser son nom d’affichage. lance ensuite la commande :

m74727573742e77686974657061706572732e636f6c756d6e646573637269626573 = décrit le service au

m74727573742e77686974657061706572732e636f6c756d6e7075626c6973686564 = publiée le

m74727573742e77686974657061706572732e636f6c756d6e736861323536 = SHA-256

m74727573742e77686974657061706572732e636f6c756d6e76657273696f6e = version

m74727573742e77686974657061706572732e63757272656e7476657273696f6e = { $version } (actuelle)

m74727573742e77686974657061706572732e666f6f746e6f7465 = la version { $version } est la première version publique. pour vérifier une copie, compare son SHA-256 à celui indiqué ici.

m74727573742e77686974657061706572732e68656164696e67 = livres blancs

m74727573742e77686974657061706572732e686f6d656c696e6b = toutes les versions publiques de ce livre blanc

m74727573742e77686974657061706572732e6c656164 = nous mettons ce livre blanc à jour quand le service change. les versions antérieures restent ici telles que nous les avons publiées, pour que tu puisses toujours lire la version à laquelle renvoie un autre document. chacune décrit le service tel qu’il était à sa date, et une partie de ce qu’elle dit n’est plus vraie.

m74727573742e77686974657061706572732e70617065727469746c65 = confidential processing in solstone: how your journal checks the service before it sends

m74727573742e77686974657061706572732e7265616463757272656e74 = lire la version actuelle (version { $version }, PDF)

m74727573742e77686974657061706572732e7469746c65 = livres blancs — trust.solstone.app

