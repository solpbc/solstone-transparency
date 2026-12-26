trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = { $when }까지 최신으로 선언됨

trust.axis.detail = 세부 정보

trust.axis.freshuntilwhen = { $when }까지 최신

trust.axis.howthiswaschecked = 확인 방법

trust.axis.item = 항목

trust.axis.key = 키

trust.axis.notesha256digestbyteslength = { $length ->
    *[other] { $note } { $tok } { $digest } { $length }바이트
}

trust.axis.raw = 원본

trust.axis.signed = 서명됨

trust.axis.signedwhen = { $when }에 서명됨

trust.axis.stamp = { $when }에 만료됨

trust.axis.verified = 검증됨

trust.axis.verifiedwhen = { $when }에 검증됨

trust.chrome.backto = { $product } 페이지로 돌아가기

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = 이 페이지를 만들 때, v1 릴리스 기록을 v2 루트에 묶는 매니페스트 하나가 검증을 통과하지 못했습니다({ $reason }). 이 확인은 거기서 멈췄으며, 어느 v1 기록에 대한 판정도 아닙니다. 각 기록의 확인 결과는 그 기록의 페이지에 있습니다.

trust.copy.arecordofproductversionwasexpectedbasisandi = { $product } { $version } 버전의 기록이 있을 것으로 예상했지만({ $basis }) 이 기록부에 없습니다. 이는 기록부에 빈 곳이 있다는 뜻이며, 릴리스에 대한 근거가 아닙니다.

trust.copy.asignedvaliditywindowonthisregisterhadpassed = { $date } 기준으로 이 기록부의 서명된 유효 기간 하나가 이미 지났습니다. 그 날짜 이후로는 기록을 다시 확인하지 않았습니다. 이는 sol pbc의 선언이 얼마나 오래되었는지에 대한 설명이며, 어느 기록의 서명에 대한 것도 아닙니다.

trust.copy.eachproductbelowshowswhetherithasasignedrec = 아래 각 제품에는 이 기록부에 서명된 기록(v1 또는 v2)이 있는지가 표시되고, 각 기록에는 그 기록이 다루는 파일이 정확히 나열되어 있습니다. 앱 스토어로 배포하는 앱(ios, android)은 sol pbc의 빌드 결과물 URL도 없고, 여기에 기록도 없습니다. 이는 그 빌드가 전달되는 방식에 대한 사실이며, 빌드 자체에 대한 설명이 아닙니다. 목록에 없는 제품이나 기록이 없는 버전이 있다고 해서 아무것도 릴리스되지 않았다는 근거가 되지는 않습니다. 이 기록부에 해당 기록이 없다는 뜻입니다.

trust.copy.everyrecordonthissiteissignedandyoucanchec = 이 사이트의 모든 기록에는 서명이 있으며, sol pbc가 함께 공개하는 공개 키로 그 서명을 직접 확인할 수 있습니다. 서명이 유효하면 sol pbc가 서명한 뒤로 기록이 변경되지 않았음을 알 수 있습니다. 하지만 서명은 소프트웨어 자체가 안전한지, 설명대로 작동하는지에 대해서는 아무것도 알려 주지 않습니다.

trust.copy.newestrecordedreleaseversionsigneddate = 기록이 있는 최신 릴리스: { $version } ({ $date }에 서명됨)

trust.copy.nonepublishedyet = 아직 공개된 기록 없음

trust.copy.publicationtothisregisterispausedrightnowby = 이 기록부에 기록을 공개하는 일은 지금 일시 중지되어 있습니다. 의도적인 결정이며, 사고나 장애 때문이 아닙니다. sol pbc는 solstone의 모든 앱과 서비스에 걸쳐 하나로 조율된 릴리스를 배포할 때까지 서명된 새 기록을 보류하고 있으며, 그 시점에 공개 여부를 다시 검토합니다. 이미 여기에 공개된 모든 기록은 변경 없이 공개된 상태로 유지되며, 지금 그대로 검증할 수 있습니다.

trust.copy.publishingrecords = 기록 공개 중

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc는 v2 서명 루트를 만들고 v1 릴리스 기록을 그 루트에 묶었습니다. 이 루트 아래에 공개된 릴리스 기록은 아직 없습니다. 모든 v1 기록은 변경 없이 공개된 상태로 유지되며, v1 키로 지금 그대로 검증할 수 있습니다.

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc는 v2 서명 루트를 만들고 { $products }의 v1 릴리스 기록을 그 루트에 묶었습니다. 나머지 v1 릴리스 기록은 아직 묶이지 않았습니다. 이 루트 아래에 공개된 릴리스 기록은 아직 없습니다. 모든 v1 기록은 변경 없이 공개된 상태로 유지되며, v1 키로 지금 그대로 검증할 수 있습니다.

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc는 v2 서명 루트를 만들었습니다. 모든 v1 기록은 변경 없이 공개된 상태로 유지되며, v1 키로 지금 그대로 검증할 수 있습니다.

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc는 v2 서명 루트를 만들었습니다. 이 루트 아래에 공개된 릴리스 기록은 아직 없습니다. 모든 v1 기록은 변경 없이 공개된 상태로 유지되며, v1 키로 지금 그대로 검증할 수 있습니다.

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc는 자사 소프트웨어 중 일부의 서명된 기록을 공개했으며, 모든 소프트웨어의 기록이 있는 것은 아닐 수 있습니다.

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc는 v2 서명 루트 아래에 릴리스 기록을 공개합니다. 첫 번째는 { $product } { $version } 버전입니다. 여기에 기록이 있는 제품은 소프트웨어 페이지에 나와 있습니다.

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = linux용 solstone과 windows용 solstone은 저널과 별개입니다. 이 기록부가 이 둘에 대해 보여 주는 내용은 해당 앱에만 적용됩니다.

