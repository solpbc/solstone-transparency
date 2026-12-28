trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = { $when } पर्यंत ताजे असल्याचा दावा

trust.axis.detail = तपशील

trust.axis.freshuntilwhen = { $when } पर्यंत ताजे

trust.axis.howthiswaschecked = हे कसे तपासले

trust.axis.item = आयटम

trust.axis.key = साइनिंग की

trust.axis.notesha256digestbyteslength = { $length ->
     [one] { $note } { $tok } { $digest } बाइट { $length }
    *[other] { $note } { $tok } { $digest } बाइट { $length }
}

trust.axis.raw = मूळ फाइल

trust.axis.signed = स्वाक्षरी आहे

trust.axis.signedwhen = स्वाक्षरी: { $when }

trust.axis.stamp = मुदत संपली: { $when }

trust.axis.verified = पडताळणी झाली

trust.axis.verifiedwhen = पडताळणी झाली: { $when }

trust.chrome.backto = { $product } पेजवर परत जा

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = हे पेज तयार झाले तेव्हा, v1 रिलीजच्या नोंदी v2 रूटशी जोडणाऱ्या एका मॅनिफेस्टची पडताळणी झाली नाही ({ $reason }). ही तपासणी तिथेच थांबली. हा कोणत्याही v1 नोंदीबद्दलचा निष्कर्ष नाही. प्रत्येक नोंदीची स्वतःची तपासणी तिच्या पेजवर आहे.

trust.copy.arecordofproductversionwasexpectedbasisandi = { $product } { $version } ची नोंद येथे असणे अपेक्षित होते ({ $basis }), पण ती या रजिस्टरमध्ये नाही. हा रजिस्टरमधला खंड आहे, रिलीजबद्दलचा पुरावा नाही.

trust.copy.asignedvaliditywindowonthisregisterhadpassed = या रजिस्टरची स्वाक्षरी असलेली एक वैधता मुदत { $date } पर्यंत संपली होती. त्या तारखेनंतर नोंदी पुन्हा तपासलेल्या नाहीत. हे विधान sol pbc चा दावा किती जुना आहे याबद्दल आहे, कोणत्याही नोंदीच्या स्वाक्षरीबद्दल नाही.

trust.copy.eachproductbelowshowswhetherithasasignedrec = खाली प्रत्येक उत्पादनासमोर, या रजिस्टरमध्ये त्याच्यासाठी स्वाक्षरी असलेली v1 किंवा v2 नोंद आहे की नाही ते दिसते. प्रत्येक नोंदीत ती नेमक्या कोणकोणत्या फाइलसाठी आहे याची सूची असते. ॲप स्टोअरमधून (ios, android) दिल्या जाणाऱ्या ॲप्ससाठी sol pbc च्या तयार झालेल्या फाइलची URL नाही आणि येथे नोंदही नाही. ते बिल्ड कसे पोहोचवले जातात याबद्दलचे हे तथ्य आहे, त्या बिल्डबद्दलचे विधान नाही. एखादे उत्पादन सूचीत नसेल किंवा एखाद्या आवृत्तीची नोंद नसेल, तर काहीच रिलीज झाले नाही याचा तो पुरावा नाही. त्याचा अर्थ इतकाच, की या रजिस्टरमध्ये त्याची नोंद नाही.

trust.copy.everyrecordonthissiteissignedandyoucanchec = या साइटवरील प्रत्येक नोंदीवर स्वाक्षरी आहे. आम्ही सोबत प्रकाशित करतो ती सार्वजनिक की वापरून तुम्ही ती स्वाक्षरी स्वतः तपासू शकता. स्वाक्षरी वैध असेल, तर आम्ही स्वाक्षरी केल्यापासून नोंद बदललेली नाही हे कळते. सॉफ्टवेअर सुरक्षित आहे का, किंवा ते वर्णन केल्याप्रमाणे चालते का, याबद्दल ती काहीही सांगत नाही.

trust.copy.newestrecordedreleaseversionsigneddate = नोंद असलेले सर्वात नवीन रिलीज { $version } (स्वाक्षरी: { $date })

trust.copy.nonepublishedyet = अजून एकही प्रकाशित नाही

trust.copy.publicationtothisregisterispausedrightnowby = या रजिस्टरमध्ये नोंदी प्रकाशित करणे सध्या पॉज केले आहे. हा मुद्दाम घेतलेला निर्णय आहे. एखादी घटना घडली किंवा सेवा बंद पडली म्हणून तो घेतलेला नाही. solstone च्या सर्व ॲप्स आणि सेवांचे एकत्रित रिलीज होईपर्यंत sol pbc स्वाक्षरी असलेल्या नवीन नोंदी रोखून ठेवत आहे. प्रकाशनाचा विचार आम्ही त्या वेळी पुन्हा करू. येथे आधीच प्रकाशित झालेली प्रत्येक नोंद प्रकाशितच राहते. ती बदललेली नाही आणि जशी आहे तशीच पडताळता येते.

trust.copy.publishingrecords = नोंदी प्रकाशित होत आहेत

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc ने v2 साइनिंग रूट तयार केले आहे आणि v1 रिलीजच्या नोंदी त्याच्याशी जोडल्या आहेत. त्या रूटखाली अजून एकही रिलीजची नोंद प्रकाशित झालेली नाही. प्रत्येक v1 नोंद प्रकाशितच राहते. ती बदललेली नाही आणि v1 की वापरून जशी आहे तशीच पडताळता येते.

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc ने v2 साइनिंग रूट तयार केले आहे आणि { $products } यांच्या v1 रिलीजच्या नोंदी त्याच्याशी जोडल्या आहेत. बाकीच्या v1 रिलीजच्या नोंदी अजून जोडलेल्या नाहीत. त्या रूटखाली अजून एकही रिलीजची नोंद प्रकाशित झालेली नाही. प्रत्येक v1 नोंद प्रकाशितच राहते. ती बदललेली नाही आणि v1 की वापरून जशी आहे तशीच पडताळता येते.

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc ने v2 साइनिंग रूट तयार केले आहे. प्रत्येक v1 नोंद प्रकाशितच राहते. ती बदललेली नाही आणि v1 की वापरून जशी आहे तशीच पडताळता येते.

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc ने v2 साइनिंग रूट तयार केले आहे. त्या रूटखाली अजून एकही रिलीजची नोंद प्रकाशित झालेली नाही. प्रत्येक v1 नोंद प्रकाशितच राहते. ती बदललेली नाही आणि v1 की वापरून जशी आहे तशीच पडताळता येते.

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc ने स्वतःच्या काही सॉफ्टवेअरसाठी स्वाक्षरी असलेल्या नोंदी प्रकाशित केल्या आहेत. त्यात सर्व सॉफ्टवेअर असेलच असे नाही.

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc स्वतःच्या v2 साइनिंग रूटखाली रिलीजच्या नोंदी प्रकाशित करते. पहिली नोंद { $product } { $version } ची आहे. येथे कोणत्या उत्पादनांच्या नोंदी आहेत, त्याची सूची सॉफ्टवेअर पेजवर आहे.

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = linux साठी solstone आणि windows साठी solstone ही जर्नलपेक्षा वेगळी उत्पादने आहेत. या रजिस्टरमध्ये त्यांच्यासाठी जे दिसते ते फक्त त्या ॲप्सबद्दल आहे.

