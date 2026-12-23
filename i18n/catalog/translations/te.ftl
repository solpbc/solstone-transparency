trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = { $when } వరకు ప్రకటించారు

trust.axis.detail = వివరం

trust.axis.freshuntilwhen = { $when } వరకు తాజాగా ఉంది

trust.axis.howthiswaschecked = ఎలా తనిఖీ చేశారు

trust.axis.item = అంశం

trust.axis.key = కీ

trust.axis.notesha256digestbyteslength = { $length ->
    [one] { $note } { $tok } { $digest } · { $length } బైట్
   *[other] { $note } { $tok } { $digest } · { $length } బైట్లు
}

trust.axis.raw = అసలు ఆధారం

trust.axis.signed = సంతకం అయింది

trust.axis.signedwhen = సంతకం: { $when }

trust.axis.stamp = గడువు ముగిసింది: { $when }

trust.axis.verified = ధృవీకరించబడింది

trust.axis.verifiedwhen = ధృవీకరణ తేదీ: { $when }

trust.chrome.backto = తిరిగి వెళ్లండి: { $product }

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = v1 రిలీజ్ నమోదులను v2 రూట్‌కు జోడించే మానిఫెస్ట్‌ను ఈ పేజీని బిల్డ్ చేసినప్పుడు ధృవీకరించలేకపోయారు ({ $reason }). తనిఖీ అక్కడే ఆగింది. ఇది ఏ v1 నమోదు గురించిన తీర్పూ కాదు. ప్రతి నమోదు తనిఖీ దాని పేజీలో ఉంది.

trust.copy.arecordofproductversionwasexpectedbasisandi = { $product } { $version } నమోదు ఉంటుందని భావించాం ({ $basis }). అది ఈ రిజిస్టర్‌లో లేదు. ఇది రిజిస్టర్‌లో లోటు మాత్రమే. రిలీజ్ గురించిన ఆధారం కాదు.

trust.copy.asignedvaliditywindowonthisregisterhadpassed = ఈ రిజిస్టర్‌పై సంతకం చేసి ప్రకటించిన చెల్లుబాటు గడువు { $date } నాటికి ముగిసింది. ఆ తేదీ తర్వాత నమోదులను మళ్ళీ తనిఖీ చేయలేదు. ఇది sol pbc ప్రకటన ఎంత పాతదో చెబుతుంది. ఏ నమోదు సంతకం గురించీ చెప్పదు.

trust.copy.eachproductbelowshowswhetherithasasignedrec = కింద ప్రతి ప్రాడక్ట్‌కు ఈ రిజిస్టర్‌లో v1 లేదా v2 సంతకం చేసిన నమోదు ఉందో చూపిస్తాం. ప్రతి నమోదు దానికి వర్తించే ఖచ్చితమైన ఫైల్‌లను చూపిస్తుంది. యాప్ స్టోర్‌ల ద్వారా అందించే యాప్‌లకు (ios, android) sol pbc ఆర్టిఫ్యాక్ట్ url లేదు, ఇక్కడ నమోదూ లేదు. అది ఆ బిల్డ్‌లు ఎలా అందుతాయో చెబుతుంది. వాటి గురించి మరో వాదన చేయదు. ప్రాడక్ట్ జాబితాలో లేకపోయినా, వెర్షన్‌కు నమోదు లేకపోయినా, ఏదీ రిలీజ్ కాలేదని నిర్ధారణ కాదు. ఈ రిజిస్టర్‌లో దానికి నమోదు లేదని మాత్రమే అర్థం.

trust.copy.everyrecordonthissiteissignedandyoucanchec = ఈ సైట్‌లోని ప్రతి నమోదుపై సంతకం ఉంది. దానితో పాటు మేము ప్రచురించే పబ్లిక్ కీతో సంతకాన్ని మీరే సరిచూడవచ్చు. సంతకం చెల్లితే, మేము సంతకం చేసినప్పటి నుంచి నమోదు మారలేదని అర్థం. సాఫ్ట్‌వేర్ సురక్షితమో, చెప్పినట్లే పనిచేస్తుందో అది చెప్పదు.

trust.copy.newestrecordedreleaseversionsigneddate = నమోదైన తాజా రిలీజ్ { $version } (సంతకం: { $date })

trust.copy.nonepublishedyet = ఇంకా ఏదీ ప్రచురించబడలేదు

trust.copy.publicationtothisregisterispausedrightnowby = ఈ రిజిస్టర్‌కు ప్రచురణను మేము ఇప్పుడు పాజ్ చేశాము, ఉద్దేశపూర్వక నిర్ణయం వల్ల, ఏ సంఘటన వల్లో సేవ ఆగిపోవడం వల్లో కాదు. మేము ప్రతి solstone ఉపరితలంపై ఒక సమన్వయ రిలీజ్‌ను అందించే వరకు sol pbc కొత్త సంతకం చేసిన నమోదులను నిలిపి ఉంచుతుంది, ఆ సమయంలో ప్రచురణను మేము మళ్ళీ సమీక్షిస్తాము. ఇక్కడ ఇప్పటికే ప్రచురించిన ప్రతి నమోదూ ప్రచురణలోనే ఉంటుంది, మారదు, ఉన్నది ఉన్నట్లే ధృవీకరించవచ్చు.

trust.copy.publishingrecords = నమోదుల ప్రచురణ

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc v2 సంతకం రూట్‌ను సృష్టించింది, v1 రిలీజ్ నమోదులను దానిలో బంధించింది. దాని కింద ఇంకా ఏ రిలీజ్ నమోదూ ప్రచురించబడలేదు. ప్రతి v1 నమోదూ ప్రచురణలోనే ఉంటుంది, మారదు, v1 కీతో ఉన్నది ఉన్నట్లే ధృవీకరించవచ్చు.

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc v2 సంతకం రూట్‌ను సృష్టించింది, { $products } యొక్క v1 రిలీజ్ నమోదులను దానిలో బంధించింది; మిగిలిన v1 రిలీజ్ నమోదులు ఇంకా బంధించబడలేదు. దాని కింద ఇంకా ఏ రిలీజ్ నమోదూ ప్రచురించబడలేదు. ప్రతి v1 నమోదూ ప్రచురణలోనే ఉంటుంది, మారదు, v1 కీతో ఉన్నది ఉన్నట్లే ధృవీకరించవచ్చు.

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc v2 సంతకం రూట్‌ను సృష్టించింది. ప్రతి v1 నమోదూ ప్రచురణలోనే ఉంటుంది, మారదు, v1 కీతో ఉన్నది ఉన్నట్లే ధృవీకరించవచ్చు.

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc v2 సంతకం రూట్‌ను సృష్టించింది. దాని కింద ఇంకా ఏ రిలీజ్ నమోదూ ప్రచురించబడలేదు. ప్రతి v1 నమోదూ ప్రచురణలోనే ఉంటుంది, మారదు, v1 కీతో ఉన్నది ఉన్నట్లే ధృవీకరించవచ్చు.

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc తన సాఫ్ట్‌వేర్‌లో కొంతకు సంతకం చేసిన నమోదులను ప్రచురించింది, తప్పనిసరిగా అంతటికీ కాదు.

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc తన v2 సంతకం రూట్ కింద రిలీజ్ నమోదులను ప్రచురిస్తుంది. మొదటిది { $product } { $version }. సాఫ్ట్‌వేర్ పేజీ ఇక్కడ ఏ ప్రాడక్ట్‌లకు నమోదులు ఉన్నాయో పేర్కొంటుంది.

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = linux కోసం solstone మరియు windows కోసం solstone జర్నల్‌కు వేరుగా ఉన్నాయి; ఈ రిజిస్టర్ వాటి గురించి చూపించేది ఆ యాప్‌ల గురించి మాత్రమే.

