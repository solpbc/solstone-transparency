trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = 表明の期限: { $when }

trust.axis.detail = 詳細

trust.axis.freshuntilwhen = 新しさの期限: { $when }

trust.axis.howthiswaschecked = 確認方法

trust.axis.item = 項目

trust.axis.key = キー

trust.axis.notesha256digestbyteslength = { $length ->
    *[other] { $note } { $tok } { $digest } { $length }バイト
}

trust.axis.raw = 生データ

trust.axis.signed = 署名済み

trust.axis.signedwhen = { $when }に署名済み

trust.axis.stamp = { $when }に期限切れ

trust.axis.verified = 検証済み

trust.axis.verifiedwhen = { $when }に検証済み

trust.chrome.backto = { $product }に戻る

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = v1のリリース記録をv2ルートに結び付けるマニフェストの1つが、このページの生成時に検証に通りませんでした（{ $reason }）。この確認はそこで止まりました。v1のどの記録についての判定でもありません。各記録の確認結果は、それぞれのページにあります。

trust.copy.arecordofproductversionwasexpectedbasisandi = { $product }（バージョン{ $version }）の記録があるはずでしたが（{ $basis }）、この登録簿にはありません。これは登録簿の抜けで、リリースについての証拠ではありません。

trust.copy.asignedvaliditywindowonthisregisterhadpassed = { $date }の時点で、この登録簿の署名済みの有効期間の1つが過ぎていました。その日より後、記録は再確認されていません。これはsol pbcの表明がどれだけ古いかについての説明で、どの記録の署名についてのものでもありません。

trust.copy.eachproductbelowshowswhetherithasasignedrec = 下の各製品には、署名済みの記録（v1またはv2）がこの登録簿にあるかどうかが表示され、それぞれの記録には対象のファイルが正確に載っています。アプリストアで配布しているアプリ（ios、android）には、sol pbcの成果物のURLも、ここでの記録もありません。これは配布方法についての事実で、ビルドそのものについての説明ではありません。載っていない製品や、記録のないバージョンがあっても、何もリリースされなかった証拠にはなりません。この登録簿にその記録がないという意味です。

trust.copy.everyrecordonthissiteissignedandyoucanchec = このサイトの記録にはすべて署名があり、一緒に公開している公開キーを使って、その署名を自分で確認できます。署名が有効なら、sol pbcが署名してから記録が変更されていないことがわかります。ソフトウェアそのものが安全かどうか、説明どおりに動くかどうかについては、何もわかりません。

trust.copy.newestrecordedreleaseversionsigneddate = 記録のある最新リリース: { $version }（{ $date }に署名）

trust.copy.nonepublishedyet = まだ何も公開されていません

trust.copy.publicationtothisregisterispausedrightnowby = この登録簿への公開は現在、一時停止中です。意図して決めたことで、インシデントや障害によるものではありません。sol pbcは、solstoneのすべてのアプリやサービスで足並みをそろえた1回のリリースを出すまで、新しい署名済みの記録を保留しています。公開については、その時点であらためて判断します。すでにここで公開された記録は、どれも変更されずに公開されたままで、そのままの形で検証できます。

trust.copy.publishingrecords = 記録を公開中

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbcはv2署名ルートを作成し、v1のリリース記録をそこに結び付けました。このルートの下で公開されたリリース記録は、まだありません。v1の記録はどれも、変更されずに公開されたままで、v1キーを使ってそのままの形で検証できます。

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbcはv2署名ルートを作成し、{ $products }のv1のリリース記録をそこに結び付けました。残りのv1のリリース記録は、まだ結び付けられていません。このルートの下で公開されたリリース記録は、まだありません。v1の記録はどれも、変更されずに公開されたままで、v1キーを使ってそのままの形で検証できます。

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbcはv2署名ルートを作成しました。v1の記録はどれも、変更されずに公開されたままで、v1キーを使ってそのままの形で検証できます。

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbcはv2署名ルートを作成しました。このルートの下で公開されたリリース記録は、まだありません。v1の記録はどれも、変更されずに公開されたままで、v1キーを使ってそのままの形で検証できます。

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbcは、自社のソフトウェアの一部について署名済みの記録を公開しています。すべてのソフトウェアについてとは限りません。

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbcは、v2署名ルートの下でリリース記録を公開しています。最初の記録は{ $product }（バージョン{ $version }）です。ここに記録がある製品は、ソフトウェアのページに載っています。

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = linux用のsolstoneとwindows用のsolstoneは、ジャーナルとは別のものです。この登録簿がこの2つについて示す内容は、それぞれのアプリだけについてのものです。