trust.copy.solstoneisatrademarkofsolpbc = solstone हा sol pbc चा ट्रेडमार्क आहे.

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = आमच्या रजिस्टरमध्ये सध्या windows रिलीजची स्वाक्षरी असलेली एकही नोंद नाही, हे.

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = नेमक्या याच तयार झालेल्या फाइल, त्यांचे हॅश आणि त्यांच्या रिलीजची तारीख असलेल्या नोंदीवर sol pbc ने स्वाक्षरी केली, आणि साखळीतील प्रत्येक नोंद तिच्या आधीच्या नोंदीशी बरोबर जोडलेली आहे, हे.

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = या रिलीजच्या नेमक्या तयार झालेल्या फाइल, हॅश आणि रिलीजची तारीख असलेल्या नोंदीवर sol pbc ने स्वाक्षरी केली, हे.

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = नोंदीत नाव, आकार आणि हॅश दिलेल्या नेमक्या याच तयार झालेल्या फाइल sol pbc च्या साइनिंग कीने सांगितलेल्या वेळी प्रमाणित केल्या, आणि ही नोंद साखळीत तिच्या आधीच्या नोंदीशी बरोबर जोडलेली आहे, हे.

trust.copy.thatsolstonehasneverbeenreleasedforwindows = solstone हे windows साठी कधीच रिलीज झालेले नाही, हे.

trust.copy.thattheseareallthejournalversionsweverelease = आम्ही रिलीज केलेल्या जर्नलच्या सर्व आवृत्त्या याच आहेत, किंवा नोंदीतली आवृत्ती हीच तुम्ही सध्या वापरत असलेली आवृत्ती आहे, हे.

trust.copy.thatthesourcecodewepointtoproducedtheseexac = आम्ही दाखवलेल्या सोर्स कोडमधून नेमके हेच बाइट तयार झाले (पुन्हा तसेच बिल्ड तयार करता येण्याचा हा दावा आहे, आणि तो आम्ही करत नाही), किंवा सध्या इंस्टॉल केलेली किंवा डाउनलोडसाठी उपलब्ध असलेली आवृत्ती हीच आहे, हे.

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = आम्ही केलेले हे एकमेव linux रिलीज आहे, किंवा तुम्ही सध्या हेच वापरत आहात, हे.

trust.copy.thecommandexited2becauseitcouldntreaditsinp = कमांडला तिचे इनपुट वाचता आले नाही, म्हणून ती एक्झिट कोड 2 देऊन थांबली. बहुतेक वेळा कारण पिन केलेली रूट फाइल असते. तपासणी झालीच नाही. हे अयशस्वी झालेल्या तपासणीपेक्षा वेगळे आहे, आणि नोंदीबद्दलचा पुरावा नाही.

trust.copy.thecommandexited2becausethepinnedrootcouldnt = पिन केलेले रूट वाचता आले नाही, म्हणून कमांड एक्झिट कोड 2 देऊन थांबली. तपासणी झालीच नाही. हे अयशस्वी झालेल्या तपासणीपेक्षा वेगळे आहे, आणि रजिस्टरबद्दलचा पुरावा नाही.

trust.copy.thecommandprintedacceptedandexited0theregist = कमांडने { $tok } दाखवले आणि ती एक्झिट कोड 0 देऊन संपली. म्हणजे तुम्ही मिळवलेले रजिस्टर हे तुमच्या पिन केलेल्या रूटने अधिकृत केलेल्या साइनिंग कींनी स्वाक्षरी केलेल्या मजकुराशी जुळते, प्रत्येक नोंदीचे बाइट त्यांच्या स्वाक्षरी असलेल्या वर्णनाशी जुळतात, आणि तुम्ही कमांड चालवली तेव्हा स्वाक्षरी असलेली एकही वैधता मुदत संपलेली नव्हती.

trust.copy.thecommandprintedacceptedreleaserecordandexit = कमांडने { $tok } दाखवले आणि ती एक्झिट कोड 0 देऊन संपली. म्हणजे तुमच्या पिन केलेल्या रूटमार्फत नोंदीची पडताळणी झाली, तिची स्वाक्षरी अधिकृत साइनिंग कीशी तपासली गेली, आणि नोंदीत नाव असलेली प्रत्येक फाइल मिळवली गेली आणि ती नोंदीतल्या लांबीशी आणि { $tok2 } शी जुळली.

trust.copy.thecommandprintedrejectedwithareasonandexite1 = कमांडने कारणासह { $tok } दाखवले आणि ती एक्झिट कोड 1 देऊन थांबली. कारण वाचा. "{ $tok2 }" म्हणजे sol pbc ची स्वाक्षरी असलेली एक वैधता मुदत संपली आहे (हे sol pbc च्या दाव्याबद्दलचे तथ्य आहे, कोणत्याही नोंदीच्या स्वाक्षरीबद्दल नाही). "{ $tok3 }" किंवा "{ $tok4 }" म्हणजे एखादे ऑब्जेक्ट मिळवता आले नाही आणि तपासणी पूर्ण झाली नाही. "{ $tok5 }" रजिस्टरकडे नाही, तर तुमच्या कॉम्प्युटरवरील एका फाइलकडे बोट दाखवते. "{ $tok6 }" म्हणजे एखादी फाइल वाचता किंवा पार्स करता आली नाही. तपशिलाची ओळ फील्डचे नाव सांगते, नेहमीच फाइलचे नाही. म्हणून पहिल्यांदा चालवताना आधी तुम्ही सेव्ह केलेली रूट फाइल तपासा. इतर कोणत्याही कारणाचा अर्थ असा, की { $tok7 } वरून आलेली गोष्ट तपासणीत बरोबर ठरली नाही.

trust.copy.thecommandprintedrejectedwithareasonandexite2 = कमांडने कारणासह { $tok } दाखवले आणि ती एक्झिट कोड 1 देऊन थांबली. कारण वाचा. { $tok2 } म्हणजे तुम्ही टाइप केलेला उत्पादन ID किंवा आवृत्ती वैध नाव नाही. { $tok3 } म्हणजे त्या उत्पादन ID आणि आवृत्तीची नोंद अस्तित्वात नाही. तो रजिस्टरमधला खंड आहे, रिलीजबद्दलचा पुरावा नाही. trust store चे कारण तुमच्या कॉम्प्युटरवरील एका फाइलकडे बोट दाखवते. मिळवण्याबद्दलचे कारण म्हणजे एखादी फाइल मिळवता आली नाही आणि तपासणी पूर्ण झाली नाही. { $tok4 } चा अर्थ पद्धत 2 मध्ये आहे तोच आहे. येथे दिलेलीच कमांड चालवल्यावर इतर कोणतेही कारण दिसले, तर त्याचा अर्थ असा, की तुम्हाला मिळालेले रजिस्टर, नोंद किंवा नोंदीत नाव असलेली एखादी फाइल तपासणीत बरोबर ठरली नाही.