trust.copy.solstoneisatrademarkofsolpbc = solstone은 sol pbc의 상표입니다.

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = 현재 sol pbc의 기록부에 windows용 릴리스의 서명된 기록이 없다는 것.

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = 바로 이 빌드 결과물과 그 다이제스트, 릴리스 날짜를 명시한 기록에 sol pbc가 서명했다는 것, 그리고 각 항목이 체인의 바로 앞 항목에 올바르게 연결되어 있다는 것.

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = 이 릴리스의 정확한 빌드 결과물, 다이제스트, 릴리스 날짜를 명시한 기록에 sol pbc가 서명했다는 것.

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = 이름, 크기, 해시가 기록에 적힌 바로 이 빌드 결과물을 sol pbc의 서명 키가 명시된 시각에 증명했다는 것, 그리고 이 항목이 체인의 바로 앞 항목에 올바르게 연결되어 있다는 것.

trust.copy.thatsolstonehasneverbeenreleasedforwindows = solstone이 windows용으로 한 번도 릴리스된 적이 없다는 것.

trust.copy.thattheseareallthejournalversionsweverelease = 이것이 sol pbc가 릴리스한 저널 버전의 전부라는 것, 또는 기록에 있는 버전이 지금 실행 중인 버전이라는 것.

trust.copy.thatthesourcecodewepointtoproducedtheseexac = sol pbc가 가리키는 소스 코드에서 정확히 이 바이트가 만들어졌다는 것(이는 재현 가능한 빌드에 대한 주장이며, sol pbc는 그런 주장을 하지 않습니다), 또는 이것이 현재 설치되어 있거나 다운로드할 수 있는 버전이라는 것.

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = 이것이 sol pbc가 만든 유일한 linux용 릴리스라는 것, 또는 지금 실행 중인 버전이라는 것.

trust.copy.thecommandexited2becauseitcouldntreaditsinp = 명령이 입력을 읽지 못해 종료 코드 2로 끝났습니다. 대개는 고정한 루트 파일을 읽지 못한 경우입니다. 확인이 이루어지지 않은 것이므로, 확인을 통과하지 못한 것과는 다르며 기록에 대한 근거가 되지 않습니다.

trust.copy.thecommandexited2becausethepinnedrootcouldnt = 명령이 고정한 루트를 읽지 못해 종료 코드 2로 끝났습니다. 확인이 이루어지지 않은 것이므로, 확인을 통과하지 못한 것과는 다르며 기록부에 대한 근거가 되지 않습니다.

trust.copy.thecommandprintedacceptedandexited0theregist = 명령이 { $tok } 메시지를 출력하고 종료 코드 0으로 끝났습니다. 가져온 기록부가 고정한 루트가 승인한 키로 서명된 내용과 일치하고, 모든 기록의 바이트가 서명된 설명과 일치하며, 명령을 실행한 시점에 서명된 유효 기간 중 지난 것이 없었다는 뜻입니다.

trust.copy.thecommandprintedacceptedreleaserecordandexit = 명령이 { $tok } 메시지를 출력하고 종료 코드 0으로 끝났습니다. 기록이 고정한 루트를 통해 검증되었고, 기록의 서명이 승인된 키로 확인되었으며, 기록에 명시된 모든 파일을 가져와 기록에 적힌 길이 및 { $tok2 } 값과 일치함을 확인했다는 뜻입니다.

trust.copy.thecommandprintedrejectedwithareasonandexite1 = 명령이 이유와 함께 { $tok } 메시지를 출력하고 종료 코드 1로 끝났습니다. 이유를 읽어 보세요. "{ $tok2 }" 이유는 sol pbc의 서명된 유효 기간 중 하나가 지났다는 뜻입니다(sol pbc의 선언에 대한 사실이며, 어느 기록의 서명에 대한 것도 아닙니다). "{ $tok3 }" 또는 "{ $tok4 }" 이유는 객체를 가져오지 못해 확인이 완료되지 않았다는 뜻입니다. "{ $tok5 }" 이유는 기록부가 아니라 내 컴퓨터에 있는 파일을 가리킵니다. "{ $tok6 }" 이유는 파일을 읽지 못했거나 구문 분석하지 못했다는 뜻입니다. 세부 정보 줄에는 필드 이름이 나오며 파일 이름은 나오지 않을 수도 있으므로, 처음 실행할 때는 저장해 둔 루트 파일부터 확인하세요. 그 밖의 이유는 { $tok7 }에서 제공한 내용이 확인을 통과하지 못했다는 뜻입니다.

trust.copy.thecommandprintedrejectedwithareasonandexite2 = 명령이 이유와 함께 { $tok } 메시지를 출력하고 종료 코드 1로 끝났습니다. 이유를 읽어 보세요. { $tok2 } 이유는 입력한 제품 ID나 버전이 올바른 이름이 아니라는 뜻입니다. { $tok3 } 이유는 그 제품 ID와 버전으로 된 기록이 없다는 뜻이며, 이는 기록부에 빈 곳이 있다는 것이지 릴리스에 대한 근거가 아닙니다. trust-store 관련 이유는 내 컴퓨터에 있는 파일을 가리킵니다. 가져오기 관련 이유는 파일을 가져오지 못해 확인이 완료되지 않았다는 뜻입니다. { $tok4 } 이유의 뜻은 방법 2에서와 같습니다. 여기에 표시된 그대로 명령을 실행했다면, 그 밖의 이유는 제공받은 기록부, 기록 또는 기록에 명시된 파일이 확인을 통과하지 못했다는 뜻입니다.