trust.copy.solstoneisatrademarkofsolpbc = solstoneはsol pbcの商標です。

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = windows用のリリースについて、署名済みの記録がsol pbcの登録簿に現在ないこと。

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = まさにこれらの成果物と、そのハッシュ、リリース日を示した記録に、sol pbcが署名したこと。また、各項目がチェーンの1つ前の項目に正しくつながっていること。

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = このリリースの正確な成果物、ハッシュ、リリース日を示した記録に、sol pbcが署名したこと。

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = 名前、サイズ、ハッシュが記録に示されたまさにこれらの成果物を、記載された時刻にsol pbcの署名キーが証明したこと。また、この項目がチェーンの1つ前の項目に正しくつながっていること。

trust.copy.thatsolstonehasneverbeenreleasedforwindows = solstoneがwindows用に一度もリリースされていないこと。

trust.copy.thattheseareallthejournalversionsweverelease = これらが、sol pbcがリリースしたジャーナルのすべてのバージョンであること。または、記録のあるバージョンが、現在実行しているバージョンであること。

trust.copy.thatthesourcecodewepointtoproducedtheseexac = sol pbcが示すソースコードから、まさにこのバイト列が作られたこと（これは再現可能なビルドの主張で、sol pbcはそう主張していません）。または、これが現在インストールされているバージョンや、ダウンロードできるバージョンであること。

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = これがsol pbcの出した唯一のlinux用リリースであること。または、今実行しているものであること。

trust.copy.thecommandexited2becauseitcouldntreaditsinp = コマンドが入力を読み取れず、終了コード2で終了しました。多くの場合、原因は固定したルートファイルです。確認は行われていません。確認に通らなかったのとは違い、記録についての証拠にはなりません。

trust.copy.thecommandexited2becausethepinnedrootcouldnt = コマンドが固定したルートを読み取れず、終了コード2で終了しました。確認は行われていません。確認に通らなかったのとは違い、登録簿についての証拠にはなりません。

trust.copy.thecommandprintedacceptedandexited0theregist = コマンドが{ $tok }と表示し、終了コード0で終了しました。取得した登録簿は、固定したルートが承認するキーで署名されたものと一致し、どの記録のバイト列も署名済みの説明と一致しています。実行した時点で過ぎていた署名済みの有効期間はありませんでした。

trust.copy.thecommandprintedacceptedreleaserecordandexit = コマンドが{ $tok }と表示し、終了コード0で終了しました。記録は、固定したルートを通じて検証に通りました。署名は承認されたキーと照合され、記録に挙げられたファイルはすべて取得され、記録にある長さと{ $tok2 }に一致しました。

trust.copy.thecommandprintedrejectedwithareasonandexite1 = コマンドが理由とともに{ $tok }と表示し、終了コード1で終了しました。理由を読んでください。"{ $tok2 }"は、sol pbcの署名済みの有効期間の1つが過ぎたという意味です（sol pbcの表明についての事実で、どの記録の署名についてのものでもありません）。"{ $tok3 }"または"{ $tok4 }"は、オブジェクトを取得できず、確認が完了しなかったという意味です。"{ $tok5 }"は、登録簿ではなく、お使いのコンピューターにあるファイルを指しています。"{ $tok6 }"は、ファイルを読み取れなかったか、解析できなかったという意味です。詳細の行に示されるのはフィールド名で、ファイル名が示されるとは限りません。初めて実行したときは、まず保存したルートファイルを確認してください。それ以外の理由は、{ $tok7 }が配信したものが確認に通らなかったという意味です。

trust.copy.thecommandprintedrejectedwithareasonandexite2 = コマンドが理由とともに{ $tok }と表示し、終了コード1で終了しました。理由を読んでください。{ $tok2 }は、入力した製品IDまたはバージョンが有効な名前ではないという意味です。{ $tok3 }は、その製品IDとバージョンの記録が存在しないという意味です。これは登録簿の抜けで、リリースについての証拠ではありません。trust-storeに関する理由は、お使いのコンピューターにあるファイルを指しています。取得に関する理由は、ファイルを取得できず、確認が完了しなかったという意味です。{ $tok4 }の意味は、方法2と同じです。ここに表示されているとおりのコマンドを実行した場合、それ以外の理由は、登録簿、記録、または記録に挙げられたファイルが、配信されたままの状態で確認に通らなかったという意味です。

trust.copy.thedistributedfilesthemselvesarenthostedonthi = 配布されるファイルそのものは、証拠を公開するこのサイトには置かれていません。ファイルの名前とハッシュは、上の署名済みの記録に示されています。検証するには、リンクをたどるのではなく、手元のファイルのハッシュを計算し、ここにあるハッシュと比べてください。

trust.copy.theproductsbelowaretheoneswevepublishedatle = 下の製品は、sol pbcが署名済みの記録を1件以上公開しているものです。載っていない製品や、載っている製品で記録のあるバージョンの間に抜けがあっても、何もリリースされなかった証拠にはなりません。sol pbcの登録簿にその記録がないという意味で、登録簿についての事実であり、sol pbcが何をリリースしたかについての事実ではありません。