trust.copy.thedistributedfilesthemselvesarenthostedonthi = वितरित केलेल्या फाइल स्वतः या पुराव्याच्या साइटवर नाहीत. त्यांची नावे आणि हॅश वरील स्वाक्षरी असलेल्या नोंदीत दिले आहेत. एखाद्या लिंकवर जाऊन नाही, तर तुमच्याकडे असलेल्या फाइलचा हॅश काढून आणि तो येथील हॅशशी ताडून त्या पडताळा.

trust.copy.theproductsbelowaretheoneswevepublishedatle = आम्ही ज्या उत्पादनांसाठी स्वाक्षरी असलेली किमान एक नोंद प्रकाशित केली आहे, ती खाली आहेत. एखादे उत्पादन सूचीत नसेल, किंवा सूचीतल्या उत्पादनाच्या नोंद असलेल्या दोन आवृत्त्यांच्या मधे खंड असेल, तर काहीच रिलीज झाले नाही याचा तो पुरावा नाही. त्याचा अर्थ असा, की आमच्या रजिस्टरमध्ये त्याची नोंद नाही. हे आमच्या रजिस्टरबद्दलचे तथ्य आहे, आम्ही काय रिलीज केले याबद्दलचे नाही.

trust.copy.therearethreewaystocheckwhatisherev1record = येथे जे आहे ते तपासण्याचे तीन मार्ग आहेत. v1 नोंदी minisign आणि v1 की वापरून तपासल्या जातात. v2 रजिस्टर verify-v2 वापरून पिन केलेल्या v2 रूटशी पूर्ण तपासले जाते. एक v2 नोंद verify-release वापरून तपासली जाते. ते नोंदीची स्वतःची स्वाक्षरीही उघडते आणि नोंदीत नाव असलेल्या फाइल मिळवते. कोणती नोंद कोणत्या साखळीत आहे, ते त्या नोंदीच्या पेजवर दिले आहे.

trust.copy.therecordforversiondidnotverifyreasonsonoth = { $version } च्या नोंदीची पडताळणी झाली नाही ({ $reason }), म्हणून तिने केलेला एकही दावा येथे दाखवलेला नाही.

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = नोंदीतून काय सिद्ध होते आणि काय होत नाही, ते नोंदच सांगते. खालील दोन्ही सूची स्वाक्षरी असलेल्या नोंदीतून शब्दशः दाखवल्या आहेत.

trust.copy.theregistermovesfromthev1tipprevtothefirst = हे रजिस्टर शेवटच्या v1 नोंदीवरून ({ $prev }) पहिल्या v2 नोंदीवर ({ $next }) जाते. या दोघींमधल्या आवृत्त्यांची येथे नोंद नाही. हे या रजिस्टरबद्दलचे तथ्य आहे, काय रिलीज झाले याबद्दलचे नाही.

trust.copy.theresnorecordhereforthatversionthatisntevi = त्या आवृत्तीची येथे नोंद नाही. ती रिलीज झाली नाही याचा हा पुरावा नाही. आमच्या रजिस्टरमध्ये तिच्यासाठी स्वाक्षरी असलेली नोंद नाही, इतकाच याचा अर्थ.

trust.copy.theresnorecordhereforversionthechainrunsfro = येथे { $version } ची नोंद नाही. साखळी तिच्याशिवाय { $prev } वरून { $next } वर जाते. या रजिस्टरमधला खंड म्हणजे { $version } कधीच रिलीज झाली नाही याचा पुरावा नाही.

trust.copy.theresnothingatthisaddressheadbacktothetrus = या पत्त्यावर काहीही नाही. ट्रस्ट पोर्टलच्या होमवर परत जा, किंवा विशिष्ट उत्पादनासाठी सॉफ्टवेअर रजिस्टर पहा.

trust.copy.theselinesarepublishedatmorethanonelocation = या ओळी sol pbc च्या नियंत्रणातल्या एकापेक्षा जास्त ठिकाणी प्रकाशित आहेत, आणि ती ठिकाणे खाली दिली आहेत. तुम्ही आधीच पिन केलेले रूट ताडून पाहण्यासाठी त्या आहेत. त्या स्वतः विश्वासाचे रूट नाहीत. साक्षी लॉगमध्ये रूटची प्रत्येक आवृत्ती sha256 ची एक ओळ जोडते. की ID ची ओळ तिच्या खालच्या प्रत्येक sha256 ओळीला लागू होते, आणि साइनिंग कीचा संच बदलतो तेव्हाच पुन्हा दिसते.

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = स्वाक्षरी बरोबर आहे. ही नोंद आम्ही स्वाक्षरी केलेल्या नोंदीशी तंतोतंत जुळते आणि बदललेली नाही.

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = स्वाक्षरी बरोबर नाही. या कॉपीवर विश्वास ठेवू नका, आणि ती तुम्हाला कशी मिळाली ते आम्हाला कळवा.

trust.copy.thev1chainofproductclosedatversionitishist = { $product } याची v1 साखळी { $version } वर बंद झाली. ती आता इतिहास आहे. तिच्यावर अजूनही स्वाक्षरी आहे आणि v1 की वापरून ती अजूनही पडताळता येते. तिच्यातील कशावरही पुन्हा स्वाक्षरी केलेली नाही आणि काहीही हलवलेले नाही.

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = v1 साखळीत windows साठी solstone च्या एकाही रिलीजची नोंद नाही. ती साखळी बंद आहे, त्यामुळे अशी नोंद तिथे कधीच होणार नाही. windows साठी solstone ची कोणतीही नोंद v2 रूटखाली दिसेल, आणि हे पेज ती दाखवेल.

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
     [one] v1 रिलीजच्या नोंदी ({ $count } ऑब्जेक्ट) स्वाक्षरी असलेल्या मॅनिफेस्टने v2 रूटशी जोडलेल्या आहेत, आणि हे पेज तयार झाले तेव्हा त्यांतील प्रत्येक तपासणीत बरोबर ठरली.
    *[other] v1 रिलीजच्या नोंदी ({ $count } ऑब्जेक्ट) स्वाक्षरी असलेल्या मॅनिफेस्टने v2 रूटशी जोडलेल्या आहेत, आणि हे पेज तयार झाले तेव्हा त्यांतील प्रत्येक तपासणीत बरोबर ठरली.
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
     [one] { $products } यांच्या v1 रिलीजच्या नोंदी ({ $count } ऑब्जेक्ट) स्वाक्षरी असलेल्या मॅनिफेस्टने v2 रूटशी जोडलेल्या आहेत. हे पेज तयार झाले तेव्हा ते मॅनिफेस्ट तपासणीत बरोबर ठरले. बाकीच्या v1 रिलीजच्या नोंदी अजून जोडलेल्या नाहीत.
    *[other] { $products } यांच्या v1 रिलीजच्या नोंदी ({ $count } ऑब्जेक्ट) स्वाक्षरी असलेल्या मॅनिफेस्टने v2 रूटशी जोडलेल्या आहेत. हे पेज तयार झाले तेव्हा ते मॅनिफेस्ट तपासणीत बरोबर ठरले. बाकीच्या v1 रिलीजच्या नोंदी अजून जोडलेल्या नाहीत.
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = हे पेज तयार झाले तेव्हा v2 रजिस्टरची पडताळणी झाली नाही ({ $reason }), म्हणून त्यातील काहीही येथे दाखवलेले नाही. हे या तपासणीबद्दलचे विधान आहे, कोणत्याही नोंदीबद्दलचे नाही.