trust.copy.solstoneisatrademarkofsolpbc = solstone sol pbc యొక్క ట్రేడ్‌మార్క్.

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = windows రిలీజ్‌కు మా రిజిస్టర్‌లో ఇప్పుడు సంతకం చేసిన నమోదు లేదని.

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = sol pbc ఈ ఖచ్చితమైన ఆర్టిఫ్యాక్ట్‌లను, వాటి డైజెస్ట్‌లను, వాటి రిలీజ్ తేదీని పేర్కొనే నమోదుపై సంతకం చేసిందని, గొలుసులో ప్రతి ఎంట్రీ దాని ముందు దానికి సరిగా లింక్ అయి ఉందని.

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = sol pbc ఈ రిలీజ్ యొక్క ఖచ్చితమైన ఆర్టిఫ్యాక్ట్‌లను, డైజెస్ట్‌లను, రిలీజ్ తేదీని పేర్కొనే నమోదుపై సంతకం చేసిందని.

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = నమోదులో పేరుతో, పరిమాణంతో, హాష్‌తో ఉన్న ఈ ఖచ్చితమైన ఆర్టిఫ్యాక్ట్‌లను చెప్పిన సమయంలో sol pbc సంతకం కీ అటెస్ట్ చేసిందని, ఈ ఎంట్రీ గొలుసులో దాని ముందు దానికి సరిగా లింక్ అయి ఉందని.

trust.copy.thatsolstonehasneverbeenreleasedforwindows = windows కోసం solstone ఎప్పుడూ రిలీజ్ కాలేదని.

trust.copy.thattheseareallthejournalversionsweverelease = మేము రిలీజ్ చేసిన జర్నల్ వెర్షన్‌లు ఇవే అని, లేదా నమోదు అయిన వెర్షన్ మీరు ఇప్పుడు నడుపుతున్నదే అని.

trust.copy.thatthesourcecodewepointtoproducedtheseexac = మేము చూపించే సోర్స్ కోడ్ ఈ ఖచ్చితమైన బైట్లను ఇచ్చిందని (అది మేము చేయని reproducible-build వాదన), లేదా ఇది ఇప్పుడు ఇన్‌స్టాల్ అయి ఉన్న, లేదా డౌన్‌లోడ్ చేసుకోవడానికి అందుబాటులో ఉన్న, వెర్షన్ అని.

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = మేము చేసిన linux రిలీజ్ ఇదొక్కటే అని, లేదా మీరు ఇప్పుడు నడుపుతున్నది ఇదే అని.

trust.copy.thecommandexited2becauseitcouldntreaditsinp = ఇన్‌పుట్‌లను చదవలేక కమాండ్ 2 కోడ్‌తో ముగిసింది. చాలా సందర్భాల్లో సమస్య పిన్ చేసిన రూట్ ఫైల్‌తో ఉంటుంది. తనిఖీ జరగలేదు. ఇది తనిఖీ విఫలమైనట్లూ కాదు, నమోదు గురించిన ఆధారమూ కాదు.

trust.copy.thecommandexited2becausethepinnedrootcouldnt = పిన్ చేసిన రూట్‌ను చదవలేక కమాండ్ 2 కోడ్‌తో ముగిసింది. తనిఖీ జరగలేదు. ఇది తనిఖీ విఫలమైనట్లూ కాదు, రిజిస్టర్ గురించిన ఆధారమూ కాదు.

trust.copy.thecommandprintedacceptedandexited0theregist = కమాండ్ { $tok } ను ప్రింట్ చేసి exit 0 తో ముగిసింది: తీసుకున్న రిజిస్టర్ మీ పిన్ చేసిన రూట్ అనుమతించే కీల సంతకంతో సరిపోలుతుంది, ప్రతి నమోదు బైట్లు సంతక వివరణతో సరిపోలుతాయి, మీరు నడిపినప్పుడు సంతకం చేసిన చెల్లుబాటు గడువేదీ దాటలేదు.

trust.copy.thecommandprintedacceptedreleaserecordandexit = కమాండ్ { $tok } ను ప్రింట్ చేసి exit 0 తో ముగిసింది: ఈ నమోదు మీ పిన్ చేసిన రూట్ ద్వారా ధృవీకరణ అయింది, దాని సంతకం అనుమతించిన కీతో సరిపోయింది, అది పేర్కొన్న ప్రతి ఫైల్ అందింది, నమోదైన పరిమాణం, { $tok2 } తో సరిపోలింది.

trust.copy.thecommandprintedrejectedwithareasonandexite1 = కమాండ్ కారణంతో { $tok } ను ప్రింట్ చేసి exit 1 తో ముగిసింది; ఆ కారణాన్ని చదవండి. "{ $tok2 }" అంటే sol pbc సంతకం చేసిన చెల్లుబాటు గడువుల్లో ఒకటి ముగిసిందని అర్థం (ఇది sol pbc ప్రకటన గురించిన వాస్తవం, ఏ నమోదు సంతకం గురించీ కాదు). "{ $tok3 }" లేదా "{ $tok4 }" అంటే ఆబ్జెక్ట్ అందలేదని, తనిఖీ పూర్తి కాలేదని అర్థం. "{ $tok5 }" రిజిస్టర్ కాకుండా మీ కంప్యూటర్‌లోని ఫైల్‌ను చూపిస్తుంది; "{ $tok6 }" అంటే ఫైల్‌ను చదవడం సాధ్యం కాలేదని లేదా అది పార్స్ కాలేదని అర్థం; వివరాల పంక్తి ఫీల్డ్‌ను పేర్కొంటుంది, ఫైల్‌ను ప్రతిసారీ కాదు, కనుక మొదటిసారి నడిపేటప్పుడు మీరు సేవ్ చేసిన రూట్ ఫైల్‌ను ముందుగా సరిచూడండి. మరో కారణం వస్తే { $tok7 } అందించినది తనిఖీలో నెగ్గలేదని అర్థం.

trust.copy.thecommandprintedrejectedwithareasonandexite2 = కమాండ్ కారణంతో { $tok } ను ప్రింట్ చేసి exit 1 తో ముగిసింది; ఆ కారణాన్ని చదవండి. { $tok2 } అంటే మీరు టైప్ చేసిన ఉత్పత్తి ID లేదా వెర్షన్ చెల్లుబాటు అయ్యే పేరు కాదని అర్థం; { $tok3 } అంటే ఆ ఉత్పత్తి ID, వెర్షన్ కింద ఏ నమోదూ లేదని అర్థం, ఇది రిజిస్టర్ లోటు మాత్రమే తప్ప రిలీజ్ గురించిన ఆధారం కాదు. ట్రస్ట్-స్టోర్ కారణం మీ కంప్యూటర్‌లోని ఫైల్‌ను సూచిస్తుంది. fetch కారణం అంటే ఫైల్ అందలేదని, తనిఖీ పూర్తి కాలేదని అర్థం. { $tok4 } కు పద్ధతి 2 లో ఉన్న అర్థమే ఇక్కడా వర్తిస్తుంది. ఇక్కడ చూపిన కమాండ్‌తో మరో కారణం ఏదైనా వస్తే, రిజిస్టర్, నమోదు లేదా అది పేర్కొన్న ఫైల్ మీకు అందిన రూపంలో తనిఖీలో నెగ్గలేదని అర్థం.

trust.copy.thedistributedfilesthemselvesarenthostedonthi = పంపిణీ చేసిన ఫైల్‌లు ఈ ఆధార పేజీలో హోస్ట్ చేయబడవు. వాటి పేర్లు, డైజెస్ట్‌లు పైన సంతకం చేసిన నమోదులో ఉన్నాయి. మీ దగ్గరున్న ఫైల్‌కు హాష్ లెక్కించి ఇక్కడి డైజెస్ట్‌తో పోల్చి ధృవీకరించండి. దానికి లింక్ తెరవాల్సిన అవసరం లేదు.

