trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = dinyatakan berlaku hingga { $when }

trust.axis.detail = detail

trust.axis.freshuntilwhen = terkini hingga { $when }

trust.axis.howthiswaschecked = cara pemeriksaan ini dilakukan

trust.axis.item = item

trust.axis.key = kunci

trust.axis.notesha256digestbyteslength = { $length ->
    *[other] { $note } { $tok } { $digest } { $length } byte
}

trust.axis.raw = mentah

trust.axis.signed = ditandatangani

trust.axis.signedwhen = ditandatangani { $when }

trust.axis.stamp = kedaluwarsa { $when }

trust.axis.verified = terverifikasi

trust.axis.verifiedwhen = diverifikasi { $when }

trust.chrome.backto = kembali ke { $product }

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = manifes yang mengikat catatan rilis v1 ke root v2 tidak lolos verifikasi saat halaman ini dibuat ({ $reason }); pemeriksaan ini berhenti di sana, dan ini bukan penilaian atas catatan v1 mana pun; pemeriksaan masing-masing catatan ada di halamannya.

trust.copy.arecordofproductversionwasexpectedbasisandi = catatan untuk { $product } { $version } diharapkan ada ({ $basis }) tetapi tidak ada di register ini. itu adalah kekosongan di register, bukan bukti tentang rilis tersebut.

trust.copy.asignedvaliditywindowonthisregisterhadpassed = masa berlaku yang ditandatangani pada register ini sudah lewat per { $date }; catatan belum diperiksa ulang setelah tanggal tersebut. itu menyangkut usia pernyataan sol pbc, bukan tanda tangan catatan mana pun.

trust.copy.eachproductbelowshowswhetherithasasignedrec = setiap produk di bawah ini menunjukkan apakah produk tersebut memiliki catatan yang ditandatangani di register ini, v1 atau v2, dan setiap catatan mencantumkan file persis yang dicakupnya. aplikasi yang dikirim melalui toko aplikasi (iOS, Android) tidak memiliki URL artefak sol pbc dan tidak memiliki catatan di sini; itu adalah fakta tentang cara build tersebut dikirimkan, bukan pernyataan tentang build itu sendiri. produk yang tidak tercantum, atau versi tanpa catatan, bukan bukti bahwa tidak ada yang dirilis. itu berarti register ini tidak memiliki catatan untuknya.

trust.copy.everyrecordonthissiteissignedandyoucanchec = setiap catatan di situs ini ditandatangani, dan Anda dapat memeriksa sendiri tanda tangan itu menggunakan kunci publik yang kami terbitkan di sampingnya. tanda tangan yang valid memberi tahu Anda bahwa catatan tersebut tidak diubah sejak kami menandatanganinya; itu tidak memberi tahu Anda apa pun tentang apakah perangkat lunak itu sendiri aman atau berfungsi seperti yang dijelaskan.

trust.copy.newestrecordedreleaseversionsigneddate = rilis tercatat terbaru { $version } (ditandatangani { $date })

trust.copy.nonepublishedyet = belum ada yang diterbitkan

trust.copy.publicationtothisregisterispausedrightnowby = publikasi ke register ini sedang dijeda saat ini, berdasarkan keputusan yang disengaja, bukan karena insiden atau gangguan. sol pbc menahan catatan baru yang ditandatangani hingga kami meluncurkan satu rilis terkoordinasi di setiap platform solstone, dan kami akan mengevaluasi ulang publikasi pada saat itu. setiap catatan yang sudah diterbitkan di sini tetap terbit, tidak berubah, dan dapat diverifikasi persis seperti adanya.

trust.copy.publishingrecords = menerbitkan catatan

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc telah membuat root penandatanganan v2 dan mengikat catatan rilis v1 ke dalamnya. belum ada catatan rilis yang diterbitkan di bawahnya. setiap catatan v1 tetap terbit, tidak berubah, dan dapat diverifikasi persis seperti adanya, dengan kunci v1.

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc telah membuat root penandatanganan v2 dan mengikat catatan rilis v1 untuk { $products } ke dalamnya; sisa catatan rilis v1 belum diikat. belum ada catatan rilis yang diterbitkan di bawahnya. setiap catatan v1 tetap terbit, tidak berubah, dan dapat diverifikasi persis seperti adanya, dengan kunci v1.

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc telah membuat root penandatanganan v2. setiap catatan v1 tetap terbit, tidak berubah, dan dapat diverifikasi persis seperti adanya, dengan kunci v1.

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc telah membuat root penandatanganan v2. belum ada catatan rilis yang diterbitkan di bawahnya. setiap catatan v1 tetap terbit, tidak berubah, dan dapat diverifikasi persis seperti adanya, dengan kunci v1.

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc telah menerbitkan catatan yang ditandatangani untuk sebagian perangkat lunaknya, belum tentu semuanya.

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc menerbitkan catatan rilis di bawah root penandatanganan v2. yang pertama adalah { $product } { $version }. halaman perangkat lunak mencantumkan produk mana saja yang memiliki catatan di sini.

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = solstone untuk Linux dan solstone untuk Windows terpisah dari jurnal; apa yang ditampilkan register ini untuk keduanya hanya tentang aplikasi tersebut.