trust.copy.therearethreewaystocheckwhatisherev1record = ここにあるものを確認する方法は3つあります。v1の記録は、minisignとv1キーで確認します。v2の登録簿は、固定したv2ルートと照らして、verify-v2で全体を確認します。v2の記録1件は、verify-releaseで確認します。verify-releaseは、記録自体の署名も検証し、記録に挙げられたファイルも取得します。どのチェーンに属するかは、各記録のページに書かれています。

trust.copy.therecordforversiondidnotverifyreasonsonoth = { $version }の記録は検証に通りませんでした（{ $reason }）。そのため、この記録が主張する内容はここに何も表示していません。

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = 記録には、証明することと証明しないことが書かれています。下の2つのリストは、署名済みの記録の文言をそのまま表示したものです。

trust.copy.theregistermovesfromthev1tipprevtothefirst = 登録簿は、v1の先端である{ $prev }から、最初のv2の記録である{ $next }へ移ります。その間のバージョンの記録はここにありません。これはこの登録簿についての事実で、何がリリースされたかについての事実ではありません。

trust.copy.theresnorecordhereforthatversionthatisntevi = そのバージョンの記録はここにありません。リリースされなかった証拠ではなく、sol pbcの登録簿にそのバージョンの署名済みの項目がないというだけです。

trust.copy.theresnorecordhereforversionthechainrunsfro = { $version }の記録はここにありません。チェーンはこのバージョンを含まずに、{ $prev }から{ $next }へ続いています。この登録簿の抜けは、{ $version }が一度もリリースされなかった証拠にはなりません。

trust.copy.theresnothingatthisaddressheadbacktothetrus = このアドレスには何もありません。トラストポータルのホームに戻るか、ソフトウェア登録簿で特定の製品を確認してください。

trust.copy.theselinesarepublishedatmorethanonelocation = これらの行は、sol pbcが管理する、下に挙げた複数の場所で公開されています。すでに固定したルートと照合するためのもので、それ自体は信頼の起点となるルートではありません。ウィットネスログでは、ルートのバージョンごとにsha256の行が1行加わります。キーIDの行は、その下にあるすべてのsha256の行に適用され、キーの組が変わったときにだけ再び現れます。

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = 署名は確認に通りました。まさにこの記録が、sol pbcが署名したものと一致し、変更されていません。

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = 署名は確認に通りませんでした。このコピーを信頼しないでください。どのように入手したかをsol pbcに知らせてください。

trust.copy.thev1chainofproductclosedatversionitishist = { $product }のv1チェーンは、バージョン{ $version }で終了しました。このチェーンは履歴です。署名は付いたままで、今もv1キーで検証できます。署名し直したものや、移動したものはありません。

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = v1チェーンには、windows用のsolstoneのリリースの記録がありません。チェーンは終了しているため、今後も加わることはありません。windows用のsolstoneの記録ができた場合は、v2ルートの下に現れ、このページに表示されます。

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    *[other] v1のリリース記録（オブジェクト{ $count }個）は、署名済みのマニフェストによってv2ルートに結び付けられ、どれもこのページの生成時の確認に通りました。
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    *[other] { $products }のv1のリリース記録（オブジェクト{ $count }個）は、このページの生成時の確認に通った署名済みのマニフェストによって、v2ルートに結び付けられています。残りのv1のリリース記録は、まだ結び付けられていません。
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = v2の登録簿は、このページの生成時に検証に通りませんでした（{ $reason }）。そのため、v2の登録簿の内容はここに何も表示していません。これはこの確認についての説明で、どの記録についてのものでもありません。

trust.copy.thisfiledescribesthev1chaininthev1chainsow = このファイルは、v1チェーンをv1チェーン自身の言葉で説明したもので、公開されたとおりに表示しています。

trust.copy.thisisthesignedrecordofproductversionpublish1 = これは{ $product }（バージョン{ $version }）の署名済みの記録で、{ $published_utc }に公開されました。この製品の新しさを示す、別に署名されたポインターは、{ $valid_until }まで有効でした。その期間はすでに過ぎ、この記録が属するv1チェーンも終了しているため、期間を延ばす新しいv1のポインターはありません。記録とその署名は公開されたときのままで、今日でも検証できます。

trust.copy.thisisthesignedrecordofproductversionpublish2 = これは{ $product }（バージョン{ $version }）の署名済みの記録で、{ $published_utc }に公開されました。この製品の新しさを示す、別に署名されたポインターは、{ $valid_until }まで有効でした。その期間はすでに過ぎています。これはsol pbcが公開を一時停止しているためで、記録そのものに問題があるわけではありません。記録とその署名は公開されたときのままで、今日でも検証できます。