trust.copy.thisfiledescribesthev1chaininthev1chainsow = ही फाइल v1 साखळीचे वर्णन त्या साखळीच्याच शब्दांत करते, आणि ती जशी प्रकाशित झाली तशीच येथे दाखवली आहे.

trust.copy.thisisthesignedrecordofproductversionpublish1 = ही { $product } { $version } ची स्वाक्षरी असलेली नोंद आहे. प्रकाशन: { $published_utc }. या उत्पादनाचा वेगळी स्वाक्षरी असलेला ताजेपणाचा पॉइंटर { $valid_until } पर्यंत वैध होता. ती मुदत आता संपली आहे. ही नोंद ज्या v1 साखळीत आहे ती बंद आहे, त्यामुळे कोणताही नवीन v1 पॉइंटर त्याचे नूतनीकरण करत नाही. नोंद आणि तिची स्वाक्षरी जशी प्रकाशित झाली अगदी तशीच आहे, आणि आजही पडताळता येते.

trust.copy.thisisthesignedrecordofproductversionpublish2 = ही { $product } { $version } ची स्वाक्षरी असलेली नोंद आहे. प्रकाशन: { $published_utc }. या उत्पादनाचा वेगळी स्वाक्षरी असलेला ताजेपणाचा पॉइंटर { $valid_until } पर्यंत वैध होता. ती मुदत आता संपली आहे. याचे कारण म्हणजे आम्ही प्रकाशन पॉज केले आहे, नोंदीतली एखादी समस्या नाही. नोंद आणि तिची स्वाक्षरी जशी प्रकाशित झाली अगदी तशीच आहे, आणि आजही पडताळता येते.

trust.copy.thisisthev2releaserecordofproductversionsig = ही { $product } { $version } ची v2 रिलीजची नोंद आहे. स्वाक्षरी: { $issued_at }. sol pbc ने हे रिलीज म्हणून ज्या नेमक्या अंतिम बाइटची नोंद केली, ते या नोंदीत दिले आहेत: प्रत्येक फाइलची URL, लांबी आणि { $tok }. रजिस्टर { $asserted_until } पर्यंत ताजे असल्याचा दावा आहे.

trust.copy.thiskeyverifieseverysignedrecordpublishedint = या रजिस्टरमध्ये प्रकाशित झालेली स्वाक्षरी असलेली प्रत्येक नोंद या कीने पडताळता येते.

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = या कीने फक्त v1 साखळी पडताळता येते. ती नवीन कशावरही स्वाक्षरी करत नाही.

trust.copy.thispageisaboutproductthesolstoneappthejour = हे पेज { $product }, म्हणजेच solstone ॲपबद्दल आहे. जर्नल हे वेगळे उत्पादन आहे आणि त्याच्या स्वतःच्या नोंदी आहेत.

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = या रजिस्टरमध्ये या उत्पादनांच्याही नोंदी आहेत: { $products }. या पोर्टलवर त्यांच्यासाठी अजून पेज नाही, म्हणून येथे मूळ नोंदींच्या लिंक आहेत.

trust.copy.thisregisterhasnosignedrecordsforawindowsre = या रजिस्टरमध्ये windows रिलीजच्या स्वाक्षरी असलेल्या नोंदी नाहीत. आम्ही या रजिस्टरमध्ये काय प्रकाशित केले आहे याबद्दलचे हे तथ्य आहे, solstone हे windows वर चालते का याबद्दलचा दावा नाही. येथे शून्य नोंदी म्हणजे आम्ही अजून एकही नोंद केलेली नाही, नोंद करण्यासारखे काहीच नाही असे नाही.

trust.copy.thisregisterholdsav2releaserecordofproductv1 = या रजिस्टरमध्ये { $product } { $version } ची v2 रिलीजची नोंद आहे. स्वाक्षरी: { $issued_at }.

trust.copy.thisregisterholdsav2releaserecordofproductv2 = या रजिस्टरमध्ये { $product } { $version } ची v2 रिलीजची नोंद आहे. स्वाक्षरी: { $issued_at }. { $product } याचा v1 इतिहास खाली तसाच राहतो. तो बदललेला नाही आणि v1 की वापरून अजूनही पडताळता येतो.

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
     [one] या रजिस्टरमध्ये solstone च्या linux रिलीजची स्वाक्षरी असलेली { $count } नोंद आहे: आवृत्ती { $version }, प्रकाशन { $date }.
    *[other] या रजिस्टरमध्ये solstone च्या linux रिलीजच्या स्वाक्षरी असलेल्या { $count } नोंदी आहेत. सर्वात अलीकडची: आवृत्ती { $version }, प्रकाशन { $date }.
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = या रजिस्टरमध्ये solstone च्या windows रिलीजची स्वाक्षरी असलेली एकही नोंद नाही.

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app वर sol pbc स्वतःच्या सॉफ्टवेअरबद्दलच्या प्रकाशनांची माहिती सोप्या भाषेत देते. स्वाक्षरी असलेल्या मूळ नोंदी transparency.solstone.app वर आहेत. ही साइट त्या समजावून सांगते आणि थेट मूळ नोंदींच्या लिंक देते. येथील एखादी गोष्ट transparency.solstone.app वरील नोंदीशी कधी जुळली नाही, तर त्या नोंदीवर विश्वास ठेवा.

trust.copy.v1chainclosedatversionnov2recordinthisregi = v1 साखळी { $version } वर बंद झाली · या रजिस्टरमध्ये v2 नोंद नाही

trust.copy.v1chainclosedatversionv2registernotchecked = v1 साखळी { $version } वर बंद झाली · v2 रजिस्टर तपासलेले नाही

trust.copy.v1onlynonewsignatures = फक्त v1, नवीन स्वाक्षऱ्या नाहीत

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = v2 नोंदींसाठी verify-v2 आहे. ते sol pbc च्या v2 साइनिंग रूटच्या पिन केलेल्या कॉपीशी संपूर्ण रजिस्टर तपासते. तपासणी यशस्वी झाली, तर तीन गोष्टी कळतात: तुम्ही मिळवलेले रजिस्टर हे तुमच्या पिन केलेल्या रूटने अधिकृत केलेल्या साइनिंग कींनी स्वाक्षरी केलेल्या मजकुराशी जुळते, प्रत्येक नोंदीचे बाइट त्यांच्या स्वाक्षरी असलेल्या वर्णनाशी जुळतात, आणि तुम्ही तपासणी चालवली तेव्हा sol pbc ची स्वाक्षरी असलेली एकही वैधता मुदत संपलेली नव्हती. ते नोंदीची स्वतःची स्वाक्षरी उघडत नाही. त्यासाठी खालची पद्धत 3 आहे. तुम्ही पिन केलेले रूटच योग्य रूट आहे का, हे ते सांगत नाही. ते तुम्ही स्वतः साइनिंग की पेजवर दिलेल्या साक्षी लॉगच्या ओळींशी ताडून पाहता. आणि ते फक्त रजिस्टरबद्दल सांगते, नोंदींमध्ये नाव असलेल्या सॉफ्टवेअरबद्दल नाही.

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release एक v2 नोंद तपासते. ते तुमच्या पिन केलेल्या रूटपासून रजिस्टरमधून त्या नोंदीपर्यंत जाते, नोंदीची स्वतःची स्वाक्षरी रजिस्टरने अधिकृत केलेल्या साइनिंग कींशी तपासते, आणि मग नोंदीत नाव असलेली प्रत्येक फाइल नोंदीतल्या URL वरून मिळवून तिचे बाइट नोंदीतल्या लांबीशी आणि sha256 शी ताडून पाहते. तपासणी यशस्वी झाली, तर त्या क्षणी तुम्हाला मिळालेल्या त्या फाइल म्हणजे sol pbc ने ते रिलीज म्हणून नोंद केलेले बाइट आहेत, हे कळते. सॉफ्टवेअर सुरक्षित आहे, किंवा तुमच्याकडे आधीपासून असलेले बिल्ड म्हणजे हेच बाइट आहेत, हे ते सांगत नाही. तुमच्या कॉपीचा sha256 नोंदीशी स्वतः ताडून पहा.