trust.copy.solstoneisatrademarkofsolpbc = solstone adalah merek dagang sol pbc.

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = bahwa register kami saat ini tidak memiliki catatan yang ditandatangani untuk rilis Windows.

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = bahwa sol pbc menandatangani catatan yang mencantumkan artefak persis ini, hash-nya, dan tanggal rilisnya, serta bahwa setiap entri terhubung dengan benar ke entri sebelumnya dalam rantai.

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = bahwa sol pbc menandatangani catatan yang mencantumkan artefak persis untuk rilis ini, beserta hash dan tanggal rilisnya.

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = bahwa kunci penandatanganan sol pbc mengatestasi artefak persis ini, yang nama, ukuran, dan hash-nya tercantum dalam catatan, pada waktu yang dinyatakan, serta bahwa entri ini terhubung dengan benar ke entri sebelumnya dalam rantai.

trust.copy.thatsolstonehasneverbeenreleasedforwindows = bahwa solstone belum pernah dirilis untuk Windows.

trust.copy.thattheseareallthejournalversionsweverelease = bahwa ini adalah seluruh versi jurnal yang telah kami rilis, atau bahwa versi yang tercatat adalah versi yang sedang Anda jalankan.

trust.copy.thatthesourcecodewepointtoproducedtheseexac = bahwa kode sumber yang kami tunjuk menghasilkan byte persis ini (itu adalah klaim bahwa build dapat direproduksi, dan kami tidak membuat klaim itu), atau bahwa ini adalah versi yang saat ini terinstal atau tersedia untuk diunduh.

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = bahwa ini adalah satu-satunya rilis Linux yang kami buat, atau bahwa ini adalah versi yang Anda jalankan sekarang.

trust.copy.thecommandexited2becauseitcouldntreaditsinp = perintah keluar dengan kode 2 karena tidak dapat membaca inputnya, paling sering file root yang disematkan; pemeriksaan tidak terjadi, yang berbeda dari pemeriksaan gagal dan bukan bukti tentang catatan tersebut.

trust.copy.thecommandexited2becausethepinnedrootcouldnt = perintah keluar dengan kode 2 karena root yang disematkan tidak dapat dibaca; pemeriksaan tidak terjadi, yang berbeda dari pemeriksaan gagal dan bukan bukti tentang register tersebut.

trust.copy.thecommandprintedacceptedandexited0theregist = perintah mencetak { $tok } dan keluar dengan kode 0: register yang Anda ambil cocok dengan apa yang ditandatangani oleh kunci yang diotorisasi oleh root yang Anda sematkan, byte setiap catatan cocok dengan deskripsi yang ditandatangani, dan tidak ada masa berlaku yang ditandatangani yang telah lewat saat Anda menjalankannya.

trust.copy.thecommandprintedacceptedreleaserecordandexit = perintah mencetak { $tok } dan keluar dengan kode 0: catatan lolos verifikasi melalui root yang Anda sematkan, tanda tangannya cocok dengan kunci yang diotorisasi, dan setiap file yang disebutkannya diambil serta cocok dengan panjang dan { $tok2 } yang tercatat.

trust.copy.thecommandprintedrejectedwithareasonandexite1 = perintah mencetak { $tok } beserta alasannya dan keluar dengan kode 1; baca alasannya. "{ $tok2 }" berarti salah satu masa berlaku sol pbc yang ditandatangani sudah lewat (fakta tentang pernyataan sol pbc, bukan tentang tanda tangan catatan mana pun). "{ $tok3 }" atau "{ $tok4 }" berarti sebuah objek tidak dapat diambil dan pemeriksaan tidak selesai. "{ $tok5 }" menunjuk ke file di komputer Anda, bukan ke register; "{ $tok6 }" berarti sebuah file tidak dapat dibaca atau tidak dapat diurai; baris detail menyebut nama kolomnya, tidak selalu nama filenya, jadi pada percobaan pertama periksa terlebih dahulu file root yang Anda simpan. alasan lain berarti apa yang disajikan oleh { $tok7 } tidak lolos pemeriksaan.

trust.copy.thecommandprintedrejectedwithareasonandexite2 = perintah mencetak { $tok } beserta alasannya dan keluar dengan kode 1; baca alasannya. { $tok2 } berarti ID produk atau versi yang Anda ketik bukan nama yang valid; { $tok3 } berarti tidak ada catatan di bawah ID produk dan versi tersebut, yang merupakan kekosongan di register, bukan bukti tentang suatu rilis. alasan trust-store menunjuk ke file di komputer Anda. alasan tentang pengambilan berarti sebuah file tidak dapat diambil dan pemeriksaan tidak selesai. { $tok4 } memiliki arti yang sama seperti pada metode 2. alasan lain, dengan perintah seperti yang tertulis di sini, berarti register, catatan, atau file yang disebutkannya tidak lolos pemeriksaan sebagaimana disajikan kepada Anda.

trust.copy.thedistributedfilesthemselvesarenthostedonthi = file yang didistribusikan itu sendiri tidak di-host di situs bukti ini. nama dan hash-nya dinyatakan dalam catatan yang ditandatangani di atas. verifikasi file tersebut dengan menghitung hash file yang Anda miliki dan membandingkannya dengan hash di sini, bukan dengan mengikuti tautan.

trust.copy.theproductsbelowaretheoneswevepublishedatle = produk di bawah ini adalah produk yang setidaknya sudah kami terbitkan satu catatan bertanda tangan untuknya. produk yang tidak tercantum, atau kekosongan di antara dua versi tercatat dari produk yang tercantum, bukan bukti bahwa tidak ada yang dirilis. itu berarti register kami tidak memiliki catatan untuknya, yang merupakan fakta tentang register kami, bukan tentang apa yang kami rilis.