trust.copy.thisisthev2releaserecordofproductversionsig = これは{ $product }（バージョン{ $version }）のv2のリリース記録で、{ $issued_at }に署名されました。sol pbcがこのリリースとして登録した最終的なバイト列を、ファイルごとのURL、長さ、{ $tok }で正確に示しています。登録簿の新しさは、{ $asserted_until }まで表明されています。

trust.copy.thiskeyverifieseverysignedrecordpublishedint = このキーで、この登録簿で公開された署名済みの記録をすべて検証できます。

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = このキーで検証できるのは、v1チェーンだけです。新しいものには署名しません。

trust.copy.thispageisaboutproductthesolstoneappthejour = このページは、solstoneアプリである{ $product }についてのものです。ジャーナルは別の製品で、独自の記録があります。

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = この登録簿には{ $products }の記録もあります。このポータルにはまだそのページがないため、代わりに記録の生データへのリンクを載せています。

trust.copy.thisregisterhasnosignedrecordsforawindowsre = この登録簿には、windows用のリリースの署名済みの記録はありません。これは、sol pbcがこの登録簿に何を公開したかについての事実で、solstoneがwindowsで動くかどうかについての主張ではありません。ここに記録がないのは、sol pbcがまだ登録していないという意味で、登録すべきものが存在しないという意味ではありません。

trust.copy.thisregisterholdsav2releaserecordofproductv1 = この登録簿には、{ $issued_at }に署名された、{ $product }（バージョン{ $version }）のv2のリリース記録があります。

trust.copy.thisregisterholdsav2releaserecordofproductv2 = この登録簿には、{ $issued_at }に署名された、{ $product }（バージョン{ $version }）のv2のリリース記録があります。{ $product }のv1の履歴は、変更されずに下に残っていて、今もv1キーで検証できます。

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    *[other] この登録簿には、solstoneのlinux用リリースについて、署名済みの記録が{ $count }件あります。直近はバージョン{ $version }で、{ $date }に公開されました。
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = この登録簿には、solstoneのwindows用リリースの署名済みの記録はありません。

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.appは、sol pbcが自社のソフトウェアについて公開したものを、わかりやすい言葉で説明する場所です。実際の署名済みの記録はtransparency.solstone.appにあります。このサイトはその内容を順に説明し、元の記録に直接リンクしています。ここにある内容がtransparency.solstone.appの記録と食い違う場合は、その記録のほうを信じてください。

trust.copy.v1chainclosedatversionnov2recordinthisregi = v1チェーンはバージョン{ $version }で終了 · この登録簿にv2の記録はありません

trust.copy.v1chainclosedatversionv2registernotchecked = v1チェーンはバージョン{ $version }で終了 · v2の登録簿は未確認

trust.copy.v1onlynonewsignatures = v1のみ、新しい署名なし

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = v2の記録はverify-v2の対象です。verify-v2は、sol pbcのv2署名ルートの固定したコピーと照らして、登録簿全体を確認します。確認に通れば、取得した登録簿が、固定したルートが承認するキーで署名されたものと一致すること、どの記録のバイト列も署名済みの説明と一致すること、実行した時点でsol pbcの署名済みの有効期間がどれも過ぎていなかったことがわかります。記録自体の署名は検証しません。それは下の方法3で行います。固定したルートが正しいものかどうかはわかりません。それは、キーのページに載っているウィットネスログの行と自分で比べてください。また、確認の対象は登録簿だけで、記録に挙げられたソフトウェアは対象ではありません。

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-releaseは、v2の記録を1件確認します。固定したルートから登録簿を通って記録までたどり、登録簿が承認する署名キーと照らして記録自体の署名を確認します。そのうえで、記録に挙げられたファイルを、記録にあるURLからすべて取得し、受け取ったバイト列を記録にある長さとsha256と比べます。確認に通れば、そのとき配信されたファイルが、sol pbcがこのリリースとして登録したバイト列であることがわかります。ソフトウェアが安全かどうかや、手元のビルドが同じバイト列かどうかはわかりません。手元のコピーのsha256は、自分で記録のsha256と比べてください。

trust.copy.wecouldntcompletethecheckusuallyanetworkora = 確認を完了できませんでした。多くの場合、sol pbc側のネットワークや可用性の問題です。確認に通らなかったのとは違い、記録が間違っている証拠にはなりません。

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

trust.diag.operatordecision2026081218 = 運営者の決定、2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = 運営者の決定、2026-08-12/18: 公開は意図的に一時停止しています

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
    *[other] 正確なリンクが下に{ $count }件あります
}

trust.home.registerrow = { $state ->
    *[empty] 公開は一時停止中 · この登録簿に記録はありません
     [hasrecord] 公開は一時停止中 · 記録のある最新リリース: { $version }（{ $date }に公開）
}