trust.copy.theproductsbelowaretheoneswevepublishedatle = కింద ఉన్న ప్రాడక్ట్‌లలో ప్రతిదానికీ కనీసం ఒక సంతకం చేసిన నమోదును ప్రచురించాం. ఏ ప్రాడక్ట్ జాబితాలో లేకపోయినా, నమోదైన రెండు వెర్షన్‌ల మధ్య లోటు ఉన్నా, ఏదీ రిలీజ్ కాలేదని నిర్ధారణ కాదు. మా రిజిస్టర్‌లో దానికి నమోదు లేదని మాత్రమే అర్థం.

trust.copy.therearethreewaystocheckwhatisherev1record = ఇక్కడ ఉన్నదాన్ని సరిచూడడానికి మూడు మార్గాలు ఉన్నాయి. v1 నమోదులు minisign మరియు v1 కీతో తనిఖీ చేయబడతాయి; v2 రిజిస్టర్ మొత్తాన్ని verify-v2 పిన్ చేసిన v2 రూట్‌తో పోల్చి తనిఖీ చేస్తుంది; ఒక v2 నమోదు verify-release ద్వారా తనిఖీ చేయబడుతుంది, అది నమోదు సొంత సంతకాన్ని కూడా తెరుస్తుంది, అది పేర్కొన్న ఫైల్‌లను తెస్తుంది. ప్రతి నమోదు పేజీ అది ఏ గొలుసుకు చెందుతుందో చెబుతుంది.

trust.copy.therecordforversiondidnotverifyreasonsonoth = { $version } నమోదును ధృవీకరించలేకపోయారు ({ $reason }). అందుకే అది చేసే వాదనలు ఏవీ ఇక్కడ చూపించలేదు.

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = నమోదు ఏమి రుజువు చేస్తుందో, ఏమి రుజువు చేయదో చెబుతుంది; కింద ఉన్న రెండు జాబితాలూ సంతకం చేసిన నమోదు నుండి, ఉన్న మాటలు ఉన్నట్లే చూపబడతాయి.

trust.copy.theregistermovesfromthev1tipprevtothefirst = రిజిస్టర్ చివరి v1 నమోదు { $prev } నుంచి మొదటి v2 నమోదు { $next }కు వెళుతుంది. మధ్యలోని వెర్షన్‌లకు ఇక్కడ నమోదు లేదు. అది రిజిస్టర్ గురించిన సమాచారం మాత్రమే. ఏది రిలీజ్ అయిందో అది చెప్పదు.

trust.copy.theresnorecordhereforthatversionthatisntevi = ఆ వెర్షన్‌కు ఇక్కడ నమోదు లేదు. అది రిలీజ్ కాలేదని చెప్పడానికి ఇది ఆధారం కాదు. మా రిజిస్టర్‌లో సంతకం చేసిన ఎంట్రీ లేదని మాత్రమే చెబుతుంది.

trust.copy.theresnorecordhereforversionthechainrunsfro = వెర్షన్ { $version } కోసం ఇక్కడ నమోదు లేదు. అది లేకుండానే గొలుసు { $prev } నుంచి { $next }కు వెళుతుంది. రిజిస్టర్‌లో ఈ లోటు { $version } ఎప్పుడూ రిలీజ్ కాలేదని నిర్ధారించదు.

trust.copy.theresnothingatthisaddressheadbacktothetrus = ఈ చిరునామా వద్ద ఏమీ లేదు. ట్రస్ట్ పోర్టల్ హోమ్‌కు తిరిగి వెళ్ళండి, లేదా ఒక ప్రాడక్ట్ కోసం సాఫ్ట్‌వేర్ రిజిస్టర్‌ను సరిచూడండి.

trust.copy.theselinesarepublishedatmorethanonelocation = ఈ పంక్తులు, కింద పేర్కొన్నట్లు, sol pbc నియంత్రించే ఒకటి కంటే ఎక్కువ చోట్ల ప్రచురించబడ్డాయి; మీరు ఇప్పటికే పిన్ చేసిన రూట్‌కు ఇవి అదనపు తనిఖీ, అవి స్వయంగా ట్రస్ట్ రూట్ కావు. విట్నెస్ లాగ్‌లో ప్రతి రూట్ వెర్షన్ ఒక sha256 పంక్తిని చేరుస్తుంది, కీ id పంక్తి దాని కింద ఉన్న ప్రతి sha256 పంక్తికీ వర్తిస్తుంది, కీ సెట్ మారినప్పుడు మాత్రమే మళ్ళీ కనిపిస్తుంది.

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = సంతకం చెల్లుతుంది. ఈ నమోదు మేము సంతకం చేసినదానితో సరిగ్గా సరిపోతుంది. దాన్ని మార్చలేదు.

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = సంతకం చెల్లదు. ఈ కాపీని నమ్మవద్దు. అది మీకు ఎలా అందిందో మాకు చెప్పండి.

trust.copy.thev1chainofproductclosedatversionitishist = { $product } యొక్క v1 గొలుసు { $version } వద్ద ముగిసింది. అది చరిత్ర, ఇంకా సంతకం ఉంది, v1 కీతో ఇంకా ధృవీకరించవచ్చు; దానిలో ఏదీ మళ్ళీ సంతకం కాలేదు, తరలలేదు.

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = v1 గొలుసు windows కోసం solstone రిలీజ్‌ను నమోదు చేయలేదు, అది ముగిసింది, కాబట్టి ఎప్పటికీ నమోదు చేయదు. windows కోసం solstone నమోదు ఏదైనా v2 రూట్ కింద కనిపిస్తుంది, ఈ పేజీ దాన్ని చూపిస్తుంది.

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    [one] v1 రిలీజ్ నమోదులు ({ $count } ఆబ్జెక్ట్) సంతకం చేసిన మానిఫెస్ట్‌ల ద్వారా v2 రూట్‌లోకి బంధించబడ్డాయి, ఈ పేజీని బిల్డ్ చేసినప్పుడు వాటిలో ప్రతిదీ సరిపడింది.
   *[other] v1 రిలీజ్ నమోదులు ({ $count } ఆబ్జెక్ట్‌లు) సంతకం చేసిన మానిఫెస్ట్‌ల ద్వారా v2 రూట్‌లోకి బంధించబడ్డాయి, ఈ పేజీని బిల్డ్ చేసినప్పుడు వాటిలో ప్రతిదీ సరిపడింది.
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    [one] { $products } యొక్క v1 రిలీజ్ నమోదులు ({ $count } ఆబ్జెక్ట్) సంతకం చేసిన మానిఫెస్ట్‌ల ద్వారా v2 రూట్‌లోకి బంధించబడ్డాయి, ఆ మానిఫెస్ట్‌లు ఈ పేజీని బిల్డ్ చేసినప్పుడు సరిపడ్డాయి; మిగిలిన v1 రిలీజ్ నమోదులు ఇంకా బంధించబడలేదు.
   *[other] { $products } యొక్క v1 రిలీజ్ నమోదులు ({ $count } ఆబ్జెక్ట్‌లు) సంతకం చేసిన మానిఫెస్ట్‌ల ద్వారా v2 రూట్‌లోకి బంధించబడ్డాయి, ఆ మానిఫెస్ట్‌లు ఈ పేజీని బిల్డ్ చేసినప్పుడు సరిపడ్డాయి; మిగిలిన v1 రిలీజ్ నమోదులు ఇంకా బంధించబడలేదు.
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = ఈ పేజీని బిల్డ్ చేసినప్పుడు v2 రిజిస్టర్ ధృవీకరణ కాలేదు ({ $reason }). అందుకే దానిలోనిది ఏదీ ఇక్కడ చూపించలేదు. ఇది ఆ తనిఖీ గురించిన మాట మాత్రమే. ఏ నమోదు గురించీ కాదు.

trust.copy.thisfiledescribesthev1chaininthev1chainsow = ఈ ఫైల్ v1 గొలుసును, v1 గొలుసు సొంత మాటల్లో, ప్రచురించినట్లే చూపిస్తుంది.