trust.copy.wecouldntcompletethecheckusuallyanetworkora = आम्हाला तपासणी पूर्ण करता आली नाही. बहुतेक वेळा कारण आमच्या बाजूची नेटवर्कची किंवा उपलब्धतेची समस्या असते. हे अयशस्वी झालेल्या तपासणीपेक्षा वेगळे आहे, आणि नोंद चुकीची असल्याचा पुरावा नाही.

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

trust.diag.operatordecision2026081218 = sol pbc चा निर्णय, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = sol pbc चा निर्णय, 2026-08-12/18: प्रकाशन मुद्दाम पॉज केले आहे

trust.diag.pathcontainsadoubledseparator = path contains a doubled separator

trust.diag.pathcontainsanencodedseparatorordotsegmentam = path contains an encoded separator or dot-segment ambiguity

trust.diag.pathmustnameonefiledirectlyunderprefix = path must name one file directly under { $prefix }

trust.diag.pointerbodyisnotvalidjson = pointer body is not valid JSON

trust.diag.pointerdoesnotmatchtipdetail = the pointer does not name this release: { $detail }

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
     [one] नेमकी { $count } लिंक खाली आहे
    *[other] नेमक्या { $count } लिंक खाली आहेत
}

trust.home.registerrow = { $state ->
    *[empty] प्रकाशन पॉज केले आहे · या रजिस्टरमध्ये नोंदी नाहीत
     [hasrecord] प्रकाशन पॉज केले आहे · नोंद असलेले सर्वात नवीन रिलीज { $version } (प्रकाशन: { $date })
}

trust.home.verifylead = { $lead ->
    *[v1] नोंद स्वतः कशी पडताळायची
     [v2] येथे जे आहे ते स्वतः कसे पडताळायचे
}

trust.keys.linklabel = { $label ->
    *[v1] सार्वजनिक की
     [v2] साइनिंग की
}

trust.keys.namedasexpectedatbuildtime = बिल्ड तयार होताना अपेक्षित म्हणून नाव दिलेले

trust.keys.rootintro = { $key_count ->
     [one] हे sol pbc चे v2 साइनिंग रूट आहे, आवृत्ती { $root_version }. त्याचा एकच की ID आहे, आणि त्या एकट्याची स्वाक्षरी पुरते. त्याचे दरवर्षी नूतनीकरण होते, आणि तेव्हाही साक्षी लॉगची आधीची प्रत्येक ओळ प्रकाशितच राहते.
    *[other] हे sol pbc चे v2 साइनिंग रूट आहे, आवृत्ती { $root_version }. त्याचे { $key_count } की ID आहेत, आणि त्यांपैकी { $threshold } ची स्वाक्षरी आवश्यक आहे. त्याचे दरवर्षी नूतनीकरण होते, आणि तेव्हाही साक्षी लॉगची आधीची प्रत्येक ओळ प्रकाशितच राहते.
}

trust.keys.thepinnedrootinthepublicverifierrepository = पडताळणी साधनाच्या सार्वजनिक रिपॉझिटरीतील पिन केलेले रूट

trust.keys.thewitnesslogonsolpbcorg = solpbc.org वरील साक्षी लॉग

trust.page.aboutthisregister = या रजिस्टरबद्दल

trust.page.aboutthisregistertrustsolstoneapp = या रजिस्टरबद्दल · trust.solstone.app

trust.page.acceptedexit0 = { $tok }, एक्झिट कोड 0

trust.page.acceptedreleaserecordexit0 = { $tok }, एक्झिट कोड 0

trust.page.active = वापरात आहे

trust.page.algorithm = अल्गोरिदम

trust.page.authorizationpolicy = अधिकृततेचे धोरण

trust.page.backtothesoftwareregister = सॉफ्टवेअर रजिस्टरवर परत जा

trust.page.breadcrumb = पेजचा मार्ग

trust.page.buildandverificationreportid = बिल्ड आणि पडताळणीचा अहवाल, { $id }

trust.page.chainledgerderived = साखळीचे खातेपुस्तक (साखळीवरून तयार केलेले)

trust.page.chainposition = साखळीतील स्थान

trust.page.confidentialprocessingappliance = गोपनीय प्रोसेसिंगचे उपकरण

trust.page.confidentialprocessingappliancerecord1630bf4pub = गोपनीय प्रोसेसिंगच्या उपकरणाची नोंद, 1630bf4: प्रकाशित

trust.page.confidentialprocessingappliancerecord8bd8173pub = गोपनीय प्रोसेसिंगच्या उपकरणाची नोंद, 8bd8173: प्रकाशित

trust.page.confidentialprocessingappliancerecord8e4291dpub = गोपनीय प्रोसेसिंगच्या उपकरणाची नोंद, 8e4291d: प्रकाशित

trust.page.confidentialprocessingappliancerecord9968c21pub = गोपनीय प्रोसेसिंगच्या उपकरणाची नोंद, 9968c21: प्रकाशित

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (सुरक्षेबद्दलची श्वेतपत्रिका, PDF)

trust.page.couldnotrunexit2 = चालवता आली नाही, एक्झिट कोड 2

trust.page.curlorfetchfails = curl किंवा फाइल मिळवणे अयशस्वी झाले

trust.page.degraded = काही भाग नीट चालत नाही

trust.page.ed25519 = ed25519

trust.page.entrysha256 = नोंदीचा sha256

trust.page.entrysignature = नोंदीची स्वाक्षरी

trust.page.expectedrecordmissing = अपेक्षित नोंद नाही

trust.page.fingerprint = फिंगरप्रिंट

trust.page.footer = फूटर

trust.page.freshnessassertion = ताजे असल्याचा दावा

trust.page.fullpublickeytext = सार्वजनिक कीचा पूर्ण मजकूर

trust.page.godeeper = अधिक खोलात जा

trust.page.home = होम

trust.page.immutableentry = न बदलणारी नोंद

trust.page.issuedat = जारी केल्याची वेळ

trust.page.issuetime = जारी केल्याची वेळ

trust.page.keys = साइनिंग की

trust.page.keystrustsolstoneapp = साइनिंग की · trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = नोंद असलेले सर्वात नवीन

trust.page.latestrecordedrelease = नोंद असलेले सर्वात नवीन रिलीज

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = मुख्य नेव्हिगेशन