trust.home.verifylead = { $lead ->
    *[v1] 自分で記録を検証する方法
     [v2] ここにあるものを自分で検証する方法
}

trust.keys.linklabel = { $label ->
    *[v1] 公開キー
     [v2] 署名キー
}

trust.keys.namedasexpectedatbuildtime = ページの生成時に、あるはずの記録として指定

trust.keys.rootintro = { $key_count ->
    *[other] これはsol pbcのv2署名ルート、バージョン{ $root_version }です。キーIDは{ $key_count }個で、そのうち{ $threshold }個の署名が必要です。ルートは毎年更新されます。更新されても、それまでのウィットネスログの行はすべて公開されたままです。
}

trust.keys.thepinnedrootinthepublicverifierrepository = 公開の検証ツールリポジトリにある、固定されたルート

trust.keys.thewitnesslogonsolpbcorg = solpbc.orgのウィットネスログ

trust.page.aboutthisregister = この登録簿について

trust.page.aboutthisregistertrustsolstoneapp = この登録簿について - trust.solstone.app

trust.page.acceptedexit0 = { $tok }、終了コード0

trust.page.acceptedreleaserecordexit0 = { $tok }、終了コード0

trust.page.active = 使用中

trust.page.algorithm = アルゴリズム

trust.page.authorizationpolicy = 承認ポリシー

trust.page.backtothesoftwareregister = ソフトウェア登録簿に戻る

trust.page.breadcrumb = パンくずリスト

trust.page.buildandverificationreportid = ビルドと検証のレポート（{ $id }）

trust.page.chainledgerderived = チェーンの台帳（派生）

trust.page.chainposition = チェーンでの位置

trust.page.confidentialprocessingappliance = コンフィデンシャル処理のアプライアンス

trust.page.confidentialprocessingappliancerecord1630bf4pub = コンフィデンシャル処理のアプライアンスの記録、1630bf4: 公開済み

trust.page.confidentialprocessingappliancerecord8bd8173pub = コンフィデンシャル処理のアプライアンスの記録、8bd8173: 公開済み

trust.page.confidentialprocessingappliancerecord8e4291dpub = コンフィデンシャル処理のアプライアンスの記録、8e4291d: 公開済み

trust.page.confidentialprocessingappliancerecord9968c21pub = コンフィデンシャル処理のアプライアンスの記録、9968c21: 公開済み

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends（セキュリティのホワイトペーパー、PDF）

trust.page.couldnotrunexit2 = 実行できなかった、終了コード2

trust.page.curlorfetchfails = curlまたは取得に失敗する

trust.page.degraded = 一部に問題

trust.page.ed25519 = ed25519

trust.page.entrysha256 = 項目のsha256

trust.page.entrysignature = 項目の署名

trust.page.expectedrecordmissing = あるはずの記録がありません

trust.page.fingerprint = フィンガープリント

trust.page.footer = フッター

trust.page.freshnessassertion = 新しさの表明

trust.page.fullpublickeytext = 公開キーの全文

trust.page.godeeper = さらに詳しく

trust.page.home = ホーム

trust.page.immutableentry = 不変の項目

trust.page.issuedat = 発行日時

trust.page.issuetime = 発行時刻

trust.page.keys = キー

trust.page.keystrustsolstoneapp = キー - trust.solstone.app

trust.page.labelcount = { $label }（×{ $count }）

trust.page.latestrecorded = 記録のある最新版

trust.page.latestrecordedrelease = 記録のある最新リリース

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = メインナビゲーション

trust.page.minisignsignatureovertheentry = 項目に対するminisignの署名

trust.page.minisignsignatureoverthepointer = ポインターに対するminisignの署名

trust.page.missingsubject = サブジェクトがありません

trust.page.mutablelatestpointer = 可変の最新ポインター

trust.page.namesand = { $items }

trust.page.namesitem = { $head }、{ $tail }

trust.page.namespair = { $first }と{ $last }

trust.page.nativeproofreceipts = 各プラットフォームでの動作の証明

trust.page.noevidenceobjectatname = { $name }に証拠のオブジェクトがありません

trust.page.nopublishdate = 公開日なし

trust.page.norecord = 記録なし

trust.page.norecordatthisversion = このバージョンの記録はありません

trust.page.norecordatthisversiontrustsolstoneapp = このバージョンの記録はありません - trust.solstone.app

trust.page.norecordsinthisregister = この登録簿に記録はありません

trust.page.norecordwasconstructedforthisproduct = この製品について組み立てられた記録はありません

trust.page.notarawlink = 生データへのリンクではありません

trust.page.notcheckedbecausethetipentryitselfcouldnotb = 先端の項目自体を組み立てられなかったため、確認していません

trust.page.notfoundtrustsolstoneapp = 見つかりません - trust.solstone.app

trust.page.outcome = 結果

trust.page.pinnedroot = 固定したルート