trust.copy.thisisthesignedrecordofproductversionpublish1 = ఇది { $product } { $version } సంతకం చేసిన నమోదు. ప్రచురణ: { $published_utc }. ఉత్పత్తికి విడిగా సంతకం చేసిన తాజాదన పాయింటర్ { $valid_until } వరకు చెల్లుబాటు అయ్యేది. ఆ గడువు ముగిసింది. ఈ నమోదు ఉన్న v1 గొలుసు ముగిసింది కాబట్టి దాని గడువును పొడిగించే కొత్త v1 పాయింటర్ ఏదీ లేదు. నమోదు, సంతకం ప్రచురించినట్లే ఉన్నాయి. ఇప్పటికీ ధృవీకరించవచ్చు.

trust.copy.thisisthesignedrecordofproductversionpublish2 = ఇది { $product } { $version } సంతకం చేసిన నమోదు, ప్రచురణ { $published_utc }. ఉత్పత్తికి విడిగా సంతకం చేసిన తాజాదన పాయింటర్ { $valid_until } వరకు చెల్లుబాటు అయ్యేది; ఆ కాలం ఇప్పుడు దాటిపోయింది, అది మేము ప్రచురణను పాజ్ చేయడాన్ని చూపిస్తుంది, నమోదులో సమస్య కాదు. నమోదు మరియు దాని సంతకం ప్రచురించినట్లే ఉన్నాయి, ఈ రోజూ ధృవీకరించవచ్చు.

trust.copy.thisisthev2releaserecordofproductversionsig = ఇది { $product } { $version } v2 రిలీజ్ నమోదు. సంతకం: { $issued_at }. ఈ రిలీజ్‌కు sol pbc నమోదు చేసిన ఖచ్చితమైన చివరి బైట్లను ఇది చూపిస్తుంది. ప్రతి ఫైల్‌కు url, పొడవు, { $tok } ఉంటాయి. రిజిస్టర్ { $asserted_until } వరకు తాజాగా ఉంటుందని ప్రకటించారు.

trust.copy.thiskeyverifieseverysignedrecordpublishedint = ఈ కీ ఈ రిజిస్టర్‌లో ప్రచురించిన ప్రతి సంతకం చేసిన నమోదును ధృవీకరిస్తుంది.

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = ఈ కీ v1 గొలుసును మాత్రమే ధృవీకరిస్తుంది; అది కొత్తదానిపై సంతకం చేయదు.

trust.copy.thispageisaboutproductthesolstoneappthejour = ఈ పేజీ solstone యాప్ అయిన { $product } గురించి. జర్నల్ వేరే ప్రాడక్ట్. దానికి సొంత నమోదులు ఉన్నాయి.

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = ఈ రిజిస్టర్ { $products } కోసం నమోదులను కూడా ఉంచుతుంది; ఈ పోర్టల్‌కు వాటి పేజీ ఇంకా లేదు, కాబట్టి ముడి నమోదుల లింక్‌ను ఇస్తుంది.

trust.copy.thisregisterhasnosignedrecordsforawindowsre = ఈ రిజిస్టర్‌లో windows రిలీజ్‌కు సంతకం చేసిన నమోదులు లేవు. అది ఈ రిజిస్టర్‌కు మేము ఏమి ప్రచురించాము అనే వాస్తవం, solstone windows‌లో నడుస్తుందా అనే వాదన కాదు. ఇక్కడ సున్నా నమోదులు అంటే మేము ఇంకా ఒకదాన్ని నమోదు చేయలేదు, నమోదు చేయడానికి ఏదీ లేదని కాదు.

trust.copy.thisregisterholdsav2releaserecordofproductv1 = ఈ రిజిస్టర్ { $product } { $version } యొక్క v2 రిలీజ్ నమోదును ఉంచుతుంది, సంతకం చేసినది { $issued_at }.

trust.copy.thisregisterholdsav2releaserecordofproductv2 = ఈ రిజిస్టర్‌లో { $product } { $version } v2 రిలీజ్ నమోదు ఉంది. సంతకం: { $issued_at }. { $product } v1 చరిత్ర కింద యథాతథంగా ఉంది. దాన్ని ఇప్పటికీ v1 కీతో ధృవీకరించవచ్చు.

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    [one] ఈ రిజిస్టర్‌లో linux కోసం solstone రిలీజ్‌కు { $count } సంతకం చేసిన నమోదు ఉంది, వెర్షన్ { $version }, ప్రచురణ { $date }.
   *[other] ఈ రిజిస్టర్‌లో linux కోసం solstone రిలీజ్‌లకు { $count } సంతకం చేసిన నమోదులు ఉన్నాయి, తాజాది వెర్షన్ { $version }, ప్రచురణ { $date }.
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = ఈ రిజిస్టర్ solstone యొక్క windows రిలీజ్‌కు సంతకం చేసిన నమోదులను ఏవీ ఉంచదు.

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app అనేది, మా సొంత సాఫ్ట్‌వేర్ గురించి మేము ప్రచురించినదాన్ని sol pbc సామాన్య భాషలో వివరించే చోటు. అసలు సంతకం చేసిన నమోదులు transparency.solstone.app వద్ద ఉన్నాయి; ఈ సైట్ వాటిని దశలవారీగా చూపిస్తూ అసలు వాటికి నేరుగా తిరిగి లింక్ చేస్తుంది. ఇక్కడ ఏదైనా transparency.solstone.app వద్ద ఉన్న నమోదుతో ఎప్పుడైనా విభేదిస్తే, నమ్మాల్సింది ఆ నమోదే.

trust.copy.v1chainclosedatversionnov2recordinthisregi = v1 గొలుసు { $version } వద్ద మూసివేయబడింది · ఈ రిజిస్టర్‌లో v2 నమోదు లేదు

trust.copy.v1chainclosedatversionv2registernotchecked = v1 గొలుసు { $version } వద్ద మూసివేయబడింది · v2 రిజిస్టర్ తనిఖీ చేయబడలేదు

trust.copy.v1onlynonewsignatures = v1 మాత్రమే, కొత్త సంతకాలు లేవు

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = verify-v2 మొత్తం v2 రిజిస్టర్‌ను sol pbc v2 సంతకం రూట్‌కు చెందిన పిన్ చేసిన కాపీతో పోల్చి తనిఖీ చేస్తుంది. తనిఖీ సఫలమైతే, మీరు తెచ్చుకున్న రిజిస్టర్ పిన్ చేసిన రూట్ అనుమతించిన కీలు సంతకం చేసినదానితో సరిపోతుంది. ప్రతి నమోదు బైట్లు దాని సంతకం చేసిన వివరణతో సరిపోతాయి. మీరు కమాండ్ నడిపినప్పుడు sol pbc సంతకం చేసిన చెల్లుబాటు గడువుల్లో ఏదీ ముగియలేదు. ప్రతి నమోదు సొంత సంతకాన్ని ఈ కమాండ్ తెరవదు. అది కింద పద్ధతి 3లో ఉంది. మీరు సరైన రూట్‌ను పిన్ చేశారో లేదో ఈ కమాండ్ చెప్పదు. కీల పేజీలో ఇచ్చిన విట్నెస్ లాగ్ పంక్తులతో మీరే పోల్చుకోండి. ఇది రిజిస్టర్ గురించే చెబుతుంది. నమోదుల్లో పేర్కొన్న సాఫ్ట్‌వేర్ గురించి కాదు.

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release ఒక v2 నమోదును తనిఖీ చేస్తుంది. అది మీ పిన్ చేసిన రూట్ నుండి రిజిస్టర్ గుండా ఆ నమోదు వరకు నడుస్తుంది, రిజిస్టర్ అధికారం ఇచ్చే సంతకం కీలతో నమోదు యొక్క సొంత సంతకాన్ని తనిఖీ చేస్తుంది, ఆపై నమోదు పేర్కొనే ప్రతి ఫైల్‌ను దాని నమోదు అయిన url నుండి తెచ్చుకుంటుంది, అందుకున్న బైట్లను నమోదు అయిన పొడవుతోనూ sha256‌తోనూ పోలుస్తుంది. తనిఖీ విజయవంతమైతే, ఆ క్షణంలో మీకు అందించిన ఆ ఫైల్‌లు, ఆ రిలీజ్‌గా sol pbc నమోదు చేసిన బైట్లేనని అది చెబుతుంది. సాఫ్ట్‌వేర్ సురక్షితమని, లేదా మీ దగ్గర ఇప్పటికే ఉన్న బిల్డ్ ఈ బైట్లేనని, అది చెప్పదు; మీ సొంత కాపీ యొక్క sha256‌ను నమోదు యొక్క దానితో మీరే పోల్చుకోండి.