trust.copy.thedistributedfilesthemselvesarenthostedonthi = 배포되는 파일 자체는 근거 자료를 공개하는 이 사이트에 없습니다. 파일의 이름과 다이제스트는 위의 서명된 기록에 선언되어 있습니다. 파일을 검증하려면 링크를 따라가지 말고, 가지고 있는 파일의 해시를 계산해 여기에 있는 다이제스트와 비교하세요.

trust.copy.theproductsbelowaretheoneswevepublishedatle = 아래 제품은 sol pbc가 서명된 기록을 하나 이상 공개한 제품입니다. 목록에 없는 제품이 있거나, 목록에 있는 제품의 기록된 두 버전 사이에 빈 곳이 있다고 해서 아무것도 릴리스되지 않았다는 근거가 되지는 않습니다. sol pbc의 기록부에 해당 기록이 없다는 뜻이며, 이는 기록부에 대한 사실이지 sol pbc가 배포한 것에 대한 사실이 아닙니다.

trust.copy.therearethreewaystocheckwhatisherev1record = 여기에 있는 것을 확인하는 방법은 세 가지입니다. v1 기록은 minisign과 v1 키로 확인합니다. v2 기록부는 verify-v2로 고정한 v2 루트와 대조해 전체를 확인합니다. v2 기록 하나는 verify-release로 확인하며, 이 명령은 기록 자체의 서명도 검증하고 기록에 명시된 파일도 가져옵니다. 각 기록이 어느 체인에 속하는지는 그 기록의 페이지에 나와 있습니다.

trust.copy.therecordforversiondidnotverifyreasonsonoth = { $version } 버전의 기록이 검증을 통과하지 못했으므로({ $reason }), 그 기록이 주장하는 내용은 여기에 아무것도 표시하지 않습니다.

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = 기록에는 그 기록이 증명하는 것과 증명하지 않는 것이 적혀 있습니다. 아래 두 목록은 서명된 기록의 내용을 글자 그대로 표시한 것입니다.

trust.copy.theregistermovesfromthev1tipprevtothefirst = 기록부는 v1의 마지막 항목인 { $prev } 버전에서 첫 번째 v2 기록인 { $next } 버전으로 넘어갑니다. 그 사이의 버전은 여기에 기록이 없습니다. 이는 이 기록부에 대한 사실이며, 무엇이 릴리스되었는지에 대한 사실이 아닙니다.

trust.copy.theresnorecordhereforthatversionthatisntevi = 그 버전의 기록은 여기에 없습니다. 릴리스되지 않았다는 근거가 아니라, sol pbc의 기록부에 그 버전의 서명된 항목이 없다는 뜻일 뿐입니다.

trust.copy.theresnorecordhereforversionthechainrunsfro = { $version } 버전의 기록은 여기에 없습니다. 체인은 이 버전 없이 { $prev } 버전에서 { $next } 버전으로 이어집니다. 이 기록부에 빈 곳이 있다고 해서 { $version } 버전이 릴리스된 적이 없다는 근거가 되지는 않습니다.

trust.copy.theresnothingatthisaddressheadbacktothetrus = 이 주소에는 아무것도 없습니다. 신뢰 포털 홈으로 돌아가거나, 특정 제품은 소프트웨어 기록부에서 확인하세요.

trust.copy.theselinesarepublishedatmorethanonelocation = 이 줄들은 sol pbc가 관리하는 여러 위치에 공개되어 있으며, 그 위치는 아래에 나열되어 있습니다. 이미 고정한 루트와 대조하기 위한 것이며, 그 자체가 신뢰 루트는 아닙니다. 증인 로그에는 루트 버전마다 sha256 줄이 하나씩 추가됩니다. 키 ID 줄은 그 아래에 있는 모든 sha256 줄에 적용되며, 키 집합이 바뀔 때만 다시 나타납니다.

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = 서명이 확인되었습니다. 바로 이 기록이 sol pbc가 서명한 것과 일치하며, 변경되지 않았습니다.

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = 서명이 확인을 통과하지 못했습니다. 이 사본을 신뢰하지 말고, 어떻게 구했는지 sol pbc에 알려 주세요.

trust.copy.thev1chainofproductclosedatversionitishist = { $product }의 v1 체인은 { $version } 버전에서 종료되었습니다. 이 체인은 이력으로 남아 있으며, 서명도 그대로이고 여전히 v1 키로 검증할 수 있습니다. 그 안의 어떤 것도 다시 서명하거나 옮기지 않았습니다.

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = v1 체인에는 windows용 solstone의 릴리스가 기록된 적이 없으며, 체인이 종료되었으므로 앞으로도 기록되지 않습니다. windows용 solstone의 기록이 생기면 v2 루트 아래에 나타나고 이 페이지에 표시됩니다.

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    *[other] v1 릴리스 기록(객체 { $count }개)은 서명된 매니페스트로 v2 루트에 묶여 있으며, 이 페이지를 만들 때 모두 확인을 통과했습니다.
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    *[other] { $products }의 v1 릴리스 기록(객체 { $count }개)은 이 페이지를 만들 때 확인을 통과한 서명된 매니페스트로 v2 루트에 묶여 있습니다. 나머지 v1 릴리스 기록은 아직 묶이지 않았습니다.
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = 이 페이지를 만들 때 v2 기록부가 검증을 통과하지 못했으므로({ $reason }), v2 기록부의 내용은 여기에 아무것도 표시하지 않습니다. 이는 이 확인에 대한 설명이며, 어느 기록에 대한 것도 아닙니다.