trust.copy.therearethreewaystocheckwhatisherev1record = ada tiga cara untuk memeriksa apa yang ada di sini. catatan v1 diperiksa dengan minisign dan kunci v1; register v2 diperiksa seluruhnya dengan verify-v2 terhadap root v2 yang disematkan; satu catatan v2 diperiksa dengan verify-release, yang juga membuka tanda tangan catatan itu sendiri dan mengambil file yang disebutkannya. halaman setiap catatan menyatakan rantai mana yang menjadi asalnya.

trust.copy.therecordforversiondidnotverifyreasonsonoth = catatan untuk { $version } tidak lolos verifikasi ({ $reason }), sehingga tidak ada klaim darinya yang ditampilkan di sini.

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = catatan ini menyatakan apa yang dibuktikan dan tidak dibuktikannya; kedua daftar di bawah ini ditampilkan dari catatan yang ditandatangani, kata demi kata.

trust.copy.theregistermovesfromthev1tipprevtothefirst = register berpindah dari ujung rantai v1, { $prev }, ke catatan v2 pertama, { $next }. versi di antara keduanya tidak memiliki catatan di sini; itu adalah fakta tentang register ini, bukan tentang apa yang dirilis.

trust.copy.theresnorecordhereforthatversionthatisntevi = tidak ada catatan di sini untuk versi tersebut. itu bukan bukti bahwa versi tersebut tidak dirilis, melainkan bahwa register kami tidak memiliki entri yang ditandatangani untuknya.

trust.copy.theresnorecordhereforversionthechainrunsfro = tidak ada catatan di sini untuk { $version }; rantai berjalan dari { $prev } ke { $next } tanpa versi tersebut, dan kekosongan dalam register ini bukan bukti bahwa { $version } tidak pernah dirilis.

trust.copy.theresnothingatthisaddressheadbacktothetrus = tidak ada apa pun di alamat ini. kembali ke beranda portal kepercayaan, atau periksa register perangkat lunak untuk produk tertentu.

trust.copy.theselinesarepublishedatmorethanonelocation = baris-baris ini diterbitkan di lebih dari satu lokasi yang dikontrol sol pbc, yang tercantum di bawah ini; baris tersebut adalah pemeriksaan silang untuk root yang sudah Anda sematkan, bukan root kepercayaan itu sendiri. dalam log saksi, setiap versi root menambahkan satu baris sha256, dan baris ID kunci mencakup setiap baris sha256 di bawahnya, muncul lagi hanya saat himpunan kunci berubah.

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = tanda tangan cocok. catatan persis ini sesuai dengan apa yang kami tandatangani dan tidak diubah.

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = tanda tangan tidak cocok. jangan percayai salinan ini, dan beri tahu kami bagaimana Anda mendapatkannya.

trust.copy.thev1chainofproductclosedatversionitishist = rantai v1 untuk { $product } ditutup pada { $version }. rantai ini merupakan riwayat, tetap ditandatangani dan tetap dapat diverifikasi dengan kunci v1; tidak ada isinya yang ditandatangani ulang atau dipindahkan.

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = rantai v1 tidak mencatat rilis solstone untuk Windows dan sudah ditutup, sehingga tidak akan pernah mencatatnya. setiap catatan solstone untuk Windows akan muncul di bawah root v2 dan halaman ini akan menampilkannya.

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    *[other] catatan rilis v1 ({ $count } objek) diikat ke dalam root v2 melalui manifes yang ditandatangani, dan semuanya lolos pemeriksaan saat halaman ini dibuat.
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    *[other] catatan rilis v1 untuk { $products } ({ $count } objek) diikat ke dalam root v2 melalui manifes bertanda tangan yang lolos pemeriksaan saat halaman ini dibuat; sisa catatan rilis v1 belum diikat.
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = register v2 tidak lolos verifikasi saat halaman ini dibuat ({ $reason }), sehingga tidak ada isinya yang ditampilkan di sini. itu adalah pernyataan tentang pemeriksaan ini, bukan tentang catatan mana pun.

trust.copy.thisfiledescribesthev1chaininthev1chainsow = file ini menjelaskan rantai v1, dengan kata-kata rantai v1 sendiri, dan ditampilkan persis seperti saat diterbitkan.

trust.copy.thisisthesignedrecordofproductversionpublish1 = ini adalah catatan yang ditandatangani untuk { $product } { $version }, diterbitkan { $published_utc }. penunjuk keterkinian produk yang ditandatangani terpisah berlaku hingga { $valid_until }; masa tersebut sudah lewat, dan rantai v1 tempat catatan ini berada sudah ditutup, sehingga tidak ada penunjuk v1 baru yang memperpanjangnya. catatan beserta tanda tangannya tetap persis seperti saat diterbitkan dan tetap dapat diverifikasi saat ini.

trust.copy.thisisthesignedrecordofproductversionpublish2 = ini adalah catatan yang ditandatangani untuk { $product } { $version }, diterbitkan { $published_utc }. penunjuk keterkinian produk yang ditandatangani terpisah berlaku hingga { $valid_until }; masa tersebut sudah lewat, yang mencerminkan jeda publikasi kami, bukan masalah pada catatan itu sendiri. catatan beserta tanda tangannya tetap persis seperti saat diterbitkan dan tetap dapat diverifikasi saat ini.