trust.page.pointersignature = ポインターの署名

trust.page.policysha256 = ポリシーのsha256

trust.page.product = 製品

trust.page.products = 製品

trust.page.producttrustsolstoneapp = { $product } - { $tok }

trust.page.productversiontrustsolstoneapp = { $product }（{ $version }） - { $tok }

trust.page.rawevidence = 証拠の生データ

trust.page.rawkeyfile = 生のキーファイル

trust.page.rawrootfile = 生のルートファイル

trust.page.readingtheresult = 結果の読み方

trust.page.record = 記録

trust.page.recordedbytes = 記録にあるバイト列

trust.page.recordproduct = 記録にある製品

trust.page.rejectedexit11 = { $tok }、終了コード1

trust.page.rejectedexit12 = { $tok }、終了コード1

trust.page.releasemanifests = リリースのマニフェスト

trust.page.releaserecord = リリース記録

trust.page.retired = 使用終了

trust.page.rootfilesha256 = ルートファイルのsha256

trust.page.rootkeyids = ルートのキーID

trust.page.rootversion = ルートのバージョン

trust.page.seqseqgenesis = { $tok } { $seq }（最初の項目）

trust.page.seqseqpreviousversion = { $tok } { $seq }（前のバージョン: { $version }）

trust.page.sha256digestlengthbytes = { $length ->
    *[other] { $tok } { $digest } · { $length }バイト
}

trust.page.signaturefailstoverify = 署名が検証に通らない

trust.page.signatureverifies = 署名が検証に通る

trust.page.signedledgerentry = 署名済みの台帳の項目

trust.page.signedpointer = 署名済みのポインター

trust.page.signedrecorddsseenvelopeinside = 署名済みの記録（DSSEエンベロープ入り）

trust.page.signerkeyids = 署名者のキーID

trust.page.signingkey = 署名キー

trust.page.signingkeyset = 署名キーの組

trust.page.signingthreshold = 必要な署名の数

trust.page.skiptocontent = コンテンツへスキップ

trust.page.software = ソフトウェア

trust.page.softwarepublicationregistersummary = ソフトウェア公開登録簿の要約

trust.page.softwareregister = ソフトウェア登録簿

trust.page.softwaretrustsolstoneapp = ソフトウェア - trust.solstone.app

trust.page.state = { $state }

trust.page.status = ステータス

trust.page.subject = サブジェクト

trust.page.targetpath = ターゲットのパス

trust.page.targetsha256 = ターゲットのsha256

trust.page.technicalfields = 技術的な項目

trust.page.thecommand = コマンド

trust.page.thederivedchainledger = 派生したチェーンの台帳

trust.page.thejournalsrecords = ジャーナルについての記録

trust.page.theregisterataglance = 登録簿の概要

trust.page.thesoftwareregister = ソフトウェア登録簿

trust.page.thisisnotastatementaboutanyrecordtherawevi = これは、どの記録についての説明でもありません。証拠の生データは、引き続きtransparency.solstone.appにあります。

trust.page.thisportalcannotpresentcollidingrecords = このポータルは、競合する記録を表示できません

trust.page.thisportalcannotpresentcollidingrecordstrusts = このポータルは、競合する記録を表示できません - trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = このポータルは現在、登録簿を表示できません

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = この記録は組み立てられませんでした。失敗した本文のフィールドは、どれも表示していません。

trust.page.thresholdofkeycount = { $key_count }個中{ $threshold }個

trust.page.timestamprole = タイムスタンプのロール

trust.page.trustportalhome = トラストポータルのホーム

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = 2件の記録、{ $left }（{ $left_version }）と{ $right }（{ $right_version }）が、同じ経路に解決されました。どちらも表示していません。

trust.page.unavailable = 利用できません

trust.page.unavailablereason = 利用できません: { $reason }

trust.page.unavailabletrustsolstoneapp = 利用できません - trust.solstone.app

trust.page.v1tiptofirstv2record = v1の先端から最初のv2の記録まで

trust.page.valid = 有効

trust.page.verify = 検証

trust.page.verifyarecordyourself = 自分で記録を検証

trust.page.verifythisrecordyourself = 自分でこの記録を検証

trust.page.verifytrustsolstoneapp = 検証 - trust.solstone.app

trust.page.verifywhatishereyourself = ここにあるものを自分で検証

trust.page.versionversion = バージョン{ $version }

trust.page.viewproduct = { $product }を表示

trust.page.wedonthaveapageatthataddress = そのアドレスのページはありません

trust.page.whatitmeans = 意味

trust.page.whatthisdoesnotprove = これが証明しないこと

trust.page.whatthisproves = これが証明すること

trust.page.whycoverageisstatednotimplied = 記録の対象範囲を、暗に示すのではなく明記する理由

trust.page.windows = windows

