trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = दावा { $when } तक

trust.axis.detail = विवरण

trust.axis.freshuntilwhen = { $when } तक ताज़ा

trust.axis.howthiswaschecked = इसकी जाँच कैसे हुई

trust.axis.item = आइटम

trust.axis.key = कुंजी

trust.axis.notesha256digestbyteslength = { $length ->
    [one] { $note } { $tok } { $digest } बाइट { $length }
   *[other] { $note } { $tok } { $digest } बाइट { $length }
}

trust.axis.raw = मूल रूप में

trust.axis.signed = हस्ताक्षरित

trust.axis.signedwhen = { $when } को हस्ताक्षर हुए

trust.axis.stamp = { $when } को अवधि खत्म हुई

trust.axis.verified = सत्यापित

trust.axis.verifiedwhen = { $when } को सत्यापित

trust.chrome.backto = { $product } पर वापस जाएँ

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = v1 रिलीज़ रिकॉर्ड को v2 रूट से जोड़ने वाला एक मैनिफ़ेस्ट इस पेज को बनाते समय सत्यापित नहीं हुआ ({ $reason })। जाँच वहीं रुक गई। इससे किसी v1 रिकॉर्ड पर फ़ैसला नहीं होता। हर रिकॉर्ड की अपनी जाँच उसके पेज पर है।

trust.copy.arecordofproductversionwasexpectedbasisandi = { $product } { $version } का रिकॉर्ड यहाँ होने की उम्मीद थी ({ $basis }), पर इस रजिस्टर में वह नहीं है। यह रजिस्टर की कमी है। इससे रिलीज़ के बारे में कोई प्रमाण नहीं मिलता।

trust.copy.asignedvaliditywindowonthisregisterhadpassed = इस रजिस्टर की हस्ताक्षरित वैधता अवधि { $date } तक खत्म हो चुकी थी। उस तारीख के बाद रिकॉर्ड फिर नहीं जाँचे गए। यह sol pbc के दावे की उम्र बताता है। किसी रिकॉर्ड के हस्ताक्षर पर इससे कोई फ़ैसला नहीं होता।

trust.copy.eachproductbelowshowswhetherithasasignedrec = नीचे हर उत्पाद के लिए बताया गया है कि उसका कोई हस्ताक्षरित v1 या v2 रिकॉर्ड इस रजिस्टर में है या नहीं। हर रिकॉर्ड में ठीक उन्हीं फ़ाइलों की सूची है जिन पर वह लागू होता है। ऐप स्टोर से जारी ऐप (iOS, Android) के लिए sol pbc का कोई फ़ाइल URL या यहाँ कोई रिकॉर्ड नहीं है। इससे पता चलता है कि वे बिल्ड कैसे पहुँचाए जाते हैं। यह उनके बारे में कोई दावा नहीं है। किसी उत्पाद का नाम सूची में न होना या किसी वर्शन का रिकॉर्ड न होना इस बात का प्रमाण नहीं है कि कुछ जारी नहीं हुआ। इसका मतलब है कि इस रजिस्टर में उसका कोई रिकॉर्ड नहीं है।

trust.copy.everyrecordonthissiteissignedandyoucanchec = इस साइट के हर रिकॉर्ड पर हस्ताक्षर हैं। उन्हें खुद जाँचने के लिए साथ में प्रकाशित सार्वजनिक कुंजी का इस्तेमाल करें। सही हस्ताक्षर बताते हैं कि हमारे हस्ताक्षर करने के बाद रिकॉर्ड में बदलाव नहीं हुआ। उनसे पता नहीं चलता कि सॉफ़्टवेयर सुरक्षित है या बताए गए तरीके से काम करता है।

trust.copy.newestrecordedreleaseversionsigneddate = रिकॉर्ड में सबसे नई रिलीज़ { $version } ({ $date } को हस्ताक्षर हुए)

trust.copy.nonepublishedyet = अभी कुछ प्रकाशित नहीं हुआ

trust.copy.publicationtothisregisterispausedrightnowby = हमारे फ़ैसले से इस रजिस्टर में प्रकाशन अभी रुका है। इसकी वजह कोई घटना या सेवा में रुकावट नहीं है। sol pbc सभी solstone सतहों पर एक साथ रिलीज़ होने तक नए हस्ताक्षरित रिकॉर्ड रोक रहा है। तब हम फिर तय करेंगे कि रिकॉर्ड प्रकाशित करें या नहीं। यहाँ पहले से प्रकाशित हर रिकॉर्ड जस का तस प्रकाशित है और उसी रूप में सत्यापित किया जा सकता है।

trust.copy.publishingrecords = रिकॉर्ड का प्रकाशन

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc ने अपना v2 हस्ताक्षर रूट बना लिया है और उससे v1 रिलीज़ रिकॉर्ड जोड़ दिए हैं। उस रूट के तहत अभी कोई रिलीज़ रिकॉर्ड प्रकाशित नहीं हुआ है। हर v1 रिकॉर्ड जस का तस प्रकाशित है और v1 कुंजी से सत्यापित किया जा सकता है।

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc ने अपना v2 हस्ताक्षर रूट बना लिया है और उससे { $products } के v1 रिलीज़ रिकॉर्ड जोड़ दिए हैं। बाकी v1 रिलीज़ रिकॉर्ड अभी नहीं जुड़े हैं। उस रूट के तहत अभी कोई रिलीज़ रिकॉर्ड प्रकाशित नहीं हुआ है। हर v1 रिकॉर्ड जस का तस प्रकाशित है और v1 कुंजी से सत्यापित किया जा सकता है।

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc ने अपना v2 हस्ताक्षर रूट बना लिया है। हर v1 रिकॉर्ड जस का तस प्रकाशित है और v1 कुंजी से सत्यापित किया जा सकता है।

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc ने अपना v2 हस्ताक्षर रूट बना लिया है। उस रूट के तहत अभी कोई रिलीज़ रिकॉर्ड प्रकाशित नहीं हुआ है। हर v1 रिकॉर्ड जस का तस प्रकाशित है और v1 कुंजी से सत्यापित किया जा सकता है।

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc ने अपने कुछ सॉफ़्टवेयर के लिए हस्ताक्षरित रिकॉर्ड प्रकाशित किए हैं। हो सकता है कि वे सभी सॉफ़्टवेयर के लिए न हों।

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc अपने v2 हस्ताक्षर रूट के तहत रिलीज़ रिकॉर्ड प्रकाशित करता है। पहला रिकॉर्ड { $product } { $version } का है। सॉफ़्टवेयर पेज पर उन उत्पादों की सूची है जिनका रिकॉर्ड यहाँ है।

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = Linux के लिए solstone और Windows के लिए solstone, जर्नल से अलग हैं। रजिस्टर में इनके बारे में जो दिखता है, वह सिर्फ़ उन ऐप पर लागू होता है।