trust.copy.thisisthev2releaserecordofproductversionsig = ini adalah catatan rilis v2 untuk { $product } { $version }, ditandatangani { $issued_at }. catatan ini mencantumkan byte akhir persis yang dicatat sol pbc sebagai rilis ini: URL, panjang, dan { $tok } setiap file. keterkinian register dinyatakan berlaku hingga { $asserted_until }.

trust.copy.thiskeyverifieseverysignedrecordpublishedint = kunci ini memverifikasi setiap catatan bertanda tangan yang diterbitkan di register ini.

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = kunci ini hanya memverifikasi rantai v1; kunci ini tidak menandatangani apa pun yang baru.

trust.copy.thispageisaboutproductthesolstoneappthejour = halaman ini tentang { $product }, aplikasi solstone. jurnal adalah produk terpisah dengan catatannya sendiri.

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = register ini juga menyimpan catatan untuk { $products }; portal ini belum memiliki halaman untuknya, jadi sebagai gantinya portal ini menautkan catatan mentahnya.

trust.copy.thisregisterhasnosignedrecordsforawindowsre = register ini tidak memiliki catatan yang ditandatangani untuk rilis Windows. itu adalah fakta tentang apa yang kami terbitkan ke register ini, bukan klaim tentang apakah solstone berjalan di Windows. nol catatan di sini berarti kami belum mencatatnya, bukan berarti tidak ada yang dapat dicatat.

trust.copy.thisregisterholdsav2releaserecordofproductv1 = register ini menyimpan catatan rilis v2 untuk { $product } { $version }, ditandatangani { $issued_at }.

trust.copy.thisregisterholdsav2releaserecordofproductv2 = register ini menyimpan catatan rilis v2 untuk { $product } { $version }, ditandatangani { $issued_at }. riwayat v1 untuk { $product } tetap ada di bawah ini, tidak berubah dan tetap dapat diverifikasi dengan kunci v1.

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    *[other] register ini menyimpan { $count } catatan bertanda tangan untuk rilis Linux solstone, yang terbaru versi { $version }, diterbitkan { $date }.
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = register ini tidak menyimpan catatan yang ditandatangani untuk rilis Windows solstone.

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app adalah tempat sol pbc menjelaskan, dengan bahasa yang sederhana, apa yang kami terbitkan tentang perangkat lunak kami sendiri. catatan bertanda tangan yang sebenarnya ada di transparency.solstone.app; situs ini membahasnya dan menautkan langsung kembali ke file aslinya. jika ada hal di sini yang berbeda dengan catatan di transparency.solstone.app, catatan tersebutlah yang harus dipercaya.

trust.copy.v1chainclosedatversionnov2recordinthisregi = rantai v1 ditutup pada { $version } · tidak ada catatan v2 di register ini

trust.copy.v1chainclosedatversionv2registernotchecked = rantai v1 ditutup pada { $version } · register v2 tidak diperiksa

trust.copy.v1onlynonewsignatures = hanya v1, tidak ada tanda tangan baru

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = catatan v2 dicakup oleh verify-v2, yang memeriksa seluruh register terhadap salinan root penandatanganan v2 sol pbc yang disematkan. pemeriksaan yang lolos memberi tahu Anda bahwa register yang Anda ambil cocok dengan apa yang ditandatangani oleh kunci yang diotorisasi oleh root yang Anda sematkan, bahwa byte setiap catatan cocok dengan deskripsi yang ditandatangani, dan bahwa tidak ada masa berlaku sol pbc yang ditandatangani yang telah lewat saat Anda menjalankannya. pemeriksaan ini tidak membuka tanda tangan catatan itu sendiri; itu adalah metode 3 di bawah. pemeriksaan ini tidak memberi tahu Anda bahwa root yang Anda sematkan adalah root yang benar; Anda membandingkannya sendiri dengan baris log saksi yang tercantum di halaman kunci. dan pemeriksaan ini hanya berlaku untuk register, bukan untuk perangkat lunak yang disebutkan dalam catatan.

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release memeriksa satu catatan v2. perintah ini menelusuri dari root yang Anda sematkan ke catatan melalui register, memeriksa tanda tangan catatan itu sendiri terhadap kunci penandatanganan yang diotorisasi oleh register, lalu mengambil setiap file yang disebutkan catatan dari URL yang tercatat dan membandingkan byte yang diterima dengan panjang serta sha256 yang tercatat. pemeriksaan yang lolos memberi tahu Anda bahwa file-file tersebut, sebagaimana disajikan kepada Anda saat itu, adalah byte yang dicatat sol pbc sebagai rilis tersebut. pemeriksaan ini tidak memberi tahu Anda bahwa perangkat lunak itu aman, atau bahwa build yang sudah Anda miliki adalah byte ini; bandingkan sendiri sha256 salinan Anda dengan yang tercantum di catatan.

trust.copy.wecouldntcompletethecheckusuallyanetworkora = kami tidak dapat menyelesaikan pemeriksaan, biasanya karena masalah jaringan atau ketersediaan di sisi kami; itu berbeda dari pemeriksaan gagal dan bukan bukti bahwa catatan tersebut salah.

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