trust.page.minisignsignatureovertheentry = नोंदीवरील minisign स्वाक्षरी

trust.page.minisignsignatureoverthepointer = पॉइंटरवरील minisign स्वाक्षरी

trust.page.missingsubject = विषय नाही

trust.page.mutablelatestpointer = बदलणारा सर्वात नवीन पॉइंटर

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } आणि { $last }

trust.page.nativeproofreceipts = इंस्टॉलेशनचे पुरावे

trust.page.noevidenceobjectatname = { $name } येथे पुराव्याचे ऑब्जेक्ट नाही

trust.page.nopublishdate = प्रकाशनाची तारीख नाही

trust.page.norecord = नोंद नाही

trust.page.norecordatthisversion = या आवृत्तीची नोंद नाही

trust.page.norecordatthisversiontrustsolstoneapp = या आवृत्तीची नोंद नाही · trust.solstone.app

trust.page.norecordsinthisregister = या रजिस्टरमध्ये नोंदी नाहीत

trust.page.norecordwasconstructedforthisproduct = या उत्पादनासाठी एकही नोंद तयार झाली नाही

trust.page.notarawlink = मूळ फाइलची लिंक नाही

trust.page.notcheckedbecausethetipentryitselfcouldnotb = तपासले नाही, कारण साखळीतली शेवटची नोंदच तयार करता आली नाही

trust.page.notfoundtrustsolstoneapp = सापडले नाही · trust.solstone.app

trust.page.outcome = परिणाम

trust.page.pinnedroot = पिन केलेले रूट

trust.page.pointersignature = पॉइंटरची स्वाक्षरी

trust.page.policysha256 = धोरणाचा sha256

trust.page.product = उत्पादन

trust.page.products = उत्पादने

trust.page.producttrustsolstoneapp = { $product } · { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } · { $tok }

trust.page.rawevidence = मूळ पुरावा

trust.page.rawkeyfile = सार्वजनिक कीची मूळ फाइल

trust.page.rawrootfile = रूटची मूळ फाइल

trust.page.readingtheresult = निकाल कसा वाचायचा

trust.page.record = नोंद

trust.page.recordedbytes = नोंदीतले बाइट

trust.page.recordproduct = नोंदीतले उत्पादन

trust.page.rejectedexit11 = { $tok }, एक्झिट कोड 1

trust.page.rejectedexit12 = { $tok }, एक्झिट कोड 1

trust.page.releasemanifests = रिलीजचे मॅनिफेस्ट

trust.page.releaserecord = रिलीजची नोंद

trust.page.retired = वापरातून बंद केलेली

trust.page.rootfilesha256 = रूट फाइलचा sha256

trust.page.rootkeyids = रूटचे की ID

trust.page.rootversion = रूटची आवृत्ती

trust.page.seqseqgenesis = { $tok } { $seq } · पहिली नोंद

trust.page.seqseqpreviousversion = { $tok } { $seq } · आधीची { $version }

trust.page.sha256digestlengthbytes = { $length ->
     [one] { $tok } { $digest } · { $length } बाइट
    *[other] { $tok } { $digest } · { $length } बाइट
}

trust.page.signaturefailstoverify = स्वाक्षरीची पडताळणी होत नाही

trust.page.signatureverifies = स्वाक्षरीची पडताळणी होते

trust.page.signedledgerentry = खातेपुस्तकातील स्वाक्षरी असलेली नोंद

trust.page.signedpointer = स्वाक्षरी असलेला पॉइंटर

trust.page.signedrecorddsseenvelopeinside = स्वाक्षरी असलेली नोंद (आत DSSE एन्व्हलप)

trust.page.signerkeyids = स्वाक्षरी करणाऱ्यांचे की ID

trust.page.signingkey = साइनिंग की

trust.page.signingkeyset = साइनिंग कीचा संच

trust.page.signingthreshold = आवश्यक स्वाक्षऱ्या

trust.page.skiptocontent = मुख्य मजकुराकडे जा

trust.page.software = सॉफ्टवेअर

trust.page.softwarepublicationregistersummary = सॉफ्टवेअर प्रकाशन रजिस्टरचा सारांश

trust.page.softwareregister = सॉफ्टवेअर रजिस्टर

trust.page.softwaretrustsolstoneapp = सॉफ्टवेअर · trust.solstone.app

trust.page.state = { $state }

trust.page.status = स्थिती

trust.page.subject = विषय

trust.page.targetpath = लक्ष्याचा पाथ

trust.page.targetsha256 = लक्ष्याचा sha256

trust.page.technicalfields = तांत्रिक फील्ड

trust.page.thecommand = कमांड

trust.page.thederivedchainledger = साखळीवरून तयार केलेले खातेपुस्तक

trust.page.thejournalsrecords = जर्नलच्या नोंदी

trust.page.theregisterataglance = रजिस्टर, एका नजरेत

trust.page.thesoftwareregister = सॉफ्टवेअर रजिस्टर

trust.page.thisisnotastatementaboutanyrecordtherawevi = हे कोणत्याही नोंदीबद्दलचे विधान नाही. मूळ पुरावा transparency.solstone.app वर अजूनही आहे.

trust.page.thisportalcannotpresentcollidingrecords = एकमेकींशी टक्कर होणाऱ्या नोंदी या पोर्टलला दाखवता येत नाहीत

trust.page.thisportalcannotpresentcollidingrecordstrusts = एकमेकींशी टक्कर होणाऱ्या नोंदी या पोर्टलला दाखवता येत नाहीत · trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = या पोर्टलला सध्या रजिस्टर दाखवता येत नाही

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = ही नोंद तयार करता आली नाही. अयशस्वी झालेल्या मजकुरातील एकही फील्ड दाखवलेले नाही.

trust.page.thresholdofkeycount = { $key_count } पैकी { $threshold }

trust.page.timestamprole = टाइमस्टँपची भूमिका

trust.page.trustportalhome = ट्रस्ट पोर्टलचे होम

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = दोन नोंदी एकाच मार्गावर आल्या: { $left } { $left_version } आणि { $right } { $right_version}. दोन्हींपैकी एकही दाखवलेली नाही.

trust.page.unavailable = उपलब्ध नाही

trust.page.unavailablereason = उपलब्ध नाही { $reason }

trust.page.unavailabletrustsolstoneapp = उपलब्ध नाही · trust.solstone.app

trust.page.v1tiptofirstv2record = शेवटच्या v1 नोंदीपासून पहिल्या v2 नोंदीपर्यंत

trust.page.valid = वैध

trust.page.verify = पडताळा

trust.page.verifyarecordyourself = नोंद स्वतः पडताळून पहा

trust.page.verifythisrecordyourself = ही नोंद स्वतः पडताळून पहा

trust.page.verifytrustsolstoneapp = पडताळा · trust.solstone.app

trust.page.verifywhatishereyourself = येथे जे आहे ते स्वतः पडताळून पहा

trust.page.versionversion = आवृत्ती { $version }

trust.page.viewproduct = { $product } पहा

trust.page.wedonthaveapageatthataddress = त्या पत्त्यावर आमचे पेज नाही

trust.page.whatitmeans = याचा अर्थ

trust.page.whatthisdoesnotprove = यातून काय सिद्ध होत नाही