trust.copy.solstoneisatrademarkofsolpbc = solstone, sol pbc का ट्रेडमार्क है।

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = कि हमारे रजिस्टर में अभी Windows की किसी रिलीज़ का हस्ताक्षरित रिकॉर्ड नहीं है।

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = कि sol pbc ने ठीक इन्हीं बिल्ड फ़ाइलों, उनके डाइजेस्ट और उनकी रिलीज़ की तारीख बताने वाले रिकॉर्ड पर हस्ताक्षर किए, और शृंखला की हर प्रविष्टि उसके ठीक पहले वाली प्रविष्टि से सही जुड़ी है।

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = कि sol pbc ने इस रिलीज़ की ठीक उन्हीं बिल्ड फ़ाइलों, उनके डाइजेस्ट और रिलीज़ की तारीख बताने वाले रिकॉर्ड पर हस्ताक्षर किए।

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = कि sol pbc की हस्ताक्षर कुंजी ने बताई गई तारीख और समय पर ठीक उन्हीं बिल्ड फ़ाइलों की पुष्टि की जिनके नाम, आकार और हैश रिकॉर्ड में हैं, और यह प्रविष्टि शृंखला में उसके ठीक पहले वाली प्रविष्टि से सही जुड़ी है।

trust.copy.thatsolstonehasneverbeenreleasedforwindows = कि Windows के लिए solstone कभी जारी नहीं हुआ।

trust.copy.thattheseareallthejournalversionsweverelease = कि ये जर्नल के सभी जारी किए गए वर्शन हैं या यही दर्ज वर्शन अभी आपके यहाँ चल रहा है।

trust.copy.thatthesourcecodewepointtoproducedtheseexac = कि हमारे बताए सोर्स कोड से ठीक यही बाइट बने (हम वही बिल्ड दोबारा बना सकने का दावा नहीं करते), या यही वर्शन अभी इंस्टॉल है या डाउनलोड के लिए उपलब्ध है।

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = कि हमने Linux के लिए सिर्फ़ यही रिलीज़ जारी की है या यही अभी आपके यहाँ चल रही है।

trust.copy.thecommandexited2becauseitcouldntreaditsinp = कमांड अपने इनपुट पढ़ नहीं सकी, इसलिए एग्ज़िट कोड 2 के साथ बंद हुई। अक्सर वजह पिन की गई रूट फ़ाइल होती है। जाँच हुई ही नहीं। यह जाँच में विफलता से अलग है और रिकॉर्ड के बारे में कोई प्रमाण नहीं है।

trust.copy.thecommandexited2becausethepinnedrootcouldnt = पिन किया गया रूट पढ़ा नहीं जा सका, इसलिए कमांड एग्ज़िट कोड 2 के साथ बंद हुई। जाँच हुई ही नहीं। यह जाँच में विफलता से अलग है और रजिस्टर के बारे में कोई प्रमाण नहीं है।

trust.copy.thecommandprintedacceptedandexited0theregist = कमांड ने { $tok } दिखाया और एग्ज़िट कोड 0 के साथ पूरी हुई: आपने जो रजिस्टर मँगाया, वह आपके पिन किए गए रूट की अधिकृत कुंजियों से हस्ताक्षरित रजिस्टर से मेल खाता है, हर रिकॉर्ड के बाइट उसके हस्ताक्षरित वर्णन से मेल खाते हैं, और इसे चलाते समय कोई हस्ताक्षरित वैधता अवधि बीती नहीं थी।

trust.copy.thecommandprintedacceptedreleaserecordandexit = कमांड ने { $tok } दिखाया और एग्ज़िट कोड 0 के साथ पूरी हुई: रिकॉर्ड आपके पिन किए गए रूट से सत्यापित हुआ, उसके हस्ताक्षर की जाँच एक अधिकृत कुंजी से हुई, और उसमें दर्ज हर फ़ाइल लाकर उसकी दर्ज लंबाई और { $tok2 } से मिलाई गई।

trust.copy.thecommandprintedrejectedwithareasonandexite1 = कमांड ने एक कारण के साथ { $tok } दिखाया और एग्ज़िट कोड 1 के साथ बंद हुई; कारण पढ़ें। "{ $tok2 }" का अर्थ है कि sol pbc की एक हस्ताक्षरित वैधता अवधि बीत चुकी है (यह sol pbc के दावे के बारे में है, किसी रिकॉर्ड के हस्ताक्षर के बारे में नहीं)। "{ $tok3 }" या "{ $tok4 }" का अर्थ है कि कोई ऑब्जेक्ट लाया नहीं जा सका और जाँच पूरी नहीं हुई। "{ $tok5 }" रजिस्टर की नहीं, आपके कंप्यूटर की किसी फ़ाइल की ओर इशारा करता है; "{ $tok6 }" का अर्थ है कि कोई फ़ाइल पढ़ी या पार्स नहीं की जा सकी; विवरण पंक्ति हमेशा फ़ाइल नहीं, बल्कि फ़ील्ड का नाम बताती है, इसलिए पहली बार चलाने पर पहले अपनी सहेजी गई रूट फ़ाइल जाँचें। किसी भी अन्य कारण का अर्थ है कि जो { $tok7 } ने दिया, वह जाँच में सही नहीं निकला।

trust.copy.thecommandprintedrejectedwithareasonandexite2 = कमांड ने एक कारण के साथ { $tok } दिखाया और एग्ज़िट कोड 1 के साथ बंद हुई; कारण पढ़ें। { $tok2 } का अर्थ है कि आपने जो उत्पाद ID या वर्शन टाइप किया वह मान्य नाम नहीं है; { $tok3 } का अर्थ है कि उस उत्पाद ID और वर्शन के तहत कोई रिकॉर्ड मौजूद नहीं है, जो रजिस्टर में कमी है, न कि किसी रिलीज़ के बारे में प्रमाण। ट्रस्ट-स्टोर से जुड़ा कारण आपके कंप्यूटर की किसी फ़ाइल की ओर इशारा करता है। डेटा लाने से जुड़ा कारण बताता है कि कोई फ़ाइल प्राप्त नहीं हो सकी और जाँच पूरी नहीं हुई। { $tok4 } का वही अर्थ है जो तरीका 2 में है। यहाँ दी गई कमांड के साथ किसी अन्य कारण का अर्थ है कि आपको मिला रजिस्टर, रिकॉर्ड या उसमें दर्ज कोई फ़ाइल जाँच में सही नहीं निकली।

trust.copy.thedistributedfilesthemselvesarenthostedonthi = वितरित फ़ाइलें खुद इस प्रमाण साइट पर होस्ट नहीं की जातीं। ऊपर के हस्ताक्षरित रिकॉर्ड में उनके नाम और डाइजेस्ट दिए हैं। इनकी जाँच के लिए आपके पास जो फ़ाइल है उसका हैश निकालें और यहाँ दिए डाइजेस्ट से मिलाएँ। लिंक खोलकर यह जाँच नहीं होती।