trust.picker.browser = ブラウザの言語

trust.picker.current = 言語: { $language }

trust.picker.label = 言語

trust.product.recordunavailable = { $version }の記録は確認できませんでした（{ $reason }）。そのため、この記録が主張する内容はここに何も表示していません。

trust.product.summaryempty = この登録簿には、{ $product }の署名済みの記録はありません。

trust.product.summaryfailed = この登録簿からは、{ $product }の記録を1件も組み立てられませんでした。

trust.product.summaryjournalcount = { $count ->
    *[other] この登録簿には、solstoneのジャーナルのリリースについて、署名済みの記録が{ $count }件あります。直近はバージョン{ $version }で、{ $date }に公開されました。
}

trust.product.summarynov1v2unchecked = { $product }のv1の記録は載っていません。v2の登録簿は確認できませんでした。

trust.product.summarynovalidv2 = { $product }のv1の記録は載っていません。下のv2の項目を見てください。

trust.product.summarytipfailed = { $product }の最新の記録は、この登録簿から組み立てられませんでした。

trust.product.summarytipinvalid = { $product }の記録（{ $version }）は、このページの生成時に検証に通りませんでした。理由は、下の"検証"を見てください。

trust.product.summarytipunavailable = { $product }の記録（{ $version }）は、このページの生成時に確認できませんでした。理由は、下の"検証"を見てください。

trust.product.summaryv1failed = { $product }のv1の記録に、この登録簿から組み立てられなかったものがあります。

trust.product.versionsummaryfresh = これは{ $product }（バージョン{ $version }）の署名済みの記録で、{ $published_utc }に公開されました。この製品の新しさを示す、別に署名されたポインターは、{ $valid_until }まで有効です。記録とその署名は、このページの生成時に検証に通りました。

trust.product.versionsummaryinvalid = { $product }（バージョン{ $version }）のこの項目は、このページの生成時に検証に通りませんでした。理由は、下の"検証"を見てください。

trust.product.versionsummaryunavailable = { $product }（バージョン{ $version }）のこの項目は、このページの生成時に確認できませんでした。理由は、下の"検証"を見てください。

trust.software.journalplatforms = ジャーナルの最新の記録である{ $version }には、{ $platforms }用のファイルが挙げられています。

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

trust.vocab.afiledidnotmatchitssigneddescription = ファイルの1つが、署名済みの説明と一致しませんでした

trust.vocab.afiledidnotparse = ファイルの1つを解析できませんでした

trust.vocab.anolderversionwasservedthanonealreadyseen = すでに確認されたものより古いバージョンが配信されました

trust.vocab.asignaturedidnotcheckout = 署名の1つが確認に通りませんでした

trust.vocab.asserteduntil = 表明の期限

trust.vocab.av1objectdidnotmatchthemanifest = v1のオブジェクトの1つが、マニフェストと一致しませんでした

trust.vocab.couldnotbechecked = 確認できませんでした

trust.vocab.didnotverify = 検証に通りませんでした

trust.vocab.evidencefreshness = 証拠の新しさ

trust.vocab.expired = 期限切れ

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = いずれかのリリースの"証拠の生データ"の表から、ledger-entry.json、ledger-entry.json.minisig、/keys/に示されている固定されたキーファイルをダウンロードします。その後、次のコマンドを実行します:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = 署名キーが、ポリシーで侵害済みとされています

trust.vocab.method1av1recordwithminisign = 方法1: v1の記録（minisignを使用）

trust.vocab.method2thev2registerwithverifyv2 = 方法2: v2の登録簿（verify-v2を使用）

trust.vocab.method3onev2recordwithverifyrelease = 方法3: v2の記録1件（verify-releaseを使用）

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = まだ記録はありません

trust.vocab.notattempted = 未実施

trust.vocab.nottimebound = 期限なし

trust.vocab.oneofitssignedvaliditywindowshadpassed = 署名済みの有効期間の1つが過ぎていました

trust.vocab.partoftheregistercouldnotbefetchedorchecked = 登録簿の一部を取得または確認できませんでした

trust.vocab.paused = 一時停止中

trust.vocab.publication = 公開

trust.vocab.rebuild = 再ビルド

trust.vocab.register = ▤ 登録簿

trust.vocab.releasetimeline = リリースのタイムライン

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = /keys/からリンクされている生のルートファイルを、1バイトも変えずにtuf-root.jsonとして保存します。保存したコピーが、固定したルートになります。使う前に、ウィットネスログと照合してください。コピーのsigned.versionの番号が書かれたsha256の行を見つけ、その行のハッシュを、コピーのバイト列のsha256と比べます。コピーのrootロールに載っているキーIDを、その行より上でいちばん近いキーIDの行と比べます。最後に、それより大きいバージョンの行がないことを確認します。固定したルートに入っているのは1つのバージョンだけですが、ログにはそれまでのバージョンの行がすべて残っているためです。その後、次のコマンドを実行します:

trust.vocab.signaturedidnotverify = 署名が検証に通りませんでした

trust.vocab.signed = ✓ 署名済み

trust.vocab.signingkeys = 署名キー

trust.vocab.solpbcsays = ◆ sol pbcの説明

trust.vocab.solstoneforlinux = linux用のsolstone

trust.vocab.solstoneformacos = macos用のsolstone

trust.vocab.solstonefortmux = solstone for tmux

trust.vocab.solstoneforwindows = windows用のsolstone

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = 確認プログラム自身が保存した状態を読み戻せませんでした

trust.vocab.thecheckreportedreason = 確認の結果: "{ $reason }"

trust.vocab.thejournal = ジャーナル

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = 記録に、何として公開されたかが示されていません

trust.vocab.therootsrolesetupdidnotcheckout = ルートのロールの設定が確認に通りませんでした

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = 署名キーが、この記録について承認されていませんでした

trust.vocab.thev1signingkey = v1署名キー

trust.vocab.thev2signingroot = v2署名ルート

trust.vocab.thewitnessloglinesforthisroot = このルートのウィットネスログの行

trust.vocab.thisisthesignedrecordofproductversionpublish1 = これは{ $product }（バージョン{ $version }）の署名済みの記録で、{ $published_utc }に公開されました。v1チェーンの最後の項目ではないため、新しさの有効期間はこの記録自体にはありません。それがあるのは、チェーンの最後の項目だけです。署名は公開されたときのままで、今日でも検証できます。

trust.vocab.thisisthesignedrecordofproductversionpublish2 = これは{ $product }（バージョン{ $version }）の署名済みの記録で、{ $published_utc }に公開されました。このように新しい項目に置き換えられた項目には、個別の新しさの有効期間は設定されません。別に署名された新しさの表明があるのは、チェーンの現在の先端だけです。この項目自体の署名は公開されたときのままで、今日でも独立して検証できます。

trust.vocab.thisisthesignedrecordofproductversionpublish3 = これは{ $product }（バージョン{ $version }）の署名済みの記録で、{ $published_utc }に公開されました。この記録はチェーンの現在の先端ですが、新しさを示す、別に署名されたポインターを確認できませんでした（{ $reason }）。これはこの確認についての説明で、項目自体の署名についてのものではありません。署名は公開されたときのままで、今日でも独立して検証できます。

trust.vocab.thispageshowsonefactratherthanfourseparatea = このページは、4つの軸に分ける代わりに、1つの事実を示しています。記録がないため、新しさの有効期間も、検証するものも、再ビルドするものもありません。

trust.vocab.thisportalisforallofsolstonenotonlythejour = このポータルは、ジャーナルだけでなく、solstone全体のためのものです。製品は、sol pbcがそのリリース記録を公開するのに合わせてここに載ります。載っている製品に記録がない場合は、そう書かれています。

trust.vocab.v1record = v1の記録

trust.vocab.v1releasetimelineclosedchain = v1のリリースのタイムライン（終了したチェーン）

trust.vocab.v2record = v2の記録

trust.vocab.v2registernotchecked = v2の登録簿は未確認

trust.vocab.v2releaserecords = v2のリリース記録

trust.vocab.verification = 検証

trust.vocab.verifier = ⟳ 検証ツール

trust.vocab.whattherecordsaysitproves = 証明すると記録に書かれていること

trust.vocab.whatthev1recordsdonotprove = v1の記録が証明しないこと

trust.vocab.whatthev1recordsprove = v1の記録が証明すること

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = 同じ固定したtuf-root.jsonを使います。記録は、表示名ではなく、記録のパスsoftware/PRODUCT/VERSIONにあるとおりの製品IDとバージョンで指定します。その後、次のコマンドを実行します:

trust.whitepapers.columndescribes = 説明しているサービスの時点

trust.whitepapers.columnpublished = 公開日

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.columnversion = バージョン

trust.whitepapers.currentversion = { $version }（現在）

trust.whitepapers.footnote = 最初の公開バージョンは、バージョン{ $version }です。手元のコピーを確認するには、そのSHA-256をここにあるものと比べてください。

trust.whitepapers.heading = ホワイトペーパー

trust.whitepapers.homelink = この文書の公開バージョンすべて

trust.whitepapers.lead = この文書は、サービスが変わったときにsol pbcが更新します。以前のバージョンは公開したときのままここに残しているので、引用で示されたバージョンも引き続き読めます。どれもその日付の時点のサービスを説明したもので、書かれていることの一部は、今は当てはまりません。

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.readcurrent = 現在のバージョンを読む（バージョン{ $version }、PDF）

trust.whitepapers.title = ホワイトペーパー - trust.solstone.app