trust.diag.operatordecision2026081218 = keputusan operator, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = keputusan operator, 2026-08-12/18: publikasi sengaja dijeda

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
    *[other] { $count } tautan persis di bawah
}

trust.home.registerrow = { $state ->
   *[empty] publikasi dijeda · tidak ada catatan di register ini
    [hasrecord] publikasi dijeda · rilis tercatat terbaru { $version } (diterbitkan { $date })
}

trust.home.verifylead = { $lead ->
   *[v1] cara memverifikasi catatan secara mandiri
    [v2] cara memverifikasi sendiri apa yang ada di sini
}

trust.keys.linklabel = { $label ->
   *[v1] kunci publik
    [v2] kunci penandatanganan
}

trust.keys.namedasexpectedatbuildtime = disebut sebagai rilis yang diharapkan saat build

trust.keys.rootintro = { $key_count ->
    *[other] ini adalah root penandatanganan v2 sol pbc, versi { $root_version }: { $key_count } ID kunci, dan { $threshold } di antaranya harus menandatangani. root ini diperpanjang setiap tahun, dan setiap baris log saksi sebelumnya tetap terbit saat diperpanjang.
}

trust.keys.thepinnedrootinthepublicverifierrepository = root yang disematkan di repositori verifikator publik

trust.keys.thewitnesslogonsolpbcorg = log saksi di solpbc.org

trust.page.aboutthisregister = tentang register ini

trust.page.aboutthisregistertrustsolstoneapp = tentang register ini — trust.solstone.app

trust.page.acceptedexit0 = { $tok }, kode keluar 0

trust.page.acceptedreleaserecordexit0 = { $tok }, kode keluar 0

trust.page.active = aktif

trust.page.algorithm = algoritma

trust.page.authorizationpolicy = kebijakan otorisasi

trust.page.backtothesoftwareregister = kembali ke register perangkat lunak

trust.page.breadcrumb = breadcrumb

trust.page.buildandverificationreportid = laporan build dan verifikasi, { $id }

trust.page.chainledgerderived = buku besar rantai (turunan)

trust.page.chainposition = posisi rantai

trust.page.confidentialprocessingappliance = perangkat pemrosesan rahasia

trust.page.confidentialprocessingappliancerecord1630bf4pub = catatan perangkat pemrosesan rahasia, 1630bf4: diterbitkan

trust.page.confidentialprocessingappliancerecord8bd8173pub = catatan perangkat pemrosesan rahasia, 8bd8173: diterbitkan

trust.page.confidentialprocessingappliancerecord8e4291dpub = catatan perangkat pemrosesan rahasia, 8e4291d: diterbitkan

trust.page.confidentialprocessingappliancerecord9968c21pub = catatan perangkat pemrosesan rahasia, 9968c21: diterbitkan

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (whitepaper keamanan, PDF)

trust.page.couldnotrunexit2 = tidak dapat dijalankan, kode keluar 2

trust.page.curlorfetchfails = curl atau fetch gagal

trust.page.degraded = kinerja menurun

trust.page.ed25519 = ed25519

trust.page.entrysha256 = sha256 entri

trust.page.entrysignature = tanda tangan entri

trust.page.expectedrecordmissing = catatan yang diharapkan tidak ada

trust.page.fingerprint = sidik jari

trust.page.footer = bagian bawah

trust.page.freshnessassertion = pernyataan keterkinian

trust.page.fullpublickeytext = teks lengkap kunci publik

trust.page.godeeper = pelajari lebih dalam

trust.page.home = beranda

trust.page.immutableentry = entri tidak dapat diubah

trust.page.issuedat = diterbitkan pada

trust.page.issuetime = waktu penerbitan

trust.page.keys = kunci

trust.page.keystrustsolstoneapp = kunci — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = terbaru yang tercatat

trust.page.latestrecordedrelease = rilis terbaru yang tercatat

trust.page.linux = Linux

trust.page.mac = Mac

trust.page.mainnavigation = navigasi utama

trust.page.minisignsignatureovertheentry = tanda tangan minisign atas entri

trust.page.minisignsignatureoverthepointer = tanda tangan minisign atas penunjuk

trust.page.missingsubject = subjek tidak ada

trust.page.mutablelatestpointer = penunjuk terbaru yang dapat berubah

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } dan { $last }

trust.page.nativeproofreceipts = bukti pengujian native

trust.page.noevidenceobjectatname = tidak ada objek bukti di { $name }

trust.page.nopublishdate = tidak ada tanggal penerbitan

trust.page.norecord = tidak ada catatan

trust.page.norecordatthisversion = tidak ada catatan pada versi ini

trust.page.norecordatthisversiontrustsolstoneapp = tidak ada catatan pada versi ini — trust.solstone.app

trust.page.norecordsinthisregister = tidak ada catatan di register ini

trust.page.norecordwasconstructedforthisproduct = tidak ada catatan yang berhasil disusun untuk produk ini

trust.page.notarawlink = bukan tautan mentah

trust.page.notcheckedbecausethetipentryitselfcouldnotb = tidak diperiksa karena entri ujung rantai itu sendiri tidak dapat disusun

trust.page.notfoundtrustsolstoneapp = tidak ditemukan — trust.solstone.app

trust.page.outcome = hasil

trust.page.pinnedroot = root yang disematkan

trust.page.pointersignature = tanda tangan penunjuk

trust.page.policysha256 = sha256 kebijakan