trust.copy.theproductsbelowaretheoneswevepublishedatle = नीचे वे उत्पाद हैं जिनका हमने कम से कम एक हस्ताक्षरित रिकॉर्ड प्रकाशित किया है। किसी उत्पाद का नाम न होना या किसी सूचीबद्ध उत्पाद के दो दर्ज वर्शन के बीच कोई रिकॉर्ड न होना इस बात का प्रमाण नहीं है कि उस बीच कुछ जारी नहीं हुआ। बस हमारे रजिस्टर में उसका रिकॉर्ड नहीं है। यह हमारे रजिस्टर के बारे में है। हमने क्या जारी किया, इसके बारे में कोई दावा नहीं है।

trust.copy.therearethreewaystocheckwhatisherev1record = यहाँ दी जानकारी की जाँच के तीन तरीके हैं। v1 रिकॉर्ड की जाँच minisign और v1 कुंजी से होती है। पूरे v2 रजिस्टर की जाँच verify-v2 से पिन किए गए v2 रूट के आधार पर होती है। एक v2 रिकॉर्ड की जाँच verify-release से होती है। यह उस रिकॉर्ड के अपने हस्ताक्षर को भी खोलता है और उसमें बताई फ़ाइलें लाता है। हर रिकॉर्ड के पेज पर उसकी शृंखला दी गई है।

trust.copy.therecordforversiondidnotverifyreasonsonoth = { $version } का रिकॉर्ड सत्यापित नहीं हुआ ({ $reason }), इसलिए उसके दावे यहाँ नहीं दिखाए गए हैं।

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = रिकॉर्ड में बताया गया है कि उससे क्या साबित होता है और क्या नहीं। नीचे की दोनों सूचियाँ हस्ताक्षरित रिकॉर्ड से शब्दशः दिखाई गई हैं।

trust.copy.theregistermovesfromthev1tipprevtothefirst = रजिस्टर v1 के आखिरी रिकॉर्ड { $prev } से सीधे पहले v2 रिकॉर्ड { $next } पर जाता है। बीच के वर्शन का यहाँ कोई रिकॉर्ड नहीं है। यह रजिस्टर के बारे में है। इससे पता नहीं चलता कि क्या जारी हुआ।

trust.copy.theresnorecordhereforthatversionthatisntevi = उस वर्शन का यहाँ कोई रिकॉर्ड नहीं है। इससे यह साबित नहीं होता कि वह जारी नहीं हुआ। बस हमारे रजिस्टर में उसकी कोई हस्ताक्षरित प्रविष्टि नहीं है।

trust.copy.theresnorecordhereforversionthechainrunsfro = { $version } का यहाँ कोई रिकॉर्ड नहीं है। शृंखला इसके बिना { $prev } से { $next } तक जाती है। रजिस्टर की इस कमी से यह साबित नहीं होता कि { $version } कभी जारी नहीं हुआ।

trust.copy.theresnothingatthisaddressheadbacktothetrus = इस पते पर कुछ नहीं है। भरोसा पोर्टल के होम पेज पर लौटें या किसी उत्पाद के लिए सॉफ़्टवेयर रजिस्टर देखें।

trust.copy.theselinesarepublishedatmorethanonelocation = इन पंक्तियों को नीचे दी गई एक से ज़्यादा जगहों पर प्रकाशित किया गया है। वे जगहें sol pbc के नियंत्रण में हैं। इनसे पहले से पिन किए गए रूट का मिलान किया जा सकता है, लेकिन ये खुद भरोसे का रूट नहीं हैं। गवाह लॉग में रूट का हर वर्शन एक sha256 पंक्ति जोड़ता है। कुंजी ID की पंक्ति उसके नीचे की हर sha256 पंक्ति पर लागू है और कुंजियों का सेट बदलने पर ही फिर दिखती है।

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = हस्ताक्षर की जाँच सही रही। यह ठीक वही रिकॉर्ड है जिस पर हमने हस्ताक्षर किए थे। इसमें बदलाव नहीं हुआ है।

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = हस्ताक्षर की जाँच सही नहीं रही। इस कॉपी पर भरोसा न करें और हमें बताएँ कि यह आपको कहाँ से मिली।

trust.copy.thev1chainofproductclosedatversionitishist = { $product } की v1 शृंखला { $version } पर बंद हो गई। अब यह ऐतिहासिक रिकॉर्ड है। इसके हस्ताक्षर मौजूद हैं और इसे अब भी v1 कुंजी से सत्यापित किया जा सकता है। इसमें किसी चीज़ पर दोबारा हस्ताक्षर नहीं हुए और कुछ भी दूसरी जगह नहीं भेजा गया।

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = v1 शृंखला में Windows के लिए solstone की कोई रिलीज़ दर्ज नहीं हुई। शृंखला बंद है, इसलिए उसमें आगे भी उसका कोई रिकॉर्ड नहीं आएगा। Windows के लिए solstone का कोई भी रिकॉर्ड v2 रूट के तहत आएगा और इस पेज पर दिखेगा।

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    [one] हस्ताक्षरित मैनिफ़ेस्ट v1 रिलीज़ रिकॉर्ड ({ $count } ऑब्जेक्ट) को v2 रूट से जोड़ते हैं। इस पेज को बनाते समय उन सभी की जाँच सही रही।
   *[other] हस्ताक्षरित मैनिफ़ेस्ट v1 रिलीज़ रिकॉर्ड ({ $count } ऑब्जेक्ट) को v2 रूट से जोड़ते हैं। इस पेज को बनाते समय उन सभी की जाँच सही रही।
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    [one] { $products } के v1 रिलीज़ रिकॉर्ड ({ $count } ऑब्जेक्ट) हस्ताक्षरित मैनिफ़ेस्ट के ज़रिए v2 रूट से जुड़े हैं। इस पेज को बनाते समय उन मैनिफ़ेस्ट की जाँच सही रही। बाकी v1 रिलीज़ रिकॉर्ड अभी नहीं जुड़े हैं।
   *[other] { $products } के v1 रिलीज़ रिकॉर्ड ({ $count } ऑब्जेक्ट) हस्ताक्षरित मैनिफ़ेस्ट के ज़रिए v2 रूट से जुड़े हैं। इस पेज को बनाते समय उन मैनिफ़ेस्ट की जाँच सही रही। बाकी v1 रिलीज़ रिकॉर्ड अभी नहीं जुड़े हैं।
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = इस पेज को बनाते समय v2 रजिस्टर सत्यापित नहीं हुआ ({ $reason }), इसलिए उसमें से कुछ भी यहाँ नहीं दिखाया गया है। यह इस जाँच के बारे में है। किसी रिकॉर्ड पर इससे कोई फ़ैसला नहीं होता।

trust.copy.thisfiledescribesthev1chaininthev1chainsow = यह फ़ाइल v1 शृंखला का वर्णन उसी के शब्दों में करती है। इसे ठीक वैसे ही दिखाया गया है जैसे यह प्रकाशित हुई थी।