trust.copy.thisfiledescribesthev1chaininthev1chainsow = 이 파일은 v1 체인을 v1 체인 자체의 표현으로 설명하며, 공개된 그대로 표시됩니다.

trust.copy.thisisthesignedrecordofproductversionpublish1 = { $published_utc }에 공개된 { $product } { $version } 버전의 서명된 기록입니다. 이 제품의 별도로 서명된 최신성 포인터는 { $valid_until }까지 유효했습니다. 그 기간은 이미 지났고 이 기록이 속한 v1 체인도 종료되었으므로, 이를 갱신하는 더 새로운 v1 포인터는 없습니다. 기록과 서명은 공개된 그대로 남아 있으며 지금도 검증할 수 있습니다.

trust.copy.thisisthesignedrecordofproductversionpublish2 = { $published_utc }에 공개된 { $product } { $version } 버전의 서명된 기록입니다. 이 제품의 별도로 서명된 최신성 포인터는 { $valid_until }까지 유효했습니다. 그 기간은 이미 지났습니다. 이는 sol pbc가 공개를 일시 중지했기 때문이며, 기록 자체의 문제가 아닙니다. 기록과 서명은 공개된 그대로 남아 있으며 지금도 검증할 수 있습니다.

trust.copy.thisisthev2releaserecordofproductversionsig = { $issued_at }에 서명된 { $product } { $version } 버전의 v2 릴리스 기록입니다. sol pbc가 이 릴리스로 기록한 정확한 최종 바이트를 파일별 URL, 길이, { $tok } 값으로 명시합니다. 기록부는 { $asserted_until }까지 최신으로 선언되어 있습니다.

trust.copy.thiskeyverifieseverysignedrecordpublishedint = 이 키로 이 기록부에 공개된 모든 서명된 기록을 검증합니다.

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = 이 키는 v1 체인만 검증하며, 새로 서명하는 것은 없습니다.

trust.copy.thispageisaboutproductthesolstoneappthejour = 이 페이지는 solstone 앱인 { $product }에 대한 것입니다. 저널은 별개의 제품이며 자체 기록이 있습니다.

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = 이 기록부에는 { $products }의 기록도 있습니다. 이 신뢰 포털에는 아직 해당 페이지가 없으므로, 대신 원본 기록으로 연결합니다.

trust.copy.thisregisterhasnosignedrecordsforawindowsre = 이 기록부에는 windows용 릴리스의 서명된 기록이 없습니다. 이는 sol pbc가 이 기록부에 무엇을 공개했는지에 대한 사실이며, solstone이 windows에서 실행되는지에 대한 주장이 아닙니다. 여기에 기록이 하나도 없다는 것은 sol pbc가 아직 기록하지 않았다는 뜻이지, 기록할 릴리스가 없다는 뜻이 아닙니다.

trust.copy.thisregisterholdsav2releaserecordofproductv1 = 이 기록부에는 { $issued_at }에 서명된 { $product } { $version } 버전의 v2 릴리스 기록이 있습니다.

trust.copy.thisregisterholdsav2releaserecordofproductv2 = 이 기록부에는 { $issued_at }에 서명된 { $product } { $version } 버전의 v2 릴리스 기록이 있습니다. { $product }의 v1 이력은 변경 없이 아래에 남아 있으며, 여전히 v1 키로 검증할 수 있습니다.

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    *[other] 이 기록부에는 solstone의 linux용 릴리스에 대한 서명된 기록이 { $count }개 있습니다. 가장 최근 기록은 { $date }에 공개된 { $version } 버전입니다.
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = 이 기록부에는 solstone의 windows용 릴리스에 대한 서명된 기록이 없습니다.

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app은 sol pbc가 자사 소프트웨어에 대해 공개한 내용을 쉬운 말로 설명하는 곳입니다. 서명된 실제 기록은 transparency.solstone.app에 있으며, 이 사이트는 그 기록을 차근차근 설명하고 원본으로 곧바로 연결합니다. 여기의 내용이 transparency.solstone.app의 기록과 다르다면, 그 기록을 믿으세요.

trust.copy.v1chainclosedatversionnov2recordinthisregi = v1 체인은 { $version } 버전에서 종료됨 · 이 기록부에 v2 기록 없음

trust.copy.v1chainclosedatversionv2registernotchecked = v1 체인은 { $version } 버전에서 종료됨 · v2 기록부는 확인하지 않음

trust.copy.v1onlynonewsignatures = v1 전용, 새 서명 없음

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = v2 기록은 verify-v2로 확인합니다. 이 명령은 기록부 전체를 고정해 둔 sol pbc의 v2 서명 루트 사본과 대조합니다. 확인을 통과하면, 가져온 기록부가 고정한 루트가 승인한 키로 서명된 내용과 일치하고, 모든 기록의 바이트가 서명된 설명과 일치하며, 명령을 실행한 시점에 sol pbc의 서명된 유효 기간 중 지난 것이 없었음을 알 수 있습니다. 이 명령은 기록 자체의 서명을 검증하지 않습니다. 그 확인은 아래의 방법 3에서 합니다. 고정한 루트가 올바른 루트인지도 알려 주지 않으므로, 키 페이지에 나열된 증인 로그 줄과 직접 비교해야 합니다. 그리고 이 확인은 기록부에 대한 것일 뿐, 기록에 명시된 소프트웨어에 대한 것이 아닙니다.

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release는 v2 기록 하나를 확인합니다. 고정한 루트에서 출발해 기록부를 거쳐 기록까지 따라가고, 기록 자체의 서명을 기록부가 승인한 서명 키와 대조한 다음, 기록에 명시된 모든 파일을 기록에 적힌 URL에서 가져와 받은 바이트를 기록에 적힌 길이 및 sha256 값과 비교합니다. 확인을 통과하면, 그 순간 제공받은 파일이 sol pbc가 그 릴리스로 기록한 바이트임을 알 수 있습니다. 소프트웨어가 안전한지, 이미 가지고 있는 빌드가 이 바이트와 같은지는 알려 주지 않습니다. 가지고 있는 사본의 sha256 값을 기록에 있는 값과 직접 비교하세요.