trust.page.product = produk

trust.page.products = produk

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = bukti mentah

trust.page.rawkeyfile = file kunci mentah

trust.page.rawrootfile = file root mentah

trust.page.readingtheresult = membaca hasil

trust.page.record = catatan

trust.page.recordedbytes = byte yang tercatat

trust.page.recordproduct = produk catatan

trust.page.rejectedexit11 = { $tok }, kode keluar 1

trust.page.rejectedexit12 = { $tok }, kode keluar 1

trust.page.releasemanifests = manifes rilis

trust.page.releaserecord = catatan rilis

trust.page.retired = sudah dihentikan

trust.page.rootfilesha256 = sha256 file root

trust.page.rootkeyids = ID kunci root

trust.page.rootversion = versi root

trust.page.seqseqgenesis = { $tok } { $seq } genesis

trust.page.seqseqpreviousversion = { $tok } { $seq } sebelumnya { $version }

trust.page.sha256digestlengthbytes = { $length ->
    *[other] { $tok } { $digest } · { $length } byte
}

trust.page.signaturefailstoverify = tanda tangan tidak lolos verifikasi

trust.page.signatureverifies = tanda tangan terverifikasi

trust.page.signedledgerentry = entri buku besar bertanda tangan

trust.page.signedpointer = penunjuk bertanda tangan

trust.page.signedrecorddsseenvelopeinside = catatan bertanda tangan (berisi amplop DSSE)

trust.page.signerkeyids = ID kunci penandatangan

trust.page.signingkey = kunci penandatanganan

trust.page.signingkeyset = himpunan kunci penandatanganan

trust.page.signingthreshold = ambang batas penandatanganan

trust.page.skiptocontent = lewati ke konten

trust.page.software = perangkat lunak

trust.page.softwarepublicationregistersummary = ringkasan register publikasi perangkat lunak

trust.page.softwareregister = register perangkat lunak

trust.page.softwaretrustsolstoneapp = perangkat lunak — trust.solstone.app

trust.page.state = { $state }

trust.page.status = status

trust.page.subject = subjek

trust.page.targetpath = jalur target

trust.page.targetsha256 = sha256 target

trust.page.technicalfields = kolom teknis

trust.page.thecommand = perintah

trust.page.thederivedchainledger = buku besar rantai turunan

trust.page.thejournalsrecords = catatan rilis jurnal

trust.page.theregisterataglance = sekilas tentang register

trust.page.thesoftwareregister = register perangkat lunak

trust.page.thisisnotastatementaboutanyrecordtherawevi = ini bukan pernyataan tentang catatan mana pun. bukti mentah tetap ada di transparency.solstone.app.

trust.page.thisportalcannotpresentcollidingrecords = portal ini tidak dapat menampilkan catatan yang bentrok

trust.page.thisportalcannotpresentcollidingrecordstrusts = portal ini tidak dapat menampilkan catatan yang bentrok — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = portal ini tidak dapat menampilkan register saat ini

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = catatan ini tidak dapat disusun. tidak ada kolom dari isi yang gagal tersebut yang ditampilkan.

trust.page.thresholdofkeycount = { $threshold } dari { $key_count }

trust.page.timestamprole = peran stempel waktu

trust.page.trustportalhome = beranda portal kepercayaan

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = dua catatan mengarah ke rute yang sama { $left } { $left_version } dan { $right } { $right_version }. keduanya tidak ditampilkan.

trust.page.unavailable = tidak tersedia

trust.page.unavailablereason = tidak tersedia { $reason }

trust.page.unavailabletrustsolstoneapp = tidak tersedia — trust.solstone.app

trust.page.v1tiptofirstv2record = ujung rantai v1 ke catatan v2 pertama

trust.page.valid = valid

trust.page.verify = verifikasi

trust.page.verifyarecordyourself = verifikasi catatan secara mandiri

trust.page.verifythisrecordyourself = verifikasi sendiri catatan ini

trust.page.verifytrustsolstoneapp = verifikasi — trust.solstone.app

trust.page.verifywhatishereyourself = verifikasi sendiri apa yang ada di sini

trust.page.versionversion = versi { $version }

trust.page.viewproduct = lihat { $product }

trust.page.wedonthaveapageatthataddress = kami tidak memiliki halaman di alamat tersebut

trust.page.whatitmeans = artinya

trust.page.whatthisdoesnotprove = yang tidak dibuktikan

trust.page.whatthisproves = yang dibuktikan

trust.page.whycoverageisstatednotimplied = mengapa cakupan dinyatakan, bukan tersirat

trust.page.windows = Windows

trust.picker.browser = bahasa browser

trust.picker.current = bahasa: { $language }

trust.picker.label = bahasa

trust.product.recordunavailable = catatan untuk { $version } tidak dapat diperiksa ({ $reason }), sehingga tidak ada klaim darinya yang ditampilkan di sini.

trust.product.summaryempty = register ini tidak menyimpan catatan yang ditandatangani untuk { $product }.

trust.product.summaryfailed = tidak ada catatan untuk { $product } yang dapat disusun dari register ini.

trust.product.summaryjournalcount = { $count ->
    *[other] register ini menyimpan { $count } catatan bertanda tangan untuk rilis jurnal solstone, yang terbaru versi { $version }, diterbitkan { $date }.
}