trust.copy.thisisthesignedrecordofproductversionpublish1 = यह { $product } { $version } का हस्ताक्षरित रिकॉर्ड है। इसे { $published_utc } को प्रकाशित किया गया। उत्पाद के ताज़ा होने का दावा करने वाला अलग से हस्ताक्षरित पॉइंटर { $valid_until } तक वैध था। वह अवधि बीत चुकी है और इस रिकॉर्ड की v1 शृंखला बंद है, इसलिए बाद का कोई नया v1 पॉइंटर इसकी वैधता नहीं बढ़ाता। रिकॉर्ड और हस्ताक्षर ठीक उसी रूप में हैं जिस रूप में वे प्रकाशित हुए थे, और आज भी सत्यापित किए जा सकते हैं।

trust.copy.thisisthesignedrecordofproductversionpublish2 = यह { $product } { $version } का हस्ताक्षरित रिकॉर्ड है। इसे { $published_utc } को प्रकाशित किया गया। उत्पाद के ताज़ा होने का दावा करने वाला अलग से हस्ताक्षरित पॉइंटर { $valid_until } तक वैध था। वह अवधि बीत चुकी है। इसकी वजह प्रकाशन का रुकना है। रिकॉर्ड में कोई समस्या नहीं है। रिकॉर्ड और हस्ताक्षर ठीक उसी रूप में हैं जिस रूप में वे प्रकाशित हुए थे, और आज भी सत्यापित किए जा सकते हैं।

trust.copy.thisisthev2releaserecordofproductversionsig = यह { $product } { $version } का v2 रिलीज़ रिकॉर्ड है। इस पर { $issued_at } को हस्ताक्षर हुए। इसमें ठीक वही अंतिम बाइट दर्ज हैं जिन्हें sol pbc ने इस रिलीज़ के रूप में दर्ज किया: हर फ़ाइल का URL, लंबाई और { $tok }। रजिस्टर के { $asserted_until } तक ताज़ा होने का दावा किया गया है।

trust.copy.thiskeyverifieseverysignedrecordpublishedint = इस कुंजी से इस रजिस्टर में प्रकाशित हर हस्ताक्षरित रिकॉर्ड सत्यापित किया जा सकता है।

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = इस कुंजी से सिर्फ़ v1 शृंखला सत्यापित होती है। इससे किसी नई चीज़ पर हस्ताक्षर नहीं होते।

trust.copy.thispageisaboutproductthesolstoneappthejour = यह पेज { $product }, यानी solstone ऐप, के बारे में है। जर्नल अलग उत्पाद है और उसके अपने रिकॉर्ड हैं।

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = इस रजिस्टर में { $products } के रिकॉर्ड भी हैं। इस पोर्टल में उनके अपने पेज अभी नहीं हैं, इसलिए यहाँ सीधे मूल रिकॉर्ड के लिंक हैं।

trust.copy.thisregisterhasnosignedrecordsforawindowsre = इस रजिस्टर में Windows की किसी रिलीज़ के हस्ताक्षरित रिकॉर्ड नहीं हैं। इससे पता चलता है कि हमने इस रजिस्टर में क्या प्रकाशित किया। यह इस बारे में दावा नहीं है कि solstone Windows पर चलता है या नहीं। यहाँ शून्य रिकॉर्ड का मतलब है कि हमने अभी कोई दर्ज नहीं किया। हो सकता है कोई रिलीज़ दर्ज करने के लिए मौजूद हो।

trust.copy.thisregisterholdsav2releaserecordofproductv1 = इस रजिस्टर में { $product } { $version } का v2 रिलीज़ रिकॉर्ड है। इस पर { $issued_at } को हस्ताक्षर हुए।

trust.copy.thisregisterholdsav2releaserecordofproductv2 = इस रजिस्टर में { $product } { $version } का v2 रिलीज़ रिकॉर्ड है। इस पर { $issued_at } को हस्ताक्षर हुए। { $product } का v1 इतिहास नीचे जस का तस है और इसे अब भी v1 कुंजी से सत्यापित किया जा सकता है।

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    [one] इस रजिस्टर में Linux के लिए solstone की रिलीज़ का { $count } हस्ताक्षरित रिकॉर्ड है, संस्करण { $version }, प्रकाशित { $date }।
   *[other] इस रजिस्टर में Linux के लिए solstone की रिलीज़ के { $count } हस्ताक्षरित रिकॉर्ड हैं, सबसे हालिया संस्करण { $version }, प्रकाशित { $date }।
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = इस रजिस्टर में Windows के लिए solstone की रिलीज़ के हस्ताक्षरित रिकॉर्ड नहीं हैं।

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app पर sol pbc सरल भाषा में बताता है कि हमने अपने सॉफ़्टवेयर के बारे में क्या प्रकाशित किया है। मूल हस्ताक्षरित रिकॉर्ड transparency.solstone.app पर हैं। यह साइट उन्हें समझाती है और सीधे मूल रिकॉर्ड के लिंक देती है। यहाँ की कोई बात transparency.solstone.app के किसी रिकॉर्ड से अलग हो तो उस रिकॉर्ड पर भरोसा करें।

trust.copy.v1chainclosedatversionnov2recordinthisregi = v1 शृंखला { $version } पर बंद · इस रजिस्टर में v2 रिकॉर्ड नहीं

trust.copy.v1chainclosedatversionv2registernotchecked = v1 शृंखला { $version } पर बंद · v2 रजिस्टर की जाँच नहीं हुई

trust.copy.v1onlynonewsignatures = सिर्फ़ v1 · कोई नया हस्ताक्षर नहीं

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = v2 रिकॉर्ड की जाँच verify-v2 से होती है। यह पूरे रजिस्टर को sol pbc के v2 हस्ताक्षर रूट की पिन की गई कॉपी के आधार पर जाँचता है। जाँच सही रहने का मतलब है कि मिला रजिस्टर उसी से मेल खाता है जिस पर आपके पिन किए गए रूट की अधिकृत कुंजियों ने हस्ताक्षर किए, हर रिकॉर्ड के बाइट उसके हस्ताक्षरित वर्णन से मेल खाते हैं, और जाँच के समय sol pbc की किसी हस्ताक्षरित वैधता अवधि का समय नहीं बीता था। यह किसी रिकॉर्ड का अपना हस्ताक्षर नहीं खोलता। उसके लिए नीचे तरीका 3 है। इससे यह पता नहीं चलता कि आपने सही रूट पिन किया है। उसका मिलान कुंजियों के पेज पर दी गई गवाह लॉग की पंक्तियों से खुद करें। यह जाँच सिर्फ़ रजिस्टर के बारे में है। इससे रिकॉर्ड में बताए सॉफ़्टवेयर के बारे में कुछ पता नहीं चलता।

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release एक v2 रिकॉर्ड की जाँच करता है। यह रजिस्टर में आपके पिन किए गए रूट से रिकॉर्ड तक जाता है और रजिस्टर की अधिकृत हस्ताक्षर कुंजियों के आधार पर रिकॉर्ड के अपने हस्ताक्षर को जाँचता है। फिर रिकॉर्ड में दर्ज हर फ़ाइल उसके दर्ज URL से लाता है और मिले बाइट की लंबाई और sha256 को रिकॉर्ड से मिलाता है। जाँच सही रहने का मतलब है कि उस समय आपको मिली फ़ाइलें ठीक वही बाइट हैं जिन्हें sol pbc ने उस रिलीज़ के रूप में दर्ज किया। इससे यह पता नहीं चलता कि सॉफ़्टवेयर सुरक्षित है या आपके पास पहले से मौजूद बिल्ड के बाइट यही हैं। अपनी कॉपी का sha256 रिकॉर्ड से खुद मिलाएँ।