trust.copy.wecouldntcompletethecheckusuallyanetworkora = 확인을 완료하지 못했습니다. 대개 sol pbc 쪽의 네트워크나 가용성 문제입니다. 확인을 통과하지 못한 것과는 다르며, 기록이 잘못되었다는 근거가 아닙니다.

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

trust.diag.operatordecision2026081218 = 운영자 결정, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = 운영자 결정, 2026-08-12/18: 의도적으로 공개를 일시 중지함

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
    *[other] 아래에 정확한 링크 { $count }개
}

trust.home.registerrow = { $state ->
    *[empty] 공개 일시 중지됨 · 이 기록부에 기록 없음
     [hasrecord] 공개 일시 중지됨 · 기록이 있는 최신 릴리스: { $version } ({ $date }에 공개됨)
}

trust.home.verifylead = { $lead ->
    *[v1] 기록을 직접 검증하는 방법
     [v2] 여기에 있는 것을 직접 검증하는 방법
}

trust.keys.linklabel = { $label ->
    *[v1] 공개 키
     [v2] 서명 키
}

trust.keys.namedasexpectedatbuildtime = 빌드 시점에 예상 기록으로 지정됨

trust.keys.rootintro = { $key_count ->
    *[other] sol pbc의 v2 서명 루트, { $root_version } 버전입니다. 키 ID { $key_count }개 중 { $threshold }개가 서명해야 합니다. 매년 갱신하며, 갱신한 뒤에도 이전의 모든 증인 로그 줄은 공개된 상태로 유지됩니다.
}

trust.keys.thepinnedrootinthepublicverifierrepository = 공개 검증 도구 저장소의 고정된 루트

trust.keys.thewitnesslogonsolpbcorg = solpbc.org의 증인 로그

trust.page.aboutthisregister = 이 기록부 소개

trust.page.aboutthisregistertrustsolstoneapp = 이 기록부 소개 — trust.solstone.app

trust.page.acceptedexit0 = { $tok }, 종료 코드 0

trust.page.acceptedreleaserecordexit0 = { $tok }, 종료 코드 0

trust.page.active = 활성

trust.page.algorithm = 알고리즘

trust.page.authorizationpolicy = 승인 정책

trust.page.backtothesoftwareregister = 소프트웨어 기록부로 돌아가기

trust.page.breadcrumb = 탐색 경로

trust.page.buildandverificationreportid = 빌드 및 검증 보고서, { $id }

trust.page.chainledgerderived = 체인 원장 (파생)

trust.page.chainposition = 체인 위치

trust.page.confidentialprocessingappliance = 기밀 컴퓨팅 장비

trust.page.confidentialprocessingappliancerecord1630bf4pub = 기밀 컴퓨팅 장비 기록, 1630bf4: 공개됨

trust.page.confidentialprocessingappliancerecord8bd8173pub = 기밀 컴퓨팅 장비 기록, 8bd8173: 공개됨

trust.page.confidentialprocessingappliancerecord8e4291dpub = 기밀 컴퓨팅 장비 기록, 8e4291d: 공개됨

trust.page.confidentialprocessingappliancerecord9968c21pub = 기밀 컴퓨팅 장비 기록, 9968c21: 공개됨

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (보안 백서, PDF)

trust.page.couldnotrunexit2 = 실행하지 못함, 종료 코드 2

trust.page.curlorfetchfails = curl 또는 파일 가져오기 실패

trust.page.degraded = 일부 작동하지 않음

trust.page.ed25519 = ed25519

trust.page.entrysha256 = 항목 sha256

trust.page.entrysignature = 항목 서명

trust.page.expectedrecordmissing = 예상한 기록 없음

trust.page.fingerprint = 키 지문

trust.page.footer = 바닥글

trust.page.freshnessassertion = 최신성 선언

trust.page.fullpublickeytext = 공개 키 전체 텍스트

trust.page.godeeper = 더 깊이 알아보기

trust.page.home = 홈

trust.page.immutableentry = 변경할 수 없는 항목

trust.page.issuedat = 발행 시각

trust.page.issuetime = 발행 시각

trust.page.keys = 키

trust.page.keystrustsolstoneapp = 키 — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = 기록이 있는 최신 버전

trust.page.latestrecordedrelease = 기록이 있는 최신 릴리스

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = 기본 탐색 메뉴

trust.page.minisignsignatureovertheentry = 항목에 대한 minisign 서명

trust.page.minisignsignatureoverthepointer = 포인터에 대한 minisign 서명

trust.page.missingsubject = 서명 대상 없음

trust.page.mutablelatestpointer = 변경 가능한 최신 항목 포인터

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } 및 { $last }

trust.page.nativeproofreceipts = 플랫폼별 동작 확인 증빙