trust.product.summarynov1v2unchecked = tidak ada catatan v1 yang tercantum untuk { $product }; register v2 tidak dapat diperiksa.

trust.product.summarynovalidv2 = tidak ada catatan v1 yang tercantum untuk { $product }; lihat entri v2 di bawah ini.

trust.product.summarytipfailed = catatan terbaru untuk { $product } tidak dapat disusun dari register ini.

trust.product.summarytipinvalid = catatan untuk { $product } ({ $version }) tidak lolos verifikasi saat halaman ini dibuat. lihat verifikasi di bawah ini untuk alasannya.

trust.product.summarytipunavailable = catatan untuk { $product } ({ $version }) tidak dapat diperiksa saat halaman ini dibuat. lihat verifikasi di bawah ini untuk alasannya.

trust.product.summaryv1failed = catatan v1 untuk { $product } tidak dapat disusun dari register ini.

trust.product.versionsummaryfresh = ini adalah catatan yang ditandatangani untuk { $product } { $version }, diterbitkan { $published_utc }. penunjuk keterkinian produk yang ditandatangani terpisah berlaku hingga { $valid_until }. catatan beserta tanda tangannya lolos verifikasi saat halaman ini dibuat.

trust.product.versionsummaryinvalid = entri untuk { $product } { $version } ini tidak lolos verifikasi saat halaman ini dibuat. lihat verifikasi di bawah ini untuk alasannya.

trust.product.versionsummaryunavailable = entri untuk { $product } { $version } ini tidak dapat diperiksa saat halaman ini dibuat. lihat verifikasi di bawah ini untuk alasannya.

trust.software.journalplatforms = catatan rilis terbaru jurnal, { $version }, mencantumkan file untuk { $platforms }.

trust.verify.accepted = { $tok }

trust.verify.acceptedreleaserecordproductversion = { $tok } { $product } { $version }

trust.verify.advisoriesbody = { $kind ->
     [none] { $sp2 }advisories     none
    *[list] { $sp2 }advisories     { $body }
}

trust.verify.detailline = { $sp2 }detail: { $detail }

trust.verify.evaluatedat = { $sp2 }evaluated at   { $when }

trust.verify.fetchedcountobjects = { $count ->
    *[other] { $sp2 }fetched { $count } object(s)
}

trust.verify.fetchedcountobjectsbeforerejecting = { $count ->
    *[other] { $sp2 }fetched { $count } object(s) before rejecting
}

trust.verify.fingerprintline = { $sp2 }fingerprint    { $fingerprint }

trust.verify.rejectedlinkreason = { $tok } { $link }/{ $reason }

trust.verify.rejectedreason = { $tok } { $reason }

trust.verify.rolefailedreason = { $sp4 }{ $role } failed ({ $reason })

trust.verify.rolestate = { $sp4 }{ $role } { $state }

trust.verify.rolestatevversion = { $sp4 }{ $role } { $state } (v{ $version })

trust.vocab.afiledidnotmatchitssigneddescription = file tidak cocok dengan deskripsi yang ditandatangani

trust.vocab.afiledidnotparse = file tidak dapat diurai

trust.vocab.anolderversionwasservedthanonealreadyseen = versi yang disajikan lebih lama daripada versi yang sudah pernah dilihat

trust.vocab.asignaturedidnotcheckout = tanda tangan tidak cocok

trust.vocab.asserteduntil = dinyatakan berlaku hingga

trust.vocab.av1objectdidnotmatchthemanifest = objek v1 tidak cocok dengan manifes

trust.vocab.couldnotbechecked = tidak dapat diperiksa

trust.vocab.didnotverify = tidak lolos verifikasi

trust.vocab.evidencefreshness = keterkinian bukti

trust.vocab.expired = kedaluwarsa

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = dari tabel bukti mentah rilis mana pun, unduh ledger-entry.json, ledger-entry.json.minisig, dan file kunci tersemat yang disebutkan di /keys/. lalu jalankan:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = kunci penandatanganannya ditandai terkompromi dalam kebijakan

trust.vocab.method1av1recordwithminisign = metode 1: catatan v1, dengan minisign

trust.vocab.method2thev2registerwithverifyv2 = metode 2: register v2, dengan verify-v2

trust.vocab.method3onev2recordwithverifyrelease = metode 3: satu catatan v2, dengan verify-release

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = belum ada catatan

trust.vocab.notattempted = tidak dicoba

trust.vocab.nottimebound = tidak terikat waktu

trust.vocab.oneofitssignedvaliditywindowshadpassed = salah satu masa berlaku yang ditandatangani sudah lewat

trust.vocab.partoftheregistercouldnotbefetchedorchecked = sebagian register tidak dapat diambil atau diperiksa

trust.vocab.paused = dijeda

trust.vocab.publication = publikasi

trust.vocab.rebuild = bangun ulang

trust.vocab.register = ▤ register

trust.vocab.releasetimeline = linimasa rilis

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = simpan file root mentah yang ditautkan di /keys/ sebagai tuf-root.json, byte demi byte; salinan yang disimpan itulah pin Anda. sebelum menggunakannya, periksa terhadap log saksi: temukan baris sha256 yang menyebutkan signed.version salinan Anda dan cocokkan hash-nya dengan sha256 dari byte salinan Anda; cocokkan ID kunci yang tercantum pada salinan Anda untuk peran root dengan baris ID kunci terdekat di atasnya; lalu pastikan tidak ada baris versi yang lebih tinggi yang muncul, karena log menyimpan baris setiap versi sebelumnya sementara pin hanya menyimpan satu. lalu jalankan:

trust.vocab.signaturedidnotverify = tanda tangan tidak lolos verifikasi

trust.vocab.signed = ✓ ditandatangani

trust.vocab.signingkeys = kunci penandatanganan

trust.vocab.solpbcsays = ◆ sol pbc menyatakan

trust.vocab.solstoneforlinux = solstone untuk Linux

trust.vocab.solstoneformacos = solstone untuk macOS

trust.vocab.solstonefortmux = solstone for tmux

trust.vocab.solstoneforwindows = solstone untuk Windows

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = keadaan internal yang disimpan pemeriksa sendiri tidak dapat dibaca ulang

trust.vocab.thecheckreportedreason = pemeriksaan melaporkan "{ $reason }"

trust.vocab.thejournal = jurnal

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = catatan tidak menyebutkan identitas penerbitannya

trust.vocab.therootsrolesetupdidnotcheckout = pengaturan peran root tidak cocok

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = kunci penandatanganan tidak diotorisasi untuk catatan ini

trust.vocab.thev1signingkey = kunci penandatanganan v1

trust.vocab.thev2signingroot = root penandatanganan v2

trust.vocab.thewitnessloglinesforthisroot = baris log saksi untuk root ini

trust.vocab.thisisthesignedrecordofproductversionpublish1 = ini adalah catatan yang ditandatangani untuk { $product } { $version }, diterbitkan { $published_utc }. ini bukan entri terakhir dalam rantai v1, sehingga tidak membawa masa berlaku sendiri; hanya entri terakhir rantai yang membawanya. tanda tangannya tetap persis seperti saat diterbitkan dan dapat diverifikasi saat ini.

trust.vocab.thisisthesignedrecordofproductversionpublish2 = ini adalah catatan yang ditandatangani untuk { $product } { $version }, diterbitkan { $published_utc }. entri yang sudah digantikan seperti ini tidak diberi masa berlaku sendiri; hanya ujung rantai saat ini yang membawa pernyataan keterkinian yang ditandatangani terpisah. tanda tangan entri ini sendiri tetap persis seperti saat diterbitkan dan dapat diverifikasi secara independen saat ini.

trust.vocab.thisisthesignedrecordofproductversionpublish3 = ini adalah catatan yang ditandatangani untuk { $product } { $version }, diterbitkan { $published_utc }. ini adalah ujung rantai saat ini, tetapi penunjuk keterkiniannya yang ditandatangani terpisah tidak dapat diperiksa ({ $reason }); itu adalah pernyataan tentang pemeriksaan ini, bukan tentang tanda tangan entri itu sendiri, yang tetap persis seperti saat diterbitkan dan dapat diverifikasi secara independen saat ini.

trust.vocab.thispageshowsonefactratherthanfourseparatea = halaman ini menampilkan satu fakta, bukan empat sumbu terpisah: tanpa catatan, tidak ada masa berlaku, tidak ada yang perlu diverifikasi, dan tidak ada yang perlu dibangun ulang.

trust.vocab.thisportalisforallofsolstonenotonlythejour = portal ini untuk seluruh solstone, bukan hanya jurnal. produk dicantumkan di sini saat sol pbc menerbitkan catatan rilis untuknya, dan produk yang tercantum tanpa catatan akan menyatakannya demikian.

trust.vocab.v1record = catatan v1

trust.vocab.v1releasetimelineclosedchain = linimasa rilis v1 (rantai tertutup)

trust.vocab.v2record = catatan v2

trust.vocab.v2registernotchecked = register v2 tidak diperiksa

trust.vocab.v2releaserecords = catatan rilis v2

trust.vocab.verification = verifikasi

trust.vocab.verifier = ⟳ verifikator

trust.vocab.whattherecordsaysitproves = yang menurut catatan ini dibuktikannya

trust.vocab.whatthev1recordsdonotprove = yang tidak dibuktikan oleh catatan v1

trust.vocab.whatthev1recordsprove = yang dibuktikan oleh catatan v1

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = dengan tuf-root.json tersemat yang sama, sebutkan catatan berdasarkan ID produk dan versinya seperti yang tercantum di jalur catatan, software/PRODUCT/VERSION, bukan berdasarkan nama tampilannya, lalu jalankan:

trust.whitepapers.columndescribes = menjelaskan layanan pada

trust.whitepapers.columnpublished = diterbitkan

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.columnversion = versi

trust.whitepapers.currentversion = { $version } (saat ini)

trust.whitepapers.footnote = versi { $version } adalah versi publik pertama. untuk memeriksa salinan, bandingkan SHA-256-nya dengan yang ada di sini.

trust.whitepapers.heading = whitepaper

trust.whitepapers.homelink = semua versi publik whitepaper ini

trust.whitepapers.lead = kami memperbarui whitepaper ini saat layanan berubah. versi yang lebih lama tetap ada di sini sebagaimana kami menerbitkannya, sehingga Anda tetap dapat membaca versi yang disebutkan oleh kutipan. setiap versi menjelaskan layanan pada tanggalnya sendiri, dan sebagian isinya sudah tidak lagi benar.

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.readcurrent = baca versi saat ini (versi { $version }, PDF)

trust.whitepapers.title = whitepaper — trust.solstone.app