trust.copy.wecouldntcompletethecheckusuallyanetworkora = हम जाँच पूरी नहीं कर सके। आम तौर पर ऐसा हमारी तरफ़ के नेटवर्क या उपलब्धता की समस्या से होता है। यह जाँच में विफलता से अलग है और रिकॉर्ड के गलत होने का प्रमाण नहीं है।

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

trust.diag.operatordecision2026081218 = संचालक का फ़ैसला, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = संचालक का फ़ैसला, 2026-08-12/18: प्रकाशन जानबूझकर रोका गया है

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
    [one] नीचे { $count } सटीक लिंक
   *[other] नीचे { $count } सटीक लिंक
}

trust.home.registerrow = { $state ->
   *[empty] प्रकाशन रुका है · इस रजिस्टर में कोई रिकॉर्ड नहीं है
    [hasrecord] प्रकाशन रुका है · सबसे नई दर्ज रिलीज़ { $version } ({ $date } को प्रकाशित)
}

trust.home.verifylead =
    { $lead ->
   *[v1] किसी रिकॉर्ड को खुद कैसे सत्यापित करें
    [v2] यहाँ की जानकारी खुद कैसे सत्यापित करें
    }

trust.keys.linklabel = { $label ->
   *[v1] सार्वजनिक कुंजी
    [v2] हस्ताक्षर करने की कुंजियाँ
}

trust.keys.namedasexpectedatbuildtime = बिल्ड के समय अपेक्षित नाम मिला

trust.keys.rootintro = { $key_count ->
    [one] यह sol pbc का v2 हस्ताक्षर रूट है, वर्शन { $root_version }। इसमें एक कुंजी ID है। सिर्फ़ वही कुंजी हस्ताक्षर करती है। हर साल इसका नवीनीकरण होता है। गवाह लॉग की सारी पुरानी पंक्तियाँ प्रकाशित रहती हैं।
   *[other] यह sol pbc का v2 हस्ताक्षर रूट है, वर्शन { $root_version }। इसमें { $key_count } कुंजी ID हैं। इनमें से { $threshold } कुंजियों के हस्ताक्षर ज़रूरी हैं। हर साल इसका नवीनीकरण होता है। गवाह लॉग की सारी पुरानी पंक्तियाँ प्रकाशित रहती हैं।
}

trust.keys.thepinnedrootinthepublicverifierrepository = सत्यापन टूल की सार्वजनिक रिपॉज़िटरी में पिन किया गया रूट

trust.keys.thewitnesslogonsolpbcorg = solpbc.org पर गवाह लॉग

trust.page.aboutthisregister = इस रजिस्टर के बारे में

trust.page.aboutthisregistertrustsolstoneapp = इस रजिस्टर के बारे में · trust.solstone.app

trust.page.acceptedexit0 = { $tok }, एग्ज़िट कोड 0

trust.page.acceptedreleaserecordexit0 = { $tok }, एग्ज़िट कोड 0

trust.page.active = सक्रिय

trust.page.algorithm = एल्गोरिदम

trust.page.authorizationpolicy = प्राधिकरण नीति

trust.page.backtothesoftwareregister = सॉफ़्टवेयर रजिस्टर पर वापस जाएँ

trust.page.breadcrumb = नेविगेशन पाथ

trust.page.buildandverificationreportid = बिल्ड और सत्यापन रिपोर्ट, { $id }

trust.page.chainledgerderived = शृंखला का लेजर (शृंखला से तैयार)

trust.page.chainposition = शृंखला में जगह

trust.page.confidentialprocessingappliance = गोपनीय प्रोसेसिंग का उपकरण

trust.page.confidentialprocessingappliancerecord1630bf4pub = गोपनीय प्रोसेसिंग के उपकरण का रिकॉर्ड, 1630bf4: प्रकाशित

trust.page.confidentialprocessingappliancerecord8bd8173pub = गोपनीय प्रोसेसिंग के उपकरण का रिकॉर्ड, 8bd8173: प्रकाशित

trust.page.confidentialprocessingappliancerecord8e4291dpub = गोपनीय प्रोसेसिंग के उपकरण का रिकॉर्ड, 8e4291d: प्रकाशित

trust.page.confidentialprocessingappliancerecord9968c21pub = गोपनीय प्रोसेसिंग के उपकरण का रिकॉर्ड, 9968c21: प्रकाशित

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (सुरक्षा श्वेतपत्र, PDF)

trust.page.couldnotrunexit2 = चल नहीं सका, एग्ज़िट कोड 2

trust.page.curlorfetchfails = curl या fetch विफल

trust.page.degraded = सीमित

trust.page.ed25519 = ed25519

trust.page.entrysha256 = प्रविष्टि का sha256

trust.page.entrysignature = प्रविष्टि के हस्ताक्षर

trust.page.expectedrecordmissing = अपेक्षित रिकॉर्ड नहीं मिला

trust.page.fingerprint = फ़िंगरप्रिंट

trust.page.footer = फ़ुटर

trust.page.freshnessassertion = ताज़ा होने का दावा

trust.page.fullpublickeytext = सार्वजनिक कुंजी का पूरा टेक्स्ट

trust.page.godeeper = और जानें

trust.page.home = होम

trust.page.immutableentry = प्रविष्टि जिसे बदला नहीं जा सकता

trust.page.issuedat = जारी करने का समय

trust.page.issuetime = जारी करने का समय

trust.page.keys = कुंजियाँ

trust.page.keystrustsolstoneapp = कुंजियाँ · trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = सबसे नया दर्ज

trust.page.latestrecordedrelease = सबसे नई दर्ज रिलीज़

trust.page.linux = Linux

trust.page.mac = Mac

trust.page.mainnavigation = मुख्य नेविगेशन

trust.page.minisignsignatureovertheentry = प्रविष्टि पर minisign हस्ताक्षर

trust.page.minisignsignatureoverthepointer = पॉइंटर पर minisign हस्ताक्षर

trust.page.missingsubject = विषय मौजूद नहीं