trust.page.noevidenceobjectatname = { $name } 위치에 근거 객체 없음

trust.page.nopublishdate = 공개일 없음

trust.page.norecord = 기록 없음

trust.page.norecordatthisversion = 이 버전의 기록 없음

trust.page.norecordatthisversiontrustsolstoneapp = 이 버전의 기록 없음 — trust.solstone.app

trust.page.norecordsinthisregister = 이 기록부에 기록 없음

trust.page.norecordwasconstructedforthisproduct = 이 제품에 대해 구성된 기록 없음

trust.page.notarawlink = 원본 링크 아님

trust.page.notcheckedbecausethetipentryitselfcouldnotb = 마지막 항목 자체를 구성하지 못해 확인하지 않음

trust.page.notfoundtrustsolstoneapp = 찾을 수 없음 — trust.solstone.app

trust.page.outcome = 결과

trust.page.pinnedroot = 고정한 루트

trust.page.pointersignature = 포인터 서명

trust.page.policysha256 = 정책 sha256

trust.page.product = 제품

trust.page.products = 제품

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = 원본 근거 자료

trust.page.rawkeyfile = 원본 키 파일

trust.page.rawrootfile = 원본 루트 파일

trust.page.readingtheresult = 결과 읽는 법

trust.page.record = 기록

trust.page.recordedbytes = 기록된 바이트

trust.page.recordproduct = 기록의 제품

trust.page.rejectedexit11 = { $tok }, 종료 코드 1

trust.page.rejectedexit12 = { $tok }, 종료 코드 1

trust.page.releasemanifests = 릴리스 매니페스트

trust.page.releaserecord = 릴리스 기록

trust.page.retired = 더 이상 쓰지 않음

trust.page.rootfilesha256 = 루트 파일 sha256

trust.page.rootkeyids = 루트 키 ID

trust.page.rootversion = 루트 버전

trust.page.seqseqgenesis = { $tok } { $seq } 첫 항목

trust.page.seqseqpreviousversion = { $tok } { $seq }, 이전 버전: { $version }

trust.page.sha256digestlengthbytes = { $length ->
    *[other] { $tok } { $digest } · { $length }바이트
}

trust.page.signaturefailstoverify = 서명이 검증을 통과하지 못함

trust.page.signatureverifies = 서명이 검증을 통과함

trust.page.signedledgerentry = 서명된 원장 항목

trust.page.signedpointer = 서명된 포인터

trust.page.signedrecorddsseenvelopeinside = 서명된 기록 (안에 DSSE 엔벌로프 포함)

trust.page.signerkeyids = 서명자 키 ID

trust.page.signingkey = 서명 키

trust.page.signingkeyset = 서명 키 집합

trust.page.signingthreshold = 필요한 서명 수

trust.page.skiptocontent = 본문으로 건너뛰기

trust.page.software = 소프트웨어

trust.page.softwarepublicationregistersummary = 소프트웨어 공개 기록부 요약

trust.page.softwareregister = 소프트웨어 기록부

trust.page.softwaretrustsolstoneapp = 소프트웨어 — trust.solstone.app

trust.page.state = { $state }

trust.page.status = 상태

trust.page.subject = 서명 대상

trust.page.targetpath = 대상 경로

trust.page.targetsha256 = 대상 sha256

trust.page.technicalfields = 기술 필드

trust.page.thecommand = 명령

trust.page.thederivedchainledger = 파생된 체인 원장

trust.page.thejournalsrecords = 저널의 기록

trust.page.theregisterataglance = 한눈에 보는 기록부

trust.page.thesoftwareregister = 소프트웨어 기록부

trust.page.thisisnotastatementaboutanyrecordtherawevi = 이는 어느 기록에 대한 설명도 아닙니다. 원본 근거 자료는 transparency.solstone.app에 그대로 있습니다.

trust.page.thisportalcannotpresentcollidingrecords = 이 신뢰 포털은 충돌하는 기록을 표시할 수 없습니다

trust.page.thisportalcannotpresentcollidingrecordstrusts = 이 신뢰 포털은 충돌하는 기록을 표시할 수 없습니다 — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = 이 신뢰 포털은 지금 기록부를 표시할 수 없습니다

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = 이 기록을 구성하지 못했습니다. 실패한 본문의 필드는 하나도 표시하지 않습니다.

trust.page.thresholdofkeycount = { $key_count }개 중 { $threshold }개

trust.page.timestamprole = 타임스탬프 역할

trust.page.trustportalhome = 신뢰 포털 홈

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = 기록 두 개가 같은 경로로 확인되었습니다: { $left } { $left_version }, { $right } { $right_version }. 둘 다 표시하지 않습니다.

trust.page.unavailable = 사용할 수 없음

trust.page.unavailablereason = 사용할 수 없음: { $reason }

trust.page.unavailabletrustsolstoneapp = 사용할 수 없음 — trust.solstone.app

trust.page.v1tiptofirstv2record = v1의 마지막 항목에서 첫 번째 v2 기록까지

trust.page.valid = 유효함

trust.page.verify = 검증

trust.page.verifyarecordyourself = 기록을 직접 검증하세요

trust.page.verifythisrecordyourself = 이 기록을 직접 검증하세요

trust.page.verifytrustsolstoneapp = 검증 — trust.solstone.app

trust.page.verifywhatishereyourself = 여기에 있는 것을 직접 검증하세요

trust.page.versionversion = { $version } 버전

trust.page.viewproduct = { $product } 보기

trust.page.wedonthaveapageatthataddress = 그 주소에는 페이지가 없습니다