trust.page.whatthisproves = यातून काय सिद्ध होते

trust.page.whycoverageisstatednotimplied = काय समाविष्ट आहे ते गृहीत न धरता स्पष्ट का सांगितले आहे

trust.page.windows = windows

trust.picker.browser = ब्राउझरची भाषा

trust.picker.current = भाषा: { $language }

trust.picker.label = भाषा

trust.product.recordunavailable = { $version } ची नोंद तपासता आली नाही ({ $reason }), म्हणून तिने केलेला एकही दावा येथे दाखवलेला नाही.

trust.product.summaryempty = या रजिस्टरमध्ये { $product } याची स्वाक्षरी असलेली एकही नोंद नाही.

trust.product.summaryfailed = या रजिस्टरवरून { $product } याची एकही नोंद तयार करता आली नाही.

trust.product.summaryjournalcount = { $count ->
     [one] या रजिस्टरमध्ये solstone च्या जर्नलच्या रिलीजची स्वाक्षरी असलेली { $count } नोंद आहे: आवृत्ती { $version }, प्रकाशन { $date }.
    *[other] या रजिस्टरमध्ये solstone च्या जर्नलच्या रिलीजच्या स्वाक्षरी असलेल्या { $count } नोंदी आहेत. सर्वात अलीकडची: आवृत्ती { $version }, प्रकाशन { $date }.
}

trust.product.summarynov1v2unchecked = { $product } याची v1 नोंद सूचीत नाही. v2 रजिस्टर तपासता आले नाही.

trust.product.summarynovalidv2 = { $product } याची v1 नोंद सूचीत नाही. खालच्या v2 नोंदी पहा.

trust.product.summarytipfailed = या रजिस्टरवरून { $product } याची सर्वात नवीन नोंद तयार करता आली नाही.

trust.product.summarytipinvalid = हे पेज तयार झाले तेव्हा { $product } ({ $version }) याच्या नोंदीची पडताळणी झाली नाही. कारणासाठी खालचा पडताळणी भाग पहा.

trust.product.summarytipunavailable = हे पेज तयार झाले तेव्हा { $product } ({ $version }) याची नोंद तपासता आली नाही. कारणासाठी खालचा पडताळणी भाग पहा.

trust.product.summaryv1failed = या रजिस्टरवरून { $product } याची एक v1 नोंद तयार करता आली नाही.

trust.product.versionsummaryfresh = ही { $product } { $version } ची स्वाक्षरी असलेली नोंद आहे. प्रकाशन: { $published_utc }. या उत्पादनाचा वेगळी स्वाक्षरी असलेला ताजेपणाचा पॉइंटर { $valid_until } पर्यंत वैध आहे. हे पेज तयार झाले तेव्हा नोंदीची आणि तिच्या स्वाक्षरीची पडताळणी झाली.

trust.product.versionsummaryinvalid = हे पेज तयार झाले तेव्हा { $product } { $version } च्या या नोंदीची पडताळणी झाली नाही. कारणासाठी खालचा पडताळणी भाग पहा.

trust.product.versionsummaryunavailable = हे पेज तयार झाले तेव्हा { $product } { $version } ची ही नोंद तपासता आली नाही. कारणासाठी खालचा पडताळणी भाग पहा.

trust.software.journalplatforms = जर्नलच्या सर्वात नवीन नोंदीत ({ $version }) या प्लॅटफॉर्मच्या फाइल आहेत: { $platforms }.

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
    *[other] { $sp2 }fetched { $count } object(s)
}

trust.verify.fetchedcountobjectsbeforerejecting = { $count ->
     [one] { $sp2 }fetched { $count } object(s) before rejecting
    *[other] { $sp2 }fetched { $count } object(s) before rejecting
}

trust.verify.fingerprintline = { $sp2 }fingerprint    { $fingerprint }

trust.verify.rejectedlinkreason = { $tok } { $link }/{ $reason }

trust.verify.rejectedreason = { $tok } { $reason }

trust.verify.rolefailedreason = { $sp4 }{ $role } failed ({ $reason })

trust.verify.rolestate = { $sp4 }{ $role } { $state }

trust.verify.rolestatevversion = { $sp4 }{ $role } { $state } (v{ $version })

trust.vocab.afiledidnotmatchitssigneddescription = एक फाइल तिच्या स्वाक्षरी असलेल्या वर्णनाशी जुळली नाही

trust.vocab.afiledidnotparse = एक फाइल पार्स झाली नाही

trust.vocab.anolderversionwasservedthanonealreadyseen = आधी दिसलेल्या आवृत्तीपेक्षा जुनी आवृत्ती मिळाली

trust.vocab.asignaturedidnotcheckout = एक स्वाक्षरी तपासणीत बरोबर ठरली नाही

trust.vocab.asserteduntil = या वेळेपर्यंत ताजे असल्याचा दावा

trust.vocab.av1objectdidnotmatchthemanifest = एक v1 ऑब्जेक्ट मॅनिफेस्टशी जुळले नाही

trust.vocab.couldnotbechecked = तपासता आले नाही

trust.vocab.didnotverify = पडताळणी झाली नाही

trust.vocab.evidencefreshness = पुराव्याचा ताजेपणा

trust.vocab.expired = मुदत संपली

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = कोणत्याही रिलीजच्या "मूळ पुरावा" तक्त्यातून ledger-entry.json आणि ledger-entry.json.minisig डाउनलोड करा, आणि /keys/ वर नाव दिलेली पिन केलेली की फाइलही डाउनलोड करा. मग हे चालवा:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = धोरणात याची साइनिंग की असुरक्षित झाल्याचे नमूद आहे

trust.vocab.method1av1recordwithminisign = पद्धत 1: एक v1 नोंद, minisign वापरून

trust.vocab.method2thev2registerwithverifyv2 = पद्धत 2: v2 रजिस्टर, verify-v2 वापरून

trust.vocab.method3onev2recordwithverifyrelease = पद्धत 3: एक v2 नोंद, verify-release वापरून

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = अजून नोंद नाही

trust.vocab.notattempted = प्रयत्न केलेला नाही

trust.vocab.nottimebound = वेळेचे बंधन नाही

trust.vocab.oneofitssignedvaliditywindowshadpassed = त्याची स्वाक्षरी असलेली एक वैधता मुदत संपली होती

trust.vocab.partoftheregistercouldnotbefetchedorchecked = रजिस्टरचा काही भाग मिळवता किंवा तपासता आला नाही

trust.vocab.paused = पॉज केले

trust.vocab.publication = प्रकाशन

trust.vocab.rebuild = पुन्हा बिल्ड करणे

trust.vocab.register = ▤ रजिस्टर

trust.vocab.releasetimeline = रिलीजची टाइमलाइन

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = /keys/ वर लिंक असलेली रूटची मूळ फाइल tuf-root.json या नावाने बाइट दर बाइट तशीच सेव्ह करा. ती सेव्ह केलेली कॉपी म्हणजे तुमची पिन. वापरण्याआधी ती साक्षी लॉगशी ताडून पहा: तुमच्या कॉपीतल्या signed.version चे नाव असलेली sha256 ची ओळ शोधा आणि तिचा हॅश तुमच्या कॉपीच्या बाइटच्या sha256 शी जुळतो का ते पहा. मग तुमच्या कॉपीत रूटच्या भूमिकेसाठी दिलेले की ID त्या ओळीच्या वरच्या सर्वात जवळच्या की ID च्या ओळीशी जुळतात का ते पहा. मग त्याहून वरच्या आवृत्तीची ओळ नाही याची खात्री करा, कारण लॉगमध्ये आधीच्या प्रत्येक आवृत्तीची ओळ राहते, तर पिनमध्ये एकच असते. मग हे चालवा:

trust.vocab.signaturedidnotverify = स्वाक्षरीची पडताळणी झाली नाही

trust.vocab.signed = ✓ स्वाक्षरी आहे

trust.vocab.signingkeys = साइनिंग की

trust.vocab.solpbcsays = ◆ sol pbc सांगते

trust.vocab.solstoneforlinux = linux साठी solstone

trust.vocab.solstoneformacos = macos साठी solstone

trust.vocab.solstonefortmux = solstone for tmux

trust.vocab.solstoneforwindows = windows साठी solstone

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = पडताळणी साधनाने स्वतः सेव्ह केलेली स्थिती परत वाचता आली नाही

trust.vocab.thecheckreportedreason = तपासणीने कळवलेले कारण: "{ $reason }"

trust.vocab.thejournal = जर्नल

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = नोंद ज्या नावाने प्रकाशित झाली ते नाव तिच्यात नाही

trust.vocab.therootsrolesetupdidnotcheckout = रूटमधील भूमिकांची रचना तपासणीत बरोबर ठरली नाही

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = साइनिंग की या नोंदीसाठी अधिकृत नव्हती

trust.vocab.thev1signingkey = v1 साइनिंग की

trust.vocab.thev2signingroot = v2 साइनिंग रूट

trust.vocab.thewitnessloglinesforthisroot = या रूटसाठी साक्षी लॉगच्या ओळी

trust.vocab.thisisthesignedrecordofproductversionpublish1 = ही { $product } { $version } ची स्वाक्षरी असलेली नोंद आहे. प्रकाशन: { $published_utc }. ही v1 साखळीतील शेवटची नोंद नाही, त्यामुळे तिला ताजेपणाची स्वतःची मुदत नाही. ती फक्त साखळीतल्या शेवटच्या नोंदीला असते. या नोंदीची स्वाक्षरी जशी प्रकाशित झाली अगदी तशीच आहे, आणि आजही पडताळता येते.

trust.vocab.thisisthesignedrecordofproductversionpublish2 = ही { $product } { $version } ची स्वाक्षरी असलेली नोंद आहे. प्रकाशन: { $published_utc }. यासारख्या, नंतर नवीन नोंद आलेल्या नोंदींना ताजेपणाची स्वतःची मुदत दिली जात नाही. ताजे असल्याचा वेगळी स्वाक्षरी असलेला दावा फक्त साखळीतल्या सध्याच्या शेवटच्या नोंदीला असतो. या नोंदीची स्वतःची स्वाक्षरी जशी प्रकाशित झाली अगदी तशीच आहे, आणि आजही स्वतंत्रपणे पडताळता येते.

trust.vocab.thisisthesignedrecordofproductversionpublish3 = ही { $product } { $version } ची स्वाक्षरी असलेली नोंद आहे. प्रकाशन: { $published_utc }. ही साखळीतली सध्याची शेवटची नोंद आहे, पण तिचा वेगळी स्वाक्षरी असलेला ताजेपणाचा पॉइंटर तपासता आला नाही ({ $reason }). हे या तपासणीबद्दलचे विधान आहे, नोंदीच्या स्वतःच्या स्वाक्षरीबद्दलचे नाही. ती स्वाक्षरी जशी प्रकाशित झाली अगदी तशीच आहे, आणि आजही स्वतंत्रपणे पडताळता येते.

trust.vocab.thispageshowsonefactratherthanfourseparatea = हे पेज चार वेगवेगळ्या बाजूंऐवजी एकच तथ्य दाखवते: नोंदीच नसल्यामुळे ताजेपणाची मुदत नाही, पडताळण्यासारखे काही नाही आणि पुन्हा बिल्ड करण्यासारखेही काही नाही.

trust.vocab.thisportalisforallofsolstonenotonlythejour = हे पोर्टल फक्त जर्नलसाठी नाही, संपूर्ण solstone साठी आहे. sol pbc जशा उत्पादनांच्या रिलीजच्या नोंदी प्रकाशित करते, तशी ती उत्पादने येथे सूचीत येतात. सूचीतल्या एखाद्या उत्पादनाच्या नोंदी नसतील, तर तिथे तसे सांगितले आहे.

trust.vocab.v1record = v1 नोंद

trust.vocab.v1releasetimelineclosedchain = v1 रिलीजची टाइमलाइन (बंद झालेली साखळी)

trust.vocab.v2record = v2 नोंद

trust.vocab.v2registernotchecked = v2 रजिस्टर तपासलेले नाही

trust.vocab.v2releaserecords = v2 रिलीजच्या नोंदी

trust.vocab.verification = पडताळणी

trust.vocab.verifier = ⟳ पडताळणी साधन

trust.vocab.whattherecordsaysitproves = नोंदीच्या म्हणण्यानुसार तिच्यातून काय सिद्ध होते

trust.vocab.whatthev1recordsdonotprove = v1 नोंदींतून काय सिद्ध होत नाही

trust.vocab.whatthev1recordsprove = v1 नोंदींतून काय सिद्ध होते

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = तीच पिन केलेली tuf-root.json फाइल वापरा. नोंदीचे दिसणारे नाव नाही, तर नोंदीच्या पाथमध्ये (software/PRODUCT/VERSION) जसे आहेत तसेच उत्पादन ID आणि आवृत्ती द्या. मग हे चालवा:

trust.whitepapers.columndescribes = या तारखेच्या सेवेचे वर्णन

trust.whitepapers.columnpublished = प्रकाशन

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.columnversion = आवृत्ती

trust.whitepapers.currentversion = { $version } (सध्याची)

trust.whitepapers.footnote = आवृत्ती { $version } ही पहिली सार्वजनिक आवृत्ती आहे. तुमच्याकडील कॉपी तपासण्यासाठी तिचा SHA-256 येथे दिलेल्या SHA-256 शी ताडून पहा.

trust.whitepapers.heading = श्वेतपत्रिका

trust.whitepapers.homelink = या श्वेतपत्रिकेची प्रत्येक सार्वजनिक आवृत्ती

trust.whitepapers.lead = सेवा बदलते तेव्हा आम्ही ही श्वेतपत्रिका अपडेट करतो. जुन्या आवृत्त्या आम्ही प्रकाशित केल्या तशाच येथे राहतात, त्यामुळे एखाद्या संदर्भात जिचे नाव आहे ती आवृत्ती तुम्ही अजूनही वाचू शकता. प्रत्येक जुनी आवृत्ती तिच्या तारखेच्या सेवेचे वर्णन करते, आणि त्यातील काही गोष्टी आता खऱ्या नाहीत.

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.readcurrent = सध्याची आवृत्ती वाचा (आवृत्ती { $version }, PDF)

trust.whitepapers.title = श्वेतपत्रिका · trust.solstone.app