trust.page.mutablelatestpointer = बदला जा सकने वाला नवीनतम पॉइंटर

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } और { $last }

trust.page.nativeproofreceipts = मूल जाँच की पुष्टियाँ

trust.page.noevidenceobjectatname = { $name } पर कोई प्रमाण ऑब्जेक्ट नहीं

trust.page.nopublishdate = प्रकाशन की तारीख नहीं है

trust.page.norecord = कोई रिकॉर्ड नहीं

trust.page.norecordatthisversion = इस वर्शन का कोई रिकॉर्ड नहीं

trust.page.norecordatthisversiontrustsolstoneapp = इस वर्शन का कोई रिकॉर्ड नहीं · trust.solstone.app

trust.page.norecordsinthisregister = इस रजिस्टर में कोई रिकॉर्ड नहीं है

trust.page.norecordwasconstructedforthisproduct = इस उत्पाद का कोई रिकॉर्ड तैयार नहीं हुआ

trust.page.notarawlink = मूल फ़ाइल का सीधा लिंक नहीं है

trust.page.notcheckedbecausethetipentryitselfcouldnotb = जाँच नहीं हुई क्योंकि आखिरी प्रविष्टि ही तैयार नहीं हो सकी

trust.page.notfoundtrustsolstoneapp = नहीं मिला · trust.solstone.app

trust.page.outcome = नतीजा

trust.page.pinnedroot = पिन किया गया रूट

trust.page.pointersignature = पॉइंटर के हस्ताक्षर

trust.page.policysha256 = नीति का sha256

trust.page.product = उत्पाद

trust.page.products = उत्पाद

trust.page.producttrustsolstoneapp = { $product } · { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } · { $tok }

trust.page.rawevidence = मूल प्रमाण

trust.page.rawkeyfile = कुंजी की मूल फ़ाइल

trust.page.rawrootfile = रूट की मूल फ़ाइल

trust.page.readingtheresult = नतीजे को समझें

trust.page.record = रिकॉर्ड

trust.page.recordedbytes = दर्ज बाइट

trust.page.recordproduct = रिकॉर्ड में दर्ज उत्पाद

trust.page.rejectedexit11 = { $tok }, एग्ज़िट कोड 1

trust.page.rejectedexit12 = { $tok }, एग्ज़िट कोड 1

trust.page.releasemanifests = रिलीज़ के मैनिफ़ेस्ट

trust.page.releaserecord = रिलीज़ रिकॉर्ड

trust.page.retired = निवृत्त

trust.page.rootfilesha256 = रूट फ़ाइल का sha256

trust.page.rootkeyids = रूट की कुंजी ID

trust.page.rootversion = रूट का वर्शन

trust.page.seqseqgenesis = { $tok } { $seq } · genesis

trust.page.seqseqpreviousversion = { $tok } { $seq } · पिछला { $version }

trust.page.sha256digestlengthbytes = { $length ->
    [one] { $tok } { $digest } · { $length } बाइट
   *[other] { $tok } { $digest } · { $length } बाइट
}

trust.page.signaturefailstoverify = हस्ताक्षर सत्यापित नहीं होता

trust.page.signatureverifies = हस्ताक्षर सत्यापित होता है

trust.page.signedledgerentry = हस्ताक्षरित लेजर प्रविष्टि

trust.page.signedpointer = हस्ताक्षरित पॉइंटर

trust.page.signedrecorddsseenvelopeinside = हस्ताक्षरित रिकॉर्ड (अंदर DSSE एनवेलप)

trust.page.signerkeyids = हस्ताक्षर करने वालों की कुंजी ID

trust.page.signingkey = हस्ताक्षर कुंजी

trust.page.signingkeyset = हस्ताक्षर कुंजियों का सेट

trust.page.signingthreshold = ज़रूरी हस्ताक्षरों की संख्या

trust.page.skiptocontent = सीधे मुख्य सामग्री पर जाएँ

trust.page.software = सॉफ़्टवेयर

trust.page.softwarepublicationregistersummary = सॉफ़्टवेयर प्रकाशन रजिस्टर का सार

trust.page.softwareregister = सॉफ़्टवेयर रजिस्टर

trust.page.softwaretrustsolstoneapp = सॉफ़्टवेयर · trust.solstone.app

trust.page.state = { $state }

trust.page.status = स्थिति

trust.page.subject = विषय

trust.page.targetpath = टार्गेट पाथ

trust.page.targetsha256 = टार्गेट का sha256

trust.page.technicalfields = तकनीकी फ़ील्ड

trust.page.thecommand = कमांड

trust.page.thederivedchainledger = शृंखला से तैयार लेजर

trust.page.thejournalsrecords = जर्नल के रिकॉर्ड

trust.page.theregisterataglance = रजिस्टर एक नज़र में

trust.page.thesoftwareregister = सॉफ़्टवेयर रजिस्टर

trust.page.thisisnotastatementaboutanyrecordtherawevi = इससे किसी रिकॉर्ड के बारे में कुछ पता नहीं चलता। मूल प्रमाण transparency.solstone.app पर हैं।

trust.page.thisportalcannotpresentcollidingrecords = यह पोर्टल एक ही रूट वाले रिकॉर्ड नहीं दिखा सकता।

trust.page.thisportalcannotpresentcollidingrecordstrusts = यह पोर्टल एक ही रूट वाले रिकॉर्ड नहीं दिखा सकता · trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = यह पोर्टल अभी रजिस्टर नहीं दिखा सकता।

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = यह रिकॉर्ड तैयार नहीं हो सका। विफल रिकॉर्ड की सामग्री से कोई फ़ील्ड नहीं दिखाया गया है।

trust.page.thresholdofkeycount = { $key_count } में से { $threshold }

trust.page.timestamprole = timestamp की भूमिका

trust.page.trustportalhome = भरोसा पोर्टल का होम पेज

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = दो रिकॉर्ड एक ही रूट पर पहुँचे: { $left } { $left_version } और { $right } { $right_version }। दोनों में से कोई नहीं दिखाया गया है।

trust.page.unavailable = उपलब्ध नहीं

trust.page.unavailablereason = उपलब्ध नहीं · { $reason }

trust.page.unavailabletrustsolstoneapp = उपलब्ध नहीं · trust.solstone.app

trust.page.v1tiptofirstv2record = v1 के आखिरी रिकॉर्ड से पहले v2 रिकॉर्ड तक

trust.page.valid = वैध

trust.page.verify = सत्यापित करें

trust.page.verifyarecordyourself = रिकॉर्ड खुद सत्यापित करें

trust.page.verifythisrecordyourself = यह रिकॉर्ड खुद सत्यापित करें

trust.page.verifytrustsolstoneapp = सत्यापित करें · trust.solstone.app

trust.page.verifywhatishereyourself = यहाँ की जानकारी खुद सत्यापित करें

trust.page.versionversion = वर्शन { $version }

trust.page.viewproduct = { $product } देखें