trust.page.whatitmeans = 의미

trust.page.whatthisdoesnotprove = 증명하지 않는 것

trust.page.whatthisproves = 증명하는 것

trust.page.whycoverageisstatednotimplied = 기록 범위를 암시하지 않고 명시하는 이유

trust.page.windows = windows

trust.picker.browser = 브라우저 언어

trust.picker.current = 언어: { $language }

trust.picker.label = 언어

trust.product.recordunavailable = { $version } 버전의 기록을 확인하지 못했으므로({ $reason }), 그 기록이 주장하는 내용은 여기에 아무것도 표시하지 않습니다.

trust.product.summaryempty = 이 기록부에는 { $product }의 서명된 기록이 없습니다.

trust.product.summaryfailed = 이 기록부에서 { $product }의 기록을 하나도 구성하지 못했습니다.

trust.product.summaryjournalcount = { $count ->
    *[other] 이 기록부에는 solstone의 저널 릴리스에 대한 서명된 기록이 { $count }개 있습니다. 가장 최근 기록은 { $date }에 공개된 { $version } 버전입니다.
}

trust.product.summarynov1v2unchecked = 목록에 { $product }의 v1 기록이 없습니다. v2 기록부는 확인하지 못했습니다.

trust.product.summarynovalidv2 = 목록에 { $product }의 v1 기록이 없습니다. 아래 v2 항목을 확인하세요.

trust.product.summarytipfailed = 이 기록부에서 { $product }의 최신 기록을 구성하지 못했습니다.

trust.product.summarytipinvalid = 이 페이지를 만들 때 { $product }의 기록({ $version })이 검증을 통과하지 못했습니다. 이유는 아래의 검증 항목을 확인하세요.

trust.product.summarytipunavailable = 이 페이지를 만들 때 { $product }의 기록({ $version })을 확인하지 못했습니다. 이유는 아래의 검증 항목을 확인하세요.

trust.product.summaryv1failed = 이 기록부에서 { $product }의 v1 기록 하나를 구성하지 못했습니다.

trust.product.versionsummaryfresh = { $published_utc }에 공개된 { $product } { $version } 버전의 서명된 기록입니다. 이 제품의 별도로 서명된 최신성 포인터는 { $valid_until }까지 유효합니다. 이 페이지를 만들 때 기록과 서명이 검증을 통과했습니다.

trust.product.versionsummaryinvalid = 이 페이지를 만들 때 { $product } { $version } 버전의 이 항목이 검증을 통과하지 못했습니다. 이유는 아래의 검증 항목을 확인하세요.

trust.product.versionsummaryunavailable = 이 페이지를 만들 때 { $product } { $version } 버전의 이 항목을 확인하지 못했습니다. 이유는 아래의 검증 항목을 확인하세요.

trust.software.journalplatforms = 저널의 가장 최근 기록인 { $version } 버전에는 { $platforms }용 파일이 명시되어 있습니다.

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

trust.vocab.afiledidnotmatchitssigneddescription = 파일이 서명된 설명과 일치하지 않음

trust.vocab.afiledidnotparse = 파일을 구문 분석하지 못함

trust.vocab.anolderversionwasservedthanonealreadyseen = 이미 확인한 것보다 오래된 버전이 제공됨

trust.vocab.asignaturedidnotcheckout = 서명이 확인을 통과하지 못함

trust.vocab.asserteduntil = 최신성 선언 기한

trust.vocab.av1objectdidnotmatchthemanifest = v1 객체가 매니페스트와 일치하지 않음

trust.vocab.couldnotbechecked = 확인하지 못함

trust.vocab.didnotverify = 검증을 통과하지 못함

trust.vocab.evidencefreshness = 근거의 최신성

trust.vocab.expired = 만료됨

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = 원하는 릴리스의 원본 근거 자료 표에서 ledger-entry.json, ledger-entry.json.minisig, 그리고 /keys/에 이름이 나온 고정된 키 파일을 다운로드하세요. 그런 다음 아래 명령을 실행하세요:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = 정책에 서명 키가 침해된 것으로 표시되어 있음

trust.vocab.method1av1recordwithminisign = 방법 1: v1 기록, minisign 사용

trust.vocab.method2thev2registerwithverifyv2 = 방법 2: v2 기록부, verify-v2 사용

trust.vocab.method3onev2recordwithverifyrelease = 방법 3: v2 기록 하나, verify-release 사용

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = 아직 기록 없음

trust.vocab.notattempted = 시도하지 않음

trust.vocab.nottimebound = 기한 없음

trust.vocab.oneofitssignedvaliditywindowshadpassed = 서명된 유효 기간 하나가 지남

trust.vocab.partoftheregistercouldnotbefetchedorchecked = 기록부의 일부를 가져오거나 확인하지 못함

trust.vocab.paused = 일시 중지됨

trust.vocab.publication = 공개

trust.vocab.rebuild = 다시 빌드

trust.vocab.register = ▤ 기록부

trust.vocab.releasetimeline = 릴리스 타임라인

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = /keys/에 링크된 원본 루트 파일을 1바이트도 바꾸지 말고 그대로 tuf-root.json으로 저장하세요. 저장한 이 사본이 고정한 루트입니다. 사용하기 전에 증인 로그와 대조하세요. 사본의 signed.version 값이 적힌 sha256 줄을 찾아, 그 줄의 다이제스트가 사본 바이트의 sha256 값과 일치하는지 확인하세요. 사본이 루트 역할에 나열한 키 ID가 그 줄 위의 가장 가까운 키 ID 줄과 일치하는지도 확인하세요. 그런 다음 더 높은 버전의 줄이 나오지 않는지 확인하세요. 로그에는 이전 버전의 줄이 모두 남지만 고정한 사본에는 한 버전만 있기 때문입니다. 그런 다음 아래 명령을 실행하세요:

trust.vocab.signaturedidnotverify = 서명이 검증을 통과하지 못함

trust.vocab.signed = ✓ 서명됨

trust.vocab.signingkeys = 서명 키

trust.vocab.solpbcsays = ◆ sol pbc의 설명

trust.vocab.solstoneforlinux = linux용 solstone

trust.vocab.solstoneformacos = macos용 solstone

trust.vocab.solstonefortmux = solstone for tmux

trust.vocab.solstoneforwindows = windows용 solstone

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = 확인 도구 자체의 저장된 상태를 다시 읽지 못함

trust.vocab.thecheckreportedreason = 확인 결과: "{ $reason }"

trust.vocab.thejournal = 저널

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = 기록에 무엇으로 공개되었는지 나와 있지 않음

trust.vocab.therootsrolesetupdidnotcheckout = 루트의 역할 설정이 확인을 통과하지 못함

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = 이 기록에 승인된 서명 키가 아님

trust.vocab.thev1signingkey = v1 서명 키

trust.vocab.thev2signingroot = v2 서명 루트

trust.vocab.thewitnessloglinesforthisroot = 이 루트의 증인 로그 줄

trust.vocab.thisisthesignedrecordofproductversionpublish1 = { $published_utc }에 공개된 { $product } { $version } 버전의 서명된 기록입니다. v1 체인의 마지막 항목이 아니므로 자체 최신성 기간이 없습니다. 최신성 기간은 체인의 마지막 항목에만 있습니다. 서명은 공개된 그대로 남아 있으며 지금도 검증할 수 있습니다.

trust.vocab.thisisthesignedrecordofproductversionpublish2 = { $published_utc }에 공개된 { $product } { $version } 버전의 서명된 기록입니다. 이 항목처럼 새 항목으로 대체된 항목에는 자체 최신성 기간이 지정되지 않습니다. 별도로 서명된 최신성 선언은 체인의 현재 마지막 항목에만 있습니다. 이 항목 자체의 서명은 공개된 그대로 남아 있으며 지금도 독립적으로 검증할 수 있습니다.

trust.vocab.thisisthesignedrecordofproductversionpublish3 = { $published_utc }에 공개된 { $product } { $version } 버전의 서명된 기록입니다. 체인의 현재 마지막 항목이지만, 별도로 서명된 최신성 포인터를 확인하지 못했습니다({ $reason }). 이는 이 확인에 대한 설명이며, 항목 자체의 서명에 대한 것이 아닙니다. 항목의 서명은 공개된 그대로 남아 있으며 지금도 독립적으로 검증할 수 있습니다.

trust.vocab.thispageshowsonefactratherthanfourseparatea = 이 페이지는 네 가지 축을 따로 보여 주는 대신 한 가지 사실만 보여 줍니다. 기록이 없으므로 최신성 기간도, 검증할 것도, 다시 빌드할 것도 없습니다.

trust.vocab.thisportalisforallofsolstonenotonlythejour = 이 신뢰 포털은 저널만이 아니라 solstone 전체를 위한 것입니다. 제품은 sol pbc가 릴리스 기록을 공개하는 대로 여기에 나열되며, 목록에 있지만 기록이 없는 제품에는 그 사실이 표시됩니다.

trust.vocab.v1record = v1 기록

trust.vocab.v1releasetimelineclosedchain = v1 릴리스 타임라인 (종료된 체인)

trust.vocab.v2record = v2 기록

trust.vocab.v2registernotchecked = v2 기록부는 확인하지 않음

trust.vocab.v2releaserecords = v2 릴리스 기록

trust.vocab.verification = 검증

trust.vocab.verifier = ⟳ 검증 도구

trust.vocab.whattherecordsaysitproves = 기록이 증명한다고 밝힌 것

trust.vocab.whatthev1recordsdonotprove = v1 기록이 증명하지 않는 것

trust.vocab.whatthev1recordsprove = v1 기록이 증명하는 것

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = 고정해 둔 tuf-root.json을 그대로 사용하되, 기록을 표시 이름이 아니라 기록의 경로 software/PRODUCT/VERSION에 나오는 제품 ID와 버전으로 지정한 다음 아래 명령을 실행하세요:

trust.whitepapers.columndescribes = 서비스 설명 기준일

trust.whitepapers.columnpublished = 공개일

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.columnversion = 버전

trust.whitepapers.currentversion = { $version } (현재)

trust.whitepapers.footnote = { $version } 버전이 첫 번째 공개 버전입니다. 사본을 확인하려면 사본의 SHA-256 값을 여기에 있는 값과 비교하세요.

trust.whitepapers.heading = 백서

trust.whitepapers.homelink = 이 백서의 모든 공개 버전

trust.whitepapers.lead = 서비스가 바뀌면 sol pbc는 이 백서를 업데이트합니다. 이전 버전은 공개한 그대로 여기에 남아 있으므로, 인용에 적힌 버전을 지금도 읽을 수 있습니다. 각 버전은 해당 날짜 기준의 서비스를 설명하며, 그 내용 중 일부는 더 이상 사실이 아닙니다.

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.readcurrent = 현재 버전 읽기 ({ $version } 버전, PDF)

trust.whitepapers.title = 백서 — trust.solstone.app