trust.copy.wecouldntcompletethecheckusuallyanetworkora = తనిఖీని పూర్తి చేయలేకపోయాం. సాధారణంగా మా వైపు నెట్‌వర్క్ లేదా అందుబాటు సమస్యే కారణం. ఇది తనిఖీ విఫలమైందని కాదు. నమోదు తప్పు అనడానికి ఆధారమూ కాదు.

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

trust.diag.operatordecision2026081218 = నిర్వాహక నిర్ణయం, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = నిర్వాహక నిర్ణయం, 2026-08-12/18: ఉద్దేశపూర్వకంగా ప్రచురణను పాజ్ చేశారు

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
    [one] కింద { $count } ఖచ్చితమైన లింక్
   *[other] కింద { $count } ఖచ్చితమైన లింక్‌లు
}

trust.home.registerrow = { $state ->
    *[empty] ప్రచురణ పాజ్ అయి ఉంది · ఈ రిజిస్టర్‌లో నమోదులు లేవు
    [hasrecord] ప్రచురణ పాజ్ అయి ఉంది · చివరిగా నమోదు అయిన రిలీజ్ { $version } (ప్రచురణ { $date })
}

trust.home.verifylead = { $lead ->
   *[v1] నమోదును మీరే ఎలా ధృవీకరించాలి
    [v2] ఇక్కడ ఉన్నదాన్ని మీరే ఎలా ధృవీకరించాలి
}

trust.keys.linklabel = { $label ->
    *[v1] బహిరంగ కీ
    [v2] సంతకం కీలు
    }

trust.keys.namedasexpectedatbuildtime = బిల్డ్ సమయంలో ఊహించినట్లు పేరు పెట్టబడింది

trust.keys.rootintro = { $key_count ->
    [one] ఇది sol pbc v2 సంతకం రూట్, వెర్షన్ { $root_version }. ఒకే కీ id ఉంది. ఆ ఒక్క కీయే సంతకం చేస్తుంది. రూట్‌ను ఏటా రెన్యూ చేస్తారు. విట్నెస్ లాగ్‌లోని పాత పంక్తులన్నీ ప్రచురణలోనే ఉంటాయి.
   *[other] ఇది sol pbc v2 సంతకం రూట్, వెర్షన్ { $root_version }. { $key_count } కీ id‌లు ఉన్నాయి. వాటిలో { $threshold } కీలు సంతకం చేయాలి. రూట్‌ను ఏటా రెన్యూ చేస్తారు. విట్నెస్ లాగ్‌లోని పాత పంక్తులన్నీ ప్రచురణలోనే ఉంటాయి.
}

trust.keys.thepinnedrootinthepublicverifierrepository = బహిరంగ వెరిఫైయర్ రిపాజిటరీలో పిన్ చేసిన రూట్

trust.keys.thewitnesslogonsolpbcorg = solpbc.org వద్ద విట్నెస్ లాగ్

trust.page.aboutthisregister = ఈ రిజిస్టర్ గురించి

trust.page.aboutthisregistertrustsolstoneapp = ఈ రిజిస్టర్ గురించి — trust.solstone.app

trust.page.acceptedexit0 = { $tok }, ఎగ్జిట్ 0

trust.page.acceptedreleaserecordexit0 = { $tok }, ఎగ్జిట్ 0

trust.page.active = యాక్టివ్

trust.page.algorithm = అల్గారిథమ్

trust.page.authorizationpolicy = అనుమతుల విధానం

trust.page.backtothesoftwareregister = తిరిగి సాఫ్ట్‌వేర్ రిజిస్టర్‌కు

trust.page.breadcrumb = నావిగేషన్ మార్గం

trust.page.buildandverificationreportid = బిల్డ్ మరియు ధృవీకరణ నివేదిక, { $id }

trust.page.chainledgerderived = గొలుసు లెడ్జర్ (ఉత్పన్నం)

trust.page.chainposition = గొలుసు స్థానం

trust.page.confidentialprocessingappliance = కాన్ఫిడెన్షియల్ ప్రాసెసింగ్ అప్లయన్స్

trust.page.confidentialprocessingappliancerecord1630bf4pub = కాన్ఫిడెన్షియల్ ప్రాసెసింగ్ అప్లయన్స్ నమోదు, 1630bf4: ప్రచురించబడింది

trust.page.confidentialprocessingappliancerecord8bd8173pub = కాన్ఫిడెన్షియల్ ప్రాసెసింగ్ అప్లయన్స్ నమోదు, 8bd8173: ప్రచురించబడింది

trust.page.confidentialprocessingappliancerecord8e4291dpub = కాన్ఫిడెన్షియల్ ప్రాసెసింగ్ అప్లయన్స్ నమోదు, 8e4291d: ప్రచురించబడింది

trust.page.confidentialprocessingappliancerecord9968c21pub = కాన్ఫిడెన్షియల్ ప్రాసెసింగ్ అప్లయన్స్ నమోదు, 9968c21: ప్రచురించబడింది

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (భద్రత వైట్‌పేపర్, PDF)

trust.page.couldnotrunexit2 = నడపడం సాధ్యం కాలేదు, exit 2

trust.page.curlorfetchfails = curl లేదా fetch విఫలమైంది

trust.page.degraded = పరిమిత స్థితి

trust.page.ed25519 = ed25519

trust.page.entrysha256 = ఎంట్రీ sha256

trust.page.entrysignature = ఎంట్రీ సంతకం

trust.page.expectedrecordmissing = ఉండాల్సిన నమోదు లేదు

trust.page.fingerprint = ఫింగర్‌ప్రింట్

trust.page.footer = ఫుటర్

trust.page.freshnessassertion = తాజాదనంపై ప్రకటన

trust.page.fullpublickeytext = పూర్తి బహిరంగ కీ వచనం

trust.page.godeeper = మరిన్ని వివరాలు

trust.page.home = హోమ్

trust.page.immutableentry = మార్చలేని ఎంట్రీ

trust.page.issuedat = జారీ అయినది

trust.page.issuetime = జారీ సమయం

trust.page.keys = కీలు

trust.page.keystrustsolstoneapp = కీలు — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = చివరిగా నమోదు అయినది

trust.page.latestrecordedrelease = చివరిగా నమోదు అయిన రిలీజ్

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = ప్రధాన నావిగేషన్

trust.page.minisignsignatureovertheentry = ఎంట్రీ పైన minisign సంతకం

trust.page.minisignsignatureoverthepointer = పాయింటర్ పైన minisign సంతకం

trust.page.missingsubject = విషయం లేదు

trust.page.mutablelatestpointer = మార్చగలిగే చివరి పాయింటర్

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } మరియు { $last }

trust.page.nativeproofreceipts = స్థానిక రుజువు పత్రాలు

trust.page.noevidenceobjectatname = { $name } వద్ద ఆధార ఆబ్జెక్ట్ లేదు

trust.page.nopublishdate = ప్రచురణ తేదీ లేదు

trust.page.norecord = నమోదు లేదు

trust.page.norecordatthisversion = ఈ వెర్షన్‌కు నమోదు లేదు