trust.page.wedonthaveapageatthataddress = इस पते पर हमारा कोई पेज नहीं है

trust.page.whatitmeans = इसका मतलब

trust.page.whatthisdoesnotprove = इससे क्या साबित नहीं होता

trust.page.whatthisproves = इससे क्या साबित होता है

trust.page.whycoverageisstatednotimplied = कौन-से रिकॉर्ड शामिल हैं, यह साफ़ क्यों बताया गया है

trust.page.windows = Windows

trust.picker.browser = ब्राउज़र की भाषा

trust.picker.current = भाषा: { $language }

trust.picker.label = भाषा

trust.product.recordunavailable = { $version } के रिकॉर्ड की जाँच नहीं हो सकी ({ $reason }), इसलिए इसके दावे यहाँ नहीं दिखाए गए हैं।

trust.product.summaryempty = इस रजिस्टर में { $product } के हस्ताक्षरित रिकॉर्ड नहीं हैं।

trust.product.summaryfailed = इस रजिस्टर से { $product } का कोई रिकॉर्ड तैयार नहीं हो सका।

trust.product.summaryjournalcount = { $count ->
    [one] इस रजिस्टर में solstone के जर्नल रिलीज़ का { $count } हस्ताक्षरित रिकॉर्ड है, संस्करण { $version }, प्रकाशित { $date }।
   *[other] इस रजिस्टर में solstone के जर्नल रिलीज़ के { $count } हस्ताक्षरित रिकॉर्ड हैं, सबसे हालिया संस्करण { $version }, प्रकाशित { $date }।
}

trust.product.summarynov1v2unchecked = { $product } के लिए कोई v1 रिकॉर्ड सूचीबद्ध नहीं है; v2 रजिस्टर की जाँच नहीं हो सकी।

trust.product.summarynovalidv2 = { $product } के लिए कोई v1 रिकॉर्ड सूचीबद्ध नहीं है; नीचे दी गई v2 प्रविष्टियाँ देखें।

trust.product.summarytipfailed = इस रजिस्टर से { $product } का सबसे नया रिकॉर्ड तैयार नहीं हो सका।

trust.product.summarytipinvalid = इस पेज को बनाते समय { $product } ({ $version }) का रिकॉर्ड सत्यापित नहीं हुआ। वजह के लिए नीचे सत्यापन देखें।

trust.product.summarytipunavailable = इस पेज को बनाते समय { $product } ({ $version }) के रिकॉर्ड की जाँच नहीं हो सकी। वजह के लिए नीचे सत्यापन देखें।

trust.product.summaryv1failed = इस रजिस्टर से { $product } का एक v1 रिकॉर्ड तैयार नहीं हो सका।

trust.product.versionsummaryfresh = यह { $product } { $version } का हस्ताक्षरित रिकॉर्ड है। इसे { $published_utc } को प्रकाशित किया गया। उत्पाद के ताज़ा होने का दावा करने वाला अलग से हस्ताक्षरित पॉइंटर { $valid_until } तक वैध है। इस पेज को बनाते समय रिकॉर्ड और उसके हस्ताक्षर सत्यापित हो गए थे।

trust.product.versionsummaryinvalid = इस पेज को बनाते समय { $product } { $version } की यह प्रविष्टि सत्यापित नहीं हुई। वजह के लिए नीचे सत्यापन देखें।

trust.product.versionsummaryunavailable = इस पेज को बनाते समय { $product } { $version } की इस प्रविष्टि की जाँच नहीं हो सकी। वजह के लिए नीचे सत्यापन देखें।

trust.software.journalplatforms = जर्नल का सबसे नया रिकॉर्ड { $version } है। उसमें { $platforms } के लिए फ़ाइलें दर्ज हैं।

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

trust.vocab.afiledidnotmatchitssigneddescription = एक फ़ाइल उसके हस्ताक्षरित वर्णन से मेल नहीं खाई

trust.vocab.afiledidnotparse = एक फ़ाइल पढ़ी नहीं जा सकी

trust.vocab.anolderversionwasservedthanonealreadyseen = पहले देखे गए वर्शन से पुराना वर्शन मिला

trust.vocab.asignaturedidnotcheckout = एक हस्ताक्षर की जाँच सही नहीं रही

trust.vocab.asserteduntil = दावा इस समय तक

trust.vocab.av1objectdidnotmatchthemanifest = एक v1 ऑब्जेक्ट मैनिफ़ेस्ट से मेल नहीं खाया

trust.vocab.couldnotbechecked = जाँच नहीं हो सकी

trust.vocab.didnotverify = सत्यापित नहीं हुआ

trust.vocab.evidencefreshness = प्रमाण कितना नया है

trust.vocab.expired = अवधि खत्म

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = किसी रिलीज़ की मूल प्रमाण वाली तालिका से ledger-entry.json, ledger-entry.json.minisig और /keys/ पर बताई गई पिन की गई कुंजी की फ़ाइल डाउनलोड करें। फिर चलाएँ:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = नीति में उसकी हस्ताक्षर कुंजी को असुरक्षित चिह्नित किया गया है

trust.vocab.method1av1recordwithminisign = तरीका 1: minisign से एक v1 रिकॉर्ड

trust.vocab.method2thev2registerwithverifyv2 = तरीका 2: verify-v2 से v2 रजिस्टर

trust.vocab.method3onev2recordwithverifyrelease = तरीका 3: verify-release से एक v2 रिकॉर्ड

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = अभी कोई रिकॉर्ड नहीं

trust.vocab.notattempted = कोशिश नहीं हुई

trust.vocab.nottimebound = समय की सीमा नहीं

trust.vocab.oneofitssignedvaliditywindowshadpassed = उसकी एक हस्ताक्षरित वैधता अवधि बीत चुकी थी

trust.vocab.partoftheregistercouldnotbefetchedorchecked = रजिस्टर का एक हिस्सा लाया या जाँचा नहीं जा सका

trust.vocab.paused = रुका है

trust.vocab.publication = प्रकाशन

trust.vocab.rebuild = फिर से बनाएँ

trust.vocab.register = ▤ रजिस्टर

trust.vocab.releasetimeline = रिलीज़ का क्रम

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = /keys/ पर लिंक की गई मूल रूट फ़ाइल को tuf-root.json नाम से सहेजें। हर बाइट जस का तस रखें। यही कॉपी आपका पिन है। इस्तेमाल से पहले इसे गवाह लॉग से मिलाएँ। अपनी कॉपी के signed.version वाली sha256 पंक्ति खोजें और उसका डाइजेस्ट अपनी कॉपी के बाइट के sha256 से मिलाएँ। कॉपी में root भूमिका के लिए दी कुंजी ID का मिलान उसके ठीक ऊपर की सबसे नज़दीकी कुंजी ID पंक्ति से करें। फिर पक्का करें कि उससे ऊँचे वर्शन की कोई पंक्ति नहीं है। लॉग हर पुराने वर्शन की पंक्ति रखता है, जबकि पिन में सिर्फ़ एक वर्शन है। फिर चलाएँ:

trust.vocab.signaturedidnotverify = हस्ताक्षर सत्यापित नहीं हुआ

trust.vocab.signed = ✓ हस्ताक्षरित

trust.vocab.signingkeys = हस्ताक्षर करने की कुंजियाँ

trust.vocab.solpbcsays = ◆ sol pbc का कहना है

trust.vocab.solstoneforlinux = Linux के लिए solstone

trust.vocab.solstoneformacos = macOS के लिए solstone

trust.vocab.solstonefortmux = tmux के लिए solstone

trust.vocab.solstoneforwindows = Windows के लिए solstone

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = जाँच करने वाले टूल की अपनी सहेजी स्थिति वापस पढ़ी नहीं जा सकी

trust.vocab.thecheckreportedreason = जाँच ने "{ $reason }" बताया

trust.vocab.thejournal = जर्नल

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = रिकॉर्ड में वह नाम नहीं है जिसके तहत उसे प्रकाशित किया गया

trust.vocab.therootsrolesetupdidnotcheckout = रूट में भूमिकाओं की व्यवस्था जाँच में सही नहीं निकली

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = इस रिकॉर्ड के लिए हस्ताक्षर कुंजी अधिकृत नहीं थी

trust.vocab.thev1signingkey = v1 हस्ताक्षर कुंजी

trust.vocab.thev2signingroot = v2 हस्ताक्षर रूट

trust.vocab.thewitnessloglinesforthisroot = इस रूट के लिए गवाह लॉग की पंक्तियाँ

trust.vocab.thisisthesignedrecordofproductversionpublish1 = यह { $product } { $version } का हस्ताक्षरित रिकॉर्ड है। इसे { $published_utc } को प्रकाशित किया गया। यह v1 शृंखला की आखिरी प्रविष्टि नहीं है, इसलिए इसकी अपनी कोई ताज़गी अवधि नहीं है। वह अवधि सिर्फ़ शृंखला की आखिरी प्रविष्टि की है। इसका हस्ताक्षर ठीक उसी रूप में है जिस रूप में प्रकाशित हुआ था और आज भी सत्यापित किया जा सकता है।

trust.vocab.thisisthesignedrecordofproductversionpublish2 = यह { $product } { $version } का हस्ताक्षरित रिकॉर्ड है। इसे { $published_utc } को प्रकाशित किया गया। इस तरह की पुरानी प्रविष्टियों की अपनी ताज़गी अवधि तय नहीं होती। सिर्फ़ शृंखला की मौजूदा आखिरी प्रविष्टि के ताज़ा होने का दावा अलग से हस्ताक्षरित है। इस प्रविष्टि का अपना हस्ताक्षर जस का तस है और आज भी स्वतंत्र रूप से सत्यापित किया जा सकता है।

trust.vocab.thisisthesignedrecordofproductversionpublish3 = यह { $product } { $version } का हस्ताक्षरित रिकॉर्ड है। इसे { $published_utc } को प्रकाशित किया गया। यह शृंखला की मौजूदा आखिरी प्रविष्टि है, लेकिन इसके ताज़ा होने का दावा करने वाला अलग से हस्ताक्षरित पॉइंटर जाँचा नहीं जा सका ({ $reason })। यह इस जाँच के बारे में है। इस प्रविष्टि का अपना हस्ताक्षर जस का तस है और आज भी स्वतंत्र रूप से सत्यापित किया जा सकता है।

trust.vocab.thispageshowsonefactratherthanfourseparatea = यह पेज चार अलग पहलुओं की जगह एक बात दिखाता है: कोई रिकॉर्ड नहीं है, इसलिए ताज़गी की कोई अवधि नहीं है, सत्यापित करने को कुछ नहीं है और दोबारा बनाने को कुछ नहीं है।

trust.vocab.thisportalisforallofsolstonenotonlythejour = यह पोर्टल पूरे solstone के लिए है, जिसमें जर्नल भी शामिल है। sol pbc जैसे-जैसे उत्पादों के रिलीज़ रिकॉर्ड प्रकाशित करता है, वे उत्पाद यहाँ जुड़ते हैं। किसी सूचीबद्ध उत्पाद का रिकॉर्ड न हो तो यहाँ यह बताया जाता है।

trust.vocab.v1record = v1 रिकॉर्ड

trust.vocab.v1releasetimelineclosedchain = v1 रिलीज़ का क्रम (बंद शृंखला)

trust.vocab.v2record = v2 रिकॉर्ड

trust.vocab.v2registernotchecked = v2 रजिस्टर की जाँच नहीं हुई

trust.vocab.v2releaserecords = v2 रिलीज़ रिकॉर्ड

trust.vocab.verification = सत्यापन

trust.vocab.verifier = ⟳ सत्यापन टूल

trust.vocab.whattherecordsaysitproves = रिकॉर्ड के मुताबिक उससे क्या साबित होता है

trust.vocab.whatthev1recordsdonotprove = v1 रिकॉर्ड से क्या साबित नहीं होता

trust.vocab.whatthev1recordsprove = v1 रिकॉर्ड से क्या साबित होता है

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = उसी पिन की गई tuf-root.json के साथ रिकॉर्ड का उत्पाद ID और वर्शन ठीक उसी तरह दें जैसे उसके पाथ software/PRODUCT/VERSION में हैं। दिखने वाला नाम न दें। फिर चलाएँ:

trust.diag.pointerdoesnotmatchtipdetail = the pointer does not name this release: { $detail }

trust.whitepapers.title = श्वेतपत्र · trust.solstone.app

trust.whitepapers.heading = श्वेतपत्र

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.lead = जब सेवा बदलती है, तो हम इस श्वेतपत्र को अपडेट करते हैं। पुराने वर्शन यहाँ वैसे ही रहते हैं जैसे हमने उन्हें प्रकाशित किया था, ताकि आप वह वर्शन अब भी पढ़ सकें जिसका हवाला किसी दूसरे दस्तावेज़ में दिया गया हो। हर पुराना वर्शन अपनी तारीख की सेवा के बारे में बताता है, और उसमें लिखी कुछ बातें अब सही नहीं हैं।

trust.whitepapers.readcurrent = मौजूदा वर्शन पढ़ें (वर्शन { $version }, PDF)

trust.whitepapers.columnversion = वर्शन

trust.whitepapers.columndescribes = किस तारीख की सेवा का विवरण

trust.whitepapers.columnpublished = प्रकाशित

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.currentversion = { $version } (मौजूदा)

trust.whitepapers.footnote = वर्शन { $version } पहला सार्वजनिक वर्शन है। किसी कॉपी की जाँच करने के लिए, उसके SHA-256 की तुलना यहाँ दिए गए SHA-256 से करें।

trust.whitepapers.homelink = इस श्वेतपत्र के सभी सार्वजनिक वर्शन