trust.page.norecordatthisversiontrustsolstoneapp = ఈ వెర్షన్‌కు నమోదు లేదు — trust.solstone.app

trust.page.norecordsinthisregister = ఈ రిజిస్టర్‌లో నమోదులు లేవు

trust.page.norecordwasconstructedforthisproduct = ఈ ఉత్పత్తికి ఏ నమోదూ రూపొందలేదు

trust.page.notarawlink = అసలు ఆధారపు లింక్ కాదు

trust.page.notcheckedbecausethetipentryitselfcouldnotb = తాజా ఎంట్రీనే రూపొందించలేకపోవడంతో తనిఖీ చేయలేదు

trust.page.notfoundtrustsolstoneapp = కనబడలేదు — trust.solstone.app

trust.page.outcome = ఫలితం

trust.page.pinnedroot = పిన్ చేసిన రూట్

trust.page.pointersignature = పాయింటర్ సంతకం

trust.page.policysha256 = విధానం sha256

trust.page.product = ఉత్పత్తి

trust.page.products = ఉత్పత్తులు

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = అసలు ఆధారాలు

trust.page.rawkeyfile = ముడి కీ ఫైల్

trust.page.rawrootfile = ముడి రూట్ ఫైల్

trust.page.readingtheresult = ఫలితాన్ని ఎలా చదవాలి

trust.page.record = నమోదు

trust.page.recordedbytes = నమోదు అయిన బైట్లు

trust.page.recordproduct = నమోదు ఉత్పత్తి

trust.page.rejectedexit11 = { $tok }, ఎగ్జిట్ 1

trust.page.rejectedexit12 = { $tok }, ఎగ్జిట్ 1

trust.page.releasemanifests = రిలీజ్ మానిఫెస్ట్‌లు

trust.page.releaserecord = రిలీజ్ నమోదు

trust.page.retired = విరమించింది

trust.page.rootfilesha256 = రూట్ ఫైల్ sha256

trust.page.rootkeyids = రూట్ కీ ఐడీలు

trust.page.rootversion = రూట్ వెర్షన్

trust.page.seqseqgenesis = { $tok } { $seq } · గొలుసు ఆరంభం

trust.page.seqseqpreviousversion = { $tok } { $seq } మునుపటి { $version }

trust.page.sha256digestlengthbytes = { $length ->
    [one] { $tok } { $digest } · { $length } బైట్
   *[other] { $tok } { $digest } · { $length } బైట్లు
}

trust.page.signaturefailstoverify = సంతకం ధృవీకరణ విఫలమైంది

trust.page.signatureverifies = సంతకం ధృవీకరించబడింది

trust.page.signedledgerentry = సంతకం చేసిన లెడ్జర్ ఎంట్రీ

trust.page.signedpointer = సంతకం చేసిన పాయింటర్

trust.page.signedrecorddsseenvelopeinside = సంతకం చేసిన నమోదు (DSSE ఎన్వలప్ లోపల)

trust.page.signerkeyids = సంతకదారు కీ ఐడీలు

trust.page.signingkey = సంతకం కీ

trust.page.signingkeyset = సంతకం కీల సమితి

trust.page.signingthreshold = కనీస సంతకాల సంఖ్య

trust.page.skiptocontent = కంటెంట్‌కు దాటండి

trust.page.software = సాఫ్ట్‌వేర్

trust.page.softwarepublicationregistersummary = సాఫ్ట్‌వేర్ ప్రచురణ రిజిస్టర్ సారాంశం

trust.page.softwareregister = సాఫ్ట్‌వేర్ రిజిస్టర్

trust.page.softwaretrustsolstoneapp = సాఫ్ట్‌వేర్ — trust.solstone.app

trust.page.state = { $state }

trust.page.status = స్థితి

trust.page.subject = విషయం

trust.page.targetpath = టార్గెట్ పాత్

trust.page.targetsha256 = టార్గెట్ sha256

trust.page.technicalfields = సాంకేతిక ఫీల్డ్‌లు

trust.page.thecommand = కమాండ్

trust.page.thederivedchainledger = గొలుసు నుంచి రూపొందించిన లెడ్జర్

trust.page.thejournalsrecords = జర్నల్ యొక్క నమోదులు

trust.page.theregisterataglance = రిజిస్టర్, ఒక్క చూపులో

trust.page.thesoftwareregister = సాఫ్ట్‌వేర్ రిజిస్టర్

trust.page.thisisnotastatementaboutanyrecordtherawevi = ఇది ఏ నమోదు గురించీ చేసే ప్రకటన కాదు. అసలు ఆధారాలు transparency.solstone.app వద్దే ఉంటాయి.

trust.page.thisportalcannotpresentcollidingrecords = ఒకే మార్గంలో ఉన్న నమోదులను ఈ పోర్టల్ చూపలేకపోతోంది

trust.page.thisportalcannotpresentcollidingrecordstrusts = ఒకే మార్గంలో ఉన్న నమోదులను ఈ పోర్టల్ చూపలేకపోతోంది — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = ఈ పోర్టల్ ఇప్పుడు రిజిస్టర్‌ను చూపడం సాధ్యం కాదు

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = ఈ నమోదును రూపొందించలేకపోయారు. విఫలమైన నమోదు బాడీలోని ఫీల్డ్‌లు ఏవీ చూపడం లేదు.

trust.page.thresholdofkeycount = { $key_count } కీలలో { $threshold }

trust.page.timestamprole = టైమ్‌స్టాంప్ పాత్ర

trust.page.trustportalhome = ట్రస్ట్ పోర్టల్ హోమ్

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = { $left } { $left_version }, { $right } { $right_version } నమోదులు ఒకే మార్గంలో ఉన్నాయి. రెండింటిలో ఏదీ చూపడం లేదు.

trust.page.unavailable = అందుబాటులో లేదు

trust.page.unavailablereason = అందుబాటులో లేదు { $reason }

trust.page.unavailabletrustsolstoneapp = అందుబాటులో లేదు — trust.solstone.app

trust.page.v1tiptofirstv2record = చివరి v1 నమోదు నుంచి మొదటి v2 నమోదు వరకు

trust.page.valid = చెల్లుతుంది

trust.page.verify = ధృవీకరించండి

trust.page.verifyarecordyourself = నమోదును మీరే ధృవీకరించండి

trust.page.verifythisrecordyourself = ఈ నమోదును మీరే ధృవీకరించండి

trust.page.verifytrustsolstoneapp = ధృవీకరించండి — trust.solstone.app

trust.page.verifywhatishereyourself = ఇక్కడ ఉన్నదాన్ని మీరే ధృవీకరించండి

trust.page.versionversion = వెర్షన్ { $version }

trust.page.viewproduct = చూడండి { $product }

trust.page.wedonthaveapageatthataddress = ఆ చిరునామా వద్ద మాకు పేజీ లేదు

trust.page.whatitmeans = దీని అర్థం

trust.page.whatthisdoesnotprove = ఇది ఏమి రుజువు చేయదు

trust.page.whatthisproves = ఇది ఏమి రుజువు చేస్తుంది

trust.page.whycoverageisstatednotimplied = రిజిస్టర్ పరిధిని ఎందుకు స్పష్టంగా చెబుతున్నాం

trust.page.windows = windows

trust.picker.browser = బ్రౌజర్ భాష

trust.picker.current = భాష: { $language }

trust.picker.label = భాష

trust.product.recordunavailable = { $version } నమోదును తనిఖీ చేయలేకపోయారు ({ $reason }). అందుకే అది చేసే వాదనలు ఏవీ ఇక్కడ చూపించలేదు.

trust.product.summaryempty = ఈ రిజిస్టర్‌లో { $product } కోసం సంతకం చేసిన నమోదులు ఏవీ లేవు.

trust.product.summaryfailed = ఈ రిజిస్టర్ నుండి { $product } కోసం ఏ నమోదునూ రూపొందించలేకపోయారు.

trust.product.summaryjournalcount = { $count ->
    [one] ఈ రిజిస్టర్‌లో solstone జర్నల్ రిలీజ్‌కు { $count } సంతకం చేసిన నమోదు ఉంది, వెర్షన్ { $version }, ప్రచురణ { $date }.
   *[other] ఈ రిజిస్టర్‌లో solstone జర్నల్ రిలీజ్‌లకు { $count } సంతకం చేసిన నమోదులు ఉన్నాయి, తాజాది వెర్షన్ { $version }, ప్రచురణ { $date }.
}

trust.product.summarynov1v2unchecked = { $product } కోసం v1 నమోదు ఏదీ జాబితాలో లేదు; v2 రిజిస్టర్‌ను తనిఖీ చేయలేకపోయారు.

trust.product.summarynovalidv2 = { $product } కోసం v1 నమోదు ఏదీ జాబితాలో లేదు; కింద ఉన్న v2 ఎంట్రీలను చూడండి.

trust.product.summarytipfailed = ఈ రిజిస్టర్ నుండి { $product } తాజా నమోదును రూపొందించలేకపోయారు.

trust.product.summarytipinvalid = ఈ పేజీని బిల్డ్ చేసినప్పుడు { $product } ({ $version }) నమోదు ధృవీకరణ విఫలమైంది. కారణం కోసం కింద ఉన్న ధృవీకరణ విభాగాన్ని చూడండి.

trust.product.summarytipunavailable = ఈ పేజీని బిల్డ్ చేసినప్పుడు { $product } ({ $version }) నమోదును తనిఖీ చేయలేకపోయారు. కారణం కోసం కింద ఉన్న ధృవీకరణ విభాగాన్ని చూడండి.

trust.product.summaryv1failed = ఈ రిజిస్టర్ నుండి { $product } కోసం ఒక v1 నమోదును రూపొందించలేకపోయారు.

trust.product.versionsummaryfresh = ఇది { $product } { $version } సంతకం చేసిన నమోదు. ప్రచురణ: { $published_utc }. ఉత్పత్తికి విడిగా సంతకం చేసిన తాజాదన పాయింటర్ { $valid_until } వరకు చెల్లుతుంది. ఈ పేజీని బిల్డ్ చేసినప్పుడు నమోదు మరియు దాని సంతకం ధృవీకరించబడ్డాయి.

trust.product.versionsummaryinvalid = ఈ పేజీని బిల్డ్ చేసినప్పుడు { $product } { $version } కోసం ఉన్న ఈ ఎంట్రీ ధృవీకరణ విఫలమైంది. కారణం కోసం కింద ఉన్న ధృవీకరణ విభాగాన్ని చూడండి.

trust.product.versionsummaryunavailable = ఈ పేజీని బిల్డ్ చేసినప్పుడు { $product } { $version } కోసం ఉన్న ఈ ఎంట్రీని తనిఖీ చేయలేకపోయారు. కారణం కోసం కింద ఉన్న ధృవీకరణ విభాగాన్ని చూడండి.

trust.software.journalplatforms = జర్నల్‌కు సంబంధించిన తాజా నమోదు { $version }. అందులో { $platforms } కోసం ఫైల్‌లు పేర్కొన్నారు.

trust.verify.accepted = { $tok }

trust.verify.acceptedreleaserecordproductversion = { $tok } { $product } { $version }

trust.verify.advisoriesbody =
    { $kind ->
     [none] { $sp2 }advisories     none
    *[list] { $sp2 }advisories     { $body }
    }

trust.verify.detailline = { $sp2 }detail: { $detail }

trust.verify.evaluatedat = { $sp2 }evaluated at   { $when }

trust.verify.fetchedcountobjects =
    { $count ->
     [one] { $sp2 }fetched { $count } object(s)
    *[other] { $sp2 }fetched { $count } object(s)
    }

trust.verify.fetchedcountobjectsbeforerejecting =
    { $count ->
     [one] { $sp2 }fetched { $count } object(s) before rejecting
    *[other] { $sp2 }fetched { $count } object(s) before rejecting
    }

trust.verify.fingerprintline = { $sp2 }fingerprint    { $fingerprint }

trust.verify.rejectedlinkreason = { $tok } { $link }/{ $reason }

trust.verify.rejectedreason = { $tok } { $reason }

trust.verify.rolefailedreason = { $sp4 }{ $role } failed ({ $reason })

trust.verify.rolestate = { $sp4 }{ $role } { $state }

trust.verify.rolestatevversion = { $sp4 }{ $role } { $state } (v{ $version })

trust.vocab.afiledidnotmatchitssigneddescription = ఒక ఫైల్ దాని సంతకమైన వివరణకు సరిపోలలేదు

trust.vocab.afiledidnotparse = ఒక ఫైల్‌ను పార్స్ చేయలేకపోయారు

trust.vocab.anolderversionwasservedthanonealreadyseen = ఇప్పటికే చూసిన వెర్షన్ కంటే పాతది అందించారు

trust.vocab.asignaturedidnotcheckout = ఒక సంతకం ధృవీకరణ విఫలమైంది

trust.vocab.asserteduntil = ప్రకటన గడువు

trust.vocab.av1objectdidnotmatchthemanifest = ఒక v1 ఆబ్జెక్ట్ మానిఫెస్ట్‌కు సరిపోలలేదు

trust.vocab.couldnotbechecked = తనిఖీ చేయడం సాధ్యం కాలేదు

trust.vocab.didnotverify = ధృవీకరణ విఫలమైంది

trust.vocab.evidencefreshness = ఆధారాల తాజాదనం

trust.vocab.expired = గడువు అయింది

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = ఏదైనా రిలీజ్ అసలు ఆధారాల పట్టిక నుంచి ledger-entry.json, ledger-entry.json.minisig, /keys/లో ఇచ్చిన పిన్ చేసిన కీ ఫైల్‌ను డౌన్‌లోడ్ చేయండి. తర్వాత ఈ కమాండ్‌ను నడపండి:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = విధానంలో దాని సంతకం కీ భద్రత దెబ్బతిన్నట్లు గుర్తించారు

trust.vocab.method1av1recordwithminisign = పద్ధతి 1: ఒక v1 నమోదు, minisign‌తో

trust.vocab.method2thev2registerwithverifyv2 = పద్ధతి 2: v2 రిజిస్టర్, verify-v2‌తో

trust.vocab.method3onev2recordwithverifyrelease = పద్ధతి 3: ఒక v2 నమోదు, verify-release‌తో

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = ఇంకా నమోదు లేదు

trust.vocab.notattempted = ప్రయత్నించలేదు

trust.vocab.nottimebound = కాలపరిమితి లేదు

trust.vocab.oneofitssignedvaliditywindowshadpassed = సంతకం చేసిన చెల్లుబాటు గడువుల్లో ఒకటి ముగిసింది

trust.vocab.partoftheregistercouldnotbefetchedorchecked = రిజిస్టర్‌లో కొంత భాగాన్ని తెచ్చుకోలేకపోయారు లేదా తనిఖీ చేయలేకపోయారు

trust.vocab.paused = పాజ్ అయి ఉంది

trust.vocab.publication = ప్రచురణ

trust.vocab.rebuild = పునర్నిర్మాణం

trust.vocab.register = ▤ రిజిస్టర్

trust.vocab.releasetimeline = రిలీజ్ కాలరేఖ

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = /keys/లో లింక్ చేసిన అసలు రూట్ ఫైల్‌ను ఒక్క బైట్ కూడా మార్చకుండా tuf-root.json పేరుతో సేవ్ చేయండి. ఈ కాపీయే మీ పిన్. వాడే ముందు విట్నెస్ లాగ్‌తో సరిచూడండి. మీ కాపీలోని signed.version ఉన్న sha256 పంక్తిని వెతకండి. ఆ పంక్తిలోని డైజెస్ట్‌ను మీ కాపీ బైట్ల sha256తో పోల్చండి. మీ కాపీలో root పాత్ర కోసం ఇచ్చిన కీ idలను దాని పైన అతి దగ్గరగా ఉన్న కీ id పంక్తితో పోల్చండి. అంతకంటే ఎక్కువ వెర్షన్ ఉన్న పంక్తి లేదని నిర్ధారించండి. లాగ్‌లో పాత వెర్షన్‌ల పంక్తులన్నీ ఉంటాయి. పిన్‌లో ఒకే వెర్షన్ ఉంటుంది. తర్వాత ఈ కమాండ్‌ను నడపండి:

trust.vocab.signaturedidnotverify = సంతకం ధృవీకరణ విఫలమైంది

trust.vocab.signed = ✓ సంతకం అయింది

trust.vocab.signingkeys = సంతకం కీలు

trust.vocab.solpbcsays = ◆ sol pbc చెబుతుంది

trust.vocab.solstoneforlinux = linux కోసం solstone

trust.vocab.solstoneformacos = macos కోసం solstone

trust.vocab.solstonefortmux = tmux కోసం solstone

trust.vocab.solstoneforwindows = windows కోసం solstone

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = వెరిఫైయర్ తన సేవ్ చేసిన స్థితిని మళ్ళీ చదవలేకపోయింది

trust.vocab.thecheckreportedreason = తనిఖీ "{ $reason }" నివేదించింది

trust.vocab.thejournal = జర్నల్

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = ప్రచురించిన ప్రాడక్ట్, వెర్షన్‌ను నమోదు పేర్కొనడం లేదు

trust.vocab.therootsrolesetupdidnotcheckout = రూట్‌లోని పాత్రల అమరిక తనిఖీలో విఫలమైంది

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = ఈ నమోదుకు సంతకం కీకి అధికారం ఇవ్వబడలేదు

trust.vocab.thev1signingkey = v1 సంతకం కీ

trust.vocab.thev2signingroot = v2 సంతకం రూట్

trust.vocab.thewitnessloglinesforthisroot = ఈ రూట్‌కు సంబంధించిన విట్నెస్ లాగ్ పంక్తులు

trust.vocab.thisisthesignedrecordofproductversionpublish1 = ఇది { $product } { $version } సంతకం చేసిన నమోదు. ప్రచురణ: { $published_utc }. ఇది v1 గొలుసులో చివరి ఎంట్రీ కాదు. కాబట్టి దీనికి సొంత తాజాదన గడువు లేదు. ఆ గడువు చివరి ఎంట్రీకి మాత్రమే ఉంటుంది. దీని సంతకం ప్రచురించినట్లే ఉంది. ఇప్పటికీ ధృవీకరించవచ్చు.

trust.vocab.thisisthesignedrecordofproductversionpublish2 = ఇది { $product } { $version } సంతకం చేసిన నమోదు. ప్రచురణ: { $published_utc }. తర్వాతి ఎంట్రీలు వచ్చినప్పుడు ఇలాంటి ఎంట్రీలకు సొంత తాజాదన గడువు ఉండదు. గొలుసులోని తాజా ఎంట్రీకే విడిగా సంతకం చేసిన తాజాదన ప్రకటన ఉంటుంది. ఈ ఎంట్రీ సంతకం ప్రచురించినట్లే ఉంది. ఇప్పటికీ స్వతంత్రంగా ధృవీకరించవచ్చు.

trust.vocab.thisisthesignedrecordofproductversionpublish3 = ఇది { $product } { $version } సంతకం చేసిన నమోదు. ప్రచురణ: { $published_utc }. ఇది గొలుసులో తాజా ఎంట్రీ. దీనికి విడిగా సంతకం చేసిన తాజాదన పాయింటర్‌ను తనిఖీ చేయలేకపోయారు ({ $reason }). ఇది ఆ తనిఖీ గురించే. ఎంట్రీ సంతకం ప్రచురించినట్లే ఉంది. ఇప్పటికీ స్వతంత్రంగా ధృవీకరించవచ్చు.

trust.vocab.thispageshowsonefactratherthanfourseparatea = ఈ పేజీ నాలుగు వేర్వేరు అంశాలకు బదులు ఒకే విషయం చెబుతుంది. నమోదులు లేవు కాబట్టి తాజాదన గడువు లేదు. ధృవీకరించడానికి లేదా తిరిగి నిర్మించడానికి ఏమీ లేదు.

trust.vocab.thisportalisforallofsolstonenotonlythejour = ఈ పోర్టల్ solstone అంతటి కోసం, జర్నల్ కోసం మాత్రమే కాదు. ఉత్పత్తుల రిలీజ్ నమోదులను sol pbc ప్రచురించే కొద్దీ ఆ ఉత్పత్తులు ఇక్కడ పేర్కొనబడతాయి, నమోదులు లేని పేర్కొన్న ఉత్పత్తి నమోదులు లేవని చెబుతుంది.

trust.vocab.v1record = v1 నమోదు

trust.vocab.v1releasetimelineclosedchain = v1 రిలీజ్ కాలరేఖ (ముగిసిన గొలుసు)

trust.vocab.v2record = v2 నమోదు

trust.vocab.v2registernotchecked = v2 రిజిస్టర్ తనిఖీ చేయబడలేదు

trust.vocab.v2releaserecords = v2 రిలీజ్ నమోదులు

trust.vocab.verification = ధృవీకరణ

trust.vocab.verifier = ⟳ ధృవీకర్త

trust.vocab.whattherecordsaysitproves = నమోదు తాను ఏమి రుజువు చేస్తుందో చెప్పేది

trust.vocab.whatthev1recordsdonotprove = v1 నమోదులు ఏమి రుజువు చేయవు

trust.vocab.whatthev1recordsprove = v1 నమోదులు ఏమి రుజువు చేస్తాయి

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = అదే పిన్ చేసిన tuf-root.json వాడండి. నమోదును ఎంచుకోవడానికి దాని మార్గం software/PRODUCT/VERSIONలో ఉన్న ప్రాడక్ట్ id, వెర్షన్ ఇవ్వండి. తెరపై కనిపించే పేరు వాడవద్దు. తర్వాత ఈ కమాండ్‌ను నడపండి:

trust.diag.pointerdoesnotmatchtipdetail = the pointer does not name this release: { $detail }

trust.whitepapers.title = వైట్‌పేపర్‌లు — trust.solstone.app

trust.whitepapers.heading = వైట్‌పేపర్‌లు

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.lead = సేవ మారినప్పుడు ఈ వైట్‌పేపర్‌ను అప్‌డేట్ చేస్తాం. పాత వెర్షన్‌లు మేము ప్రచురించినట్లే ఇక్కడ ఉంటాయి, కాబట్టి మరో డాక్యుమెంట్‌లో ప్రస్తావించిన వెర్షన్‌ను మీరు ఇప్పటికీ చదవవచ్చు. ప్రతి పాత వెర్షన్ దాని తేదీ నాటి సేవను వివరిస్తుంది, అందులోని కొన్ని విషయాలు ఇప్పుడు నిజం కావు.

trust.whitepapers.readcurrent = ప్రస్తుత వెర్షన్‌ను చదవండి (వెర్షన్ { $version }, PDF)

trust.whitepapers.columnversion = వెర్షన్

trust.whitepapers.columndescribes = ఏ తేదీ నాటి సేవను వివరిస్తుంది

trust.whitepapers.columnpublished = ప్రచురించిన తేదీ

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.currentversion = { $version } (ప్రస్తుత వెర్షన్)

trust.whitepapers.footnote = వెర్షన్ { $version } మొదటి పబ్లిక్ వెర్షన్. మీ దగ్గరున్న కాపీని సరిచూడటానికి, దాని SHA-256ను ఇక్కడ ఉన్నదానితో పోల్చండి.

trust.whitepapers.homelink = ఈ వైట్‌పేపర్ పబ్లిక్ వెర్షన్‌లన్నీ
