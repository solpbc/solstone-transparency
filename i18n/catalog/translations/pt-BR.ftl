trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = afirmado até { $when }

trust.axis.detail = detalhe

trust.axis.freshuntilwhen = atual até { $when }

trust.axis.howthiswaschecked = como isto foi verificado

trust.axis.item = item

trust.axis.key = chave

trust.axis.notesha256digestbyteslength = { $length ->
     [one] { $note } { $tok } { $digest } byte { $length }
    *[other] { $note } { $tok } { $digest } bytes { $length }
     [many] { $note } { $tok } { $digest } bytes { $length }
}

trust.axis.raw = bruto

trust.axis.signed = assinado

trust.axis.signedwhen = assinado { $when }

trust.axis.stamp = expirado { $when }

trust.axis.verified = verificado

trust.axis.verifiedwhen = verificado { $when }

trust.chrome.backto = voltar para { $product }

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = um manifesto que vincula os registros de versão v1 à raiz v2 não passou na verificação quando esta página foi construída ({ $reason }); a verificação parou ali, e isso não é um veredito sobre nenhum registro v1; a verificação de cada registro está na página dele.

trust.copy.arecordofproductversionwasexpectedbasisandi = um registro de { $product } { $version } era esperado ({ $basis }) e não está neste registro público. isso é uma lacuna no registro público, não uma evidência sobre a versão.

trust.copy.asignedvaliditywindowonthisregisterhadpassed = uma janela de validade assinada neste registro público já tinha passado em { $date }; os registros não foram verificados de novo depois dessa data. isso é uma afirmação sobre a idade da asserção de sol pbc, não sobre a assinatura de nenhum registro.

trust.copy.eachproductbelowshowswhetherithasasignedrec = cada produto abaixo mostra se tem um registro assinado neste registro público, v1 ou v2, e cada registro lista os arquivos exatos que cobre. apps distribuídos pelas lojas (ios, android) não têm url de artefato de sol pbc e não têm registro aqui; isso é um fato sobre como esses builds são entregues, não uma afirmação sobre eles. um produto que não está na lista, ou uma versão sem registro, não é evidência de que nada foi publicado. significa que este registro público não tem um registro para ele.

trust.copy.everyrecordonthissiteissignedandyoucanchec = cada registro neste site é assinado, e você pode verificar essa assinatura por conta própria com a chave pública que publicamos junto dele. uma assinatura válida diz que o registro não foi alterado desde que o assinamos; não diz nada sobre o software em si ser seguro ou se comportar como foi descrito.

trust.copy.newestrecordedreleaseversionsigneddate = versão registrada mais recente { $version } (assinada em { $date })

trust.copy.nonepublishedyet = nada publicado ainda

trust.copy.publicationtothisregisterispausedrightnowby = a publicação neste registro público está em pausa agora, por uma decisão deliberada, não por um incidente nem por uma queda. sol pbc está segurando novos registros assinados até publicarmos uma versão coordenada em cada superfície do solstone, e vamos reavaliar a publicação nesse momento. cada registro já publicado aqui continua publicado, sem alteração, e verificável exatamente como está.

trust.copy.publishingrecords = publicando registros

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc criou a raiz de assinatura v2 e vinculou os registros de versão v1 a ela. nenhum registro de versão foi publicado sob ela ainda. cada registro v1 continua publicado, sem alteração, e verificável exatamente como está, com a chave v1.

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc criou a raiz de assinatura v2 e vinculou a ela os registros de versão v1 de { $products }; o restante dos registros de versão v1 ainda não está vinculado. nenhum registro de versão foi publicado sob ela ainda. cada registro v1 continua publicado, sem alteração, e verificável exatamente como está, com a chave v1.

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc criou a raiz de assinatura v2. cada registro v1 continua publicado, sem alteração, e verificável exatamente como está, com a chave v1.

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc criou a raiz de assinatura v2. nenhum registro de versão foi publicado sob ela ainda. cada registro v1 continua publicado, sem alteração, e verificável exatamente como está, com a chave v1.

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc publicou registros assinados de parte do seu software, não necessariamente de todo ele.

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc publica registros de versão sob a raiz de assinatura v2. o primeiro é { $product } { $version }. a página de software lista quais produtos têm registros aqui.

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = o solstone para linux e o solstone para windows são separados do diário; o que este registro público mostra sobre eles é só sobre esses apps.

trust.copy.solstoneisatrademarkofsolpbc = solstone é uma marca de sol pbc.

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = que o nosso registro público atualmente não tem um registro assinado de uma versão para windows.

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = que sol pbc assinou um registro nomeando estes artefatos exatos, os digests deles e a data da versão, e que cada entrada está ligada corretamente à anterior na cadeia.

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = que sol pbc assinou um registro nomeando os artefatos exatos desta versão, os digests e a data da versão.

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = que a chave de assinatura de sol pbc atestou estes artefatos exatos, nomeados, com tamanho e com hash no registro, na hora declarada, e que esta entrada está ligada corretamente à anterior na cadeia.

trust.copy.thatsolstonehasneverbeenreleasedforwindows = que o solstone nunca foi publicado para windows.

trust.copy.thattheseareallthejournalversionsweverelease = que estas são todas as versões do diário que publicamos, ou que a versão registrada é a que você está executando agora.

trust.copy.thatthesourcecodewepointtoproducedtheseexac = que o código-fonte que indicamos produziu estes bytes exatos (essa é uma alegação de build reproduzível que não fazemos), ou que esta é a versão instalada agora ou disponível para baixar.

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = que esta é a única versão para linux que fizemos, ou que é a que você está executando agora.

trust.copy.thecommandexited2becauseitcouldntreaditsinp = o comando saiu com 2 porque não conseguiu ler as entradas, na maior parte das vezes o arquivo da raiz fixada; a verificação não aconteceu, o que é diferente de uma verificação que falhou e não é evidência sobre o registro.

trust.copy.thecommandexited2becausethepinnedrootcouldnt = o comando saiu com 2 porque a raiz fixada não pôde ser lida; a verificação não aconteceu, o que é diferente de uma verificação que falhou e não é evidência sobre o registro público.

trust.copy.thecommandprintedacceptedandexited0theregist = o comando imprimiu { $tok } e saiu com 0: o registro público que você buscou confere com o que foi assinado pelas chaves que a sua raiz fixada autoriza, os bytes de cada registro conferem com a descrição assinada, e nenhuma janela de validade assinada tinha passado quando você executou.

trust.copy.thecommandprintedacceptedreleaserecordandexit = o comando imprimiu { $tok } e saiu com 0: o registro foi verificado pela sua raiz fixada, a assinatura conferiu com uma chave autorizada, e cada arquivo que ele nomeia foi obtido e conferiu com o tamanho registrado e com o { $tok2 }.

trust.copy.thecommandprintedrejectedwithareasonandexite1 = o comando imprimiu { $tok } com um motivo e saiu com 1; leia o motivo. "{ $tok2 }" significa que uma das janelas de validade assinadas de sol pbc passou (um fato sobre a asserção de sol pbc, não sobre a assinatura de nenhum registro). "{ $tok3 }" ou "{ $tok4 }" significa que um objeto não pôde ser obtido e a verificação não terminou. "{ $tok5 }" aponta para um arquivo na sua máquina, não para o registro público; "{ $tok6 }" significa que um arquivo não pôde ser lido ou não pôde ser interpretado; a linha de detalhe nomeia o campo, nem sempre o arquivo, então na primeira execução verifique primeiro o arquivo da raiz que você salvou. qualquer outro motivo significa que o que { $tok7 } serviu não conferiu.

trust.copy.thecommandprintedrejectedwithareasonandexite2 = o comando imprimiu { $tok } com um motivo e saiu com 1; leia o motivo. { $tok2 } significa que o id de produto ou a versão que você digitou não é um nome válido; { $tok3 } significa que não existe registro sob esse id de produto e essa versão, o que é uma lacuna no registro público, não uma evidência sobre uma versão. um motivo de trust-store aponta para um arquivo na sua máquina. um motivo sobre uma busca significa que um arquivo não pôde ser recuperado e a verificação não terminou. { $tok4 } significa o que significa no método 2. qualquer outro motivo, com o comando impresso aqui, significa que o registro público, o registro ou um arquivo que ele nomeia não conferiu como foi servido a você.

trust.copy.thedistributedfilesthemselvesarenthostedonthi = os arquivos distribuídos em si não estão hospedados nesta superfície de evidência. os nomes e os digests estão declarados no registro assinado acima. verifique-os calculando o hash do arquivo que você tem e comparando com o digest aqui, não seguindo um link.

trust.copy.theproductsbelowaretheoneswevepublishedatle = os produtos abaixo são aqueles para os quais publicamos pelo menos um registro assinado. um produto que não está na lista, ou uma lacuna entre duas versões registradas de um produto que está, não é evidência de que nada foi publicado. significa que o nosso registro público não tem um registro para ele, o que é um fato sobre o nosso registro público, não sobre o que publicamos.

trust.copy.therearethreewaystocheckwhatisherev1record = há três maneiras de verificar o que está aqui. os registros v1 são verificados com minisign e a chave v1; o registro público v2 é verificado inteiro com verify-v2 contra a raiz v2 fixada; um registro v2 é verificado com verify-release, que também abre a própria assinatura do registro e obtém os arquivos que ele nomeia. a página de cada registro diz a qual cadeia ele pertence.

trust.copy.therecordforversiondidnotverifyreasonsonoth = o registro de { $version } não passou na verificação ({ $reason }), então nada do que ele alega aparece aqui.

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = o registro declara o que prova e o que não prova; as duas listas abaixo são renderizadas a partir do registro assinado, palavra por palavra.

trust.copy.theregistermovesfromthev1tipprevtothefirst = o registro público vai da ponta v1, { $prev }, ao primeiro registro v2, { $next }. as versões entre os dois não têm registro aqui; isso é um fato sobre este registro público, não sobre o que foi publicado.

trust.copy.theresnorecordhereforthatversionthatisntevi = não há registro aqui para essa versão. isso não é evidência de que ela não foi publicada, só de que o nosso registro público não tem uma entrada assinada para ela.

trust.copy.theresnorecordhereforversionthechainrunsfro = não há registro aqui para { $version }; a cadeia vai de { $prev } a { $next } sem ela, e uma lacuna neste registro público não é evidência de que { $version } nunca foi publicada.

trust.copy.theresnothingatthisaddressheadbacktothetrus = não há nada neste endereço. volte ao início do portal de confiança, ou consulte o registro público de software para um produto específico.

trust.copy.theselinesarepublishedatmorethanonelocation = estas linhas são publicadas em mais de um lugar que sol pbc controla, listados abaixo; elas são uma contraprova de uma raiz que você já fixou, não uma raiz de confiança em si. no log testemunha, cada versão da raiz acrescenta uma linha sha256, e a linha de id de chave cobre cada linha sha256 abaixo dela, reaparecendo só quando o conjunto de chaves muda.

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = a assinatura confere. este registro exato corresponde ao que assinamos e não foi alterado.

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = a assinatura não confere. não confie nesta cópia, e nos conte como você a obteve.

trust.copy.thev1chainofproductclosedatversionitishist = a cadeia v1 de { $product } fechou em { $version }. ela faz parte do histórico, ainda assinada e ainda verificável com a chave v1; nada nela foi reassinado ou movido.

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = a cadeia v1 não registrou nenhuma versão do solstone para windows e está fechada, então nunca vai registrar uma. qualquer registro do solstone para windows vai aparecer sob a raiz v2 e esta página vai mostrá-lo.

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
     [one] os registros de versão v1 ({ $count } objeto) estão vinculados à raiz v2 por manifestos assinados, e cada um deles conferiu quando esta página foi construída.
    *[other] os registros de versão v1 ({ $count } objetos) estão vinculados à raiz v2 por manifestos assinados, e cada um deles conferiu quando esta página foi construída.
     [many] os registros de versão v1 ({ $count } de objetos) estão vinculados à raiz v2 por manifestos assinados, e cada um deles conferiu quando esta página foi construída.
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
     [one] os registros de versão v1 de { $products } ({ $count } objeto) estão vinculados à raiz v2 por manifestos assinados que conferiram quando esta página foi construída; o restante dos registros de versão v1 ainda não está vinculado.
    *[other] os registros de versão v1 de { $products } ({ $count } objetos) estão vinculados à raiz v2 por manifestos assinados que conferiram quando esta página foi construída; o restante dos registros de versão v1 ainda não está vinculado.
     [many] os registros de versão v1 de { $products } ({ $count } de objetos) estão vinculados à raiz v2 por manifestos assinados que conferiram quando esta página foi construída; o restante dos registros de versão v1 ainda não está vinculado.
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = o registro público v2 não passou na verificação quando esta página foi construída ({ $reason }), então nada dele aparece aqui. isso é uma afirmação sobre esta verificação, não sobre nenhum registro.

trust.copy.thisfiledescribesthev1chaininthev1chainsow = este arquivo descreve a cadeia v1, nas próprias palavras da cadeia v1, e é mostrado exatamente como foi publicado.

trust.copy.thisisthesignedrecordofproductversionpublish1 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. o ponteiro de atualidade do produto, assinado separadamente, foi válido até { $valid_until }; essa janela já passou, e a cadeia v1 a que este registro pertence está fechada, então nenhum ponteiro v1 mais novo a renova. o registro e a assinatura permanecem exatamente como foram publicados e continuam verificáveis hoje.

trust.copy.thisisthesignedrecordofproductversionpublish2 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. o ponteiro de atualidade do produto, assinado separadamente, foi válido até { $valid_until }; essa janela já passou, o que reflete a nossa pausa de publicação, não um problema no próprio registro. o registro e a assinatura permanecem exatamente como foram publicados e continuam verificáveis hoje.

trust.copy.thisisthev2releaserecordofproductversionsig = este é o registro de versão v2 de { $product } { $version }, assinado em { $issued_at }. ele nomeia os bytes finais exatos que sol pbc registrou como esta versão: a url, o tamanho e o { $tok } de cada arquivo. a atualidade do registro público está afirmada até { $asserted_until }.

trust.copy.thiskeyverifieseverysignedrecordpublishedint = esta chave verifica cada registro assinado publicado neste registro público.

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = esta chave verifica só a cadeia v1; ela não assina nada novo.

trust.copy.thispageisaboutproductthesolstoneappthejour = esta página é sobre { $product }, o app solstone. o diário é um produto separado, com os próprios registros.

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = este registro público também tem registros de { $products }; este portal ainda não tem página para eles, então traz links para os registros brutos.

trust.copy.thisregisterhasnosignedrecordsforawindowsre = este registro público não tem registros assinados de uma versão para windows. isso é um fato sobre o que publicamos neste registro público, não uma afirmação sobre se o solstone roda ou não no windows. zero registros aqui significa que ainda não registramos um, não que não exista um para registrar.

trust.copy.thisregisterholdsav2releaserecordofproductv1 = este registro público tem um registro de versão v2 de { $product } { $version }, assinado em { $issued_at }.

trust.copy.thisregisterholdsav2releaserecordofproductv2 = este registro público tem um registro de versão v2 de { $product } { $version }, assinado em { $issued_at }. o histórico v1 de { $product } continua abaixo, sem alteração e ainda verificável com a chave v1.

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
     [one] este registro público tem { $count } registro assinado da versão do solstone para linux, versão { $version }, publicada em { $date }.
    *[other] este registro público tem { $count } registros assinados das versões do solstone para linux, mais recentemente a versão { $version }, publicada em { $date }.
     [many] este registro público tem { $count } de registros assinados das versões do solstone para linux, mais recentemente a versão { $version }, publicada em { $date }.
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = este registro público não tem registros assinados da versão do solstone para windows.

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app é onde sol pbc explica, em linguagem direta, o que publicamos sobre o nosso próprio software. os registros assinados de fato estão em transparency.solstone.app; este site os percorre e traz links diretos para os originais. se algo aqui discordar de um registro em transparency.solstone.app, o registro é o que vale.

trust.copy.v1chainclosedatversionnov2recordinthisregi = cadeia v1 fechada em { $version } · nenhum registro v2 neste registro público

trust.copy.v1chainclosedatversionv2registernotchecked = cadeia v1 fechada em { $version } · registro público v2 não verificado

trust.copy.v1onlynonewsignatures = só v1, nenhuma assinatura nova

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = os registros v2 são cobertos pelo verify-v2, que verifica o registro público inteiro contra uma cópia fixada da raiz de assinatura v2 de sol pbc. uma verificação que passa diz que o registro público que você buscou confere com o que foi assinado pelas chaves que a sua raiz fixada autoriza, que os bytes de cada registro conferem com a descrição assinada, e que nenhuma das janelas de validade assinadas de sol pbc tinha passado quando você executou. ela não abre a própria assinatura de um registro; isso é o método 3 abaixo. ela não diz que a raiz que você fixou é a certa; você compara isso por conta própria com as linhas do log testemunha, listadas na página de chaves. e ela fala só do registro público, não do software que os registros nomeiam.

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = o verify-release verifica um registro v2. ele caminha da sua raiz fixada até o registro através do registro público, verifica a própria assinatura do registro contra as chaves de assinatura que o registro público autoriza, e então obtém cada arquivo que o registro nomeia a partir da url registrada e compara os bytes que recebe com o tamanho registrado e com o sha256. uma verificação que passa diz que esses arquivos, como servidos a você naquele momento, são os bytes que sol pbc registrou como essa versão. ela não diz que o software é seguro, nem que um build que você já tem corresponde a estes bytes; compare o sha256 da sua própria cópia com o do registro, por conta própria.

trust.copy.wecouldntcompletethecheckusuallyanetworkora = não conseguimos concluir a verificação, em geral por um problema de rede ou de disponibilidade do nosso lado; isso é diferente de uma verificação que falhou e não é evidência de que o registro está errado.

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

trust.diag.operatordecision2026081218 = decisão do operador, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = decisão do operador, 2026-08-12/18: a publicação está em pausa de propósito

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
     [one] { $count } link exato abaixo
    *[other] { $count } links exatos abaixo
     [many] { $count } de links exatos abaixo
}

trust.home.registerrow = { $state ->
    *[empty] publicação em pausa · nenhum registro neste registro público
     [hasrecord] publicação em pausa · versão registrada mais recente { $version } (publicada em { $date })
}

trust.home.verifylead = { $lead ->
    *[v1] como verificar um registro por conta própria
     [v2] como verificar o que está aqui por conta própria
}

trust.keys.linklabel = { $label ->
    *[v1] a chave pública
     [v2] as chaves de assinatura
}

trust.keys.namedasexpectedatbuildtime = indicado como esperado na hora da construção

trust.keys.rootintro = { $key_count ->
     [one] esta é a raiz de assinatura v2 de sol pbc, versão { $root_version }: um id de chave, que assina sozinho. ela é renovada todo ano, e cada linha anterior do log testemunha continua publicada quando isso acontece.
    *[other] esta é a raiz de assinatura v2 de sol pbc, versão { $root_version }: { $key_count } ids de chave, dos quais { $threshold } têm de assinar. ela é renovada todo ano, e cada linha anterior do log testemunha continua publicada quando isso acontece.
     [many] esta é a raiz de assinatura v2 de sol pbc, versão { $root_version }: { $key_count } de ids de chave, dos quais { $threshold } têm de assinar. ela é renovada todo ano, e cada linha anterior do log testemunha continua publicada quando isso acontece.
}

trust.keys.thepinnedrootinthepublicverifierrepository = a raiz fixada no repositório público do verificador

trust.keys.thewitnesslogonsolpbcorg = o log testemunha em solpbc.org

trust.page.aboutthisregister = sobre este registro público

trust.page.aboutthisregistertrustsolstoneapp = sobre este registro público — trust.solstone.app

trust.page.acceptedexit0 = { $tok }, saída 0

trust.page.acceptedreleaserecordexit0 = { $tok }, saída 0

trust.page.active = ativa

trust.page.algorithm = algoritmo

trust.page.authorizationpolicy = política de autorização

trust.page.backtothesoftwareregister = voltar ao registro público de software

trust.page.breadcrumb = trilha

trust.page.buildandverificationreportid = relatório de build e de verificação, { $id }

trust.page.chainledgerderived = livro-razão da cadeia (derivado)

trust.page.chainposition = posição na cadeia

trust.page.confidentialprocessingappliance = equipamento de processamento confidencial

trust.page.confidentialprocessingappliancerecord1630bf4pub = registro do equipamento de processamento confidencial, 1630bf4: publicado

trust.page.confidentialprocessingappliancerecord8bd8173pub = registro do equipamento de processamento confidencial, 8bd8173: publicado

trust.page.confidentialprocessingappliancerecord8e4291dpub = registro do equipamento de processamento confidencial, 8e4291d: publicado

trust.page.confidentialprocessingappliancerecord9968c21pub = registro do equipamento de processamento confidencial, 9968c21: publicado

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (whitepaper de segurança, PDF)

trust.page.couldnotrunexit2 = não foi possível executar, saída 2

trust.page.curlorfetchfails = curl ou fetch falha

trust.page.degraded = degradado

trust.page.ed25519 = ed25519

trust.page.entrysha256 = sha256 da entrada

trust.page.entrysignature = assinatura da entrada

trust.page.expectedrecordmissing = falta o registro esperado

trust.page.fingerprint = impressão digital

trust.page.footer = rodapé

trust.page.freshnessassertion = asserção de atualidade

trust.page.fullpublickeytext = texto completo da chave pública

trust.page.godeeper = ir mais a fundo

trust.page.home = início

trust.page.immutableentry = entrada imutável

trust.page.issuedat = emitido em

trust.page.issuetime = hora de emissão

trust.page.keys = chaves

trust.page.keystrustsolstoneapp = chaves — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = registrada mais recente

trust.page.latestrecordedrelease = versão registrada mais recente

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = navegação principal

trust.page.minisignsignatureovertheentry = assinatura minisign sobre a entrada

trust.page.minisignsignatureoverthepointer = assinatura minisign sobre o ponteiro

trust.page.missingsubject = sujeito ausente

trust.page.mutablelatestpointer = ponteiro mais recente, mutável

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } e { $last }

trust.page.nativeproofreceipts = comprovantes de prova nativa

trust.page.noevidenceobjectatname = nenhum objeto de evidência em { $name }

trust.page.nopublishdate = sem data de publicação

trust.page.norecord = sem registro

trust.page.norecordatthisversion = sem registro nesta versão

trust.page.norecordatthisversiontrustsolstoneapp = sem registro nesta versão — trust.solstone.app

trust.page.norecordsinthisregister = nenhum registro neste registro público

trust.page.norecordwasconstructedforthisproduct = nenhum registro foi construído para este produto

trust.page.notarawlink = não é um link bruto

trust.page.notcheckedbecausethetipentryitselfcouldnotb = não verificado porque a própria entrada da ponta não pôde ser construída

trust.page.notfoundtrustsolstoneapp = não encontrado — trust.solstone.app

trust.page.outcome = resultado

trust.page.pinnedroot = raiz fixada

trust.page.pointersignature = assinatura do ponteiro

trust.page.policysha256 = sha256 da política

trust.page.product = produto

trust.page.products = produtos

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = evidência bruta

trust.page.rawkeyfile = arquivo bruto da chave

trust.page.rawrootfile = arquivo bruto da raiz

trust.page.readingtheresult = como ler o resultado

trust.page.record = registro

trust.page.recordedbytes = bytes registrados

trust.page.recordproduct = produto do registro

trust.page.rejectedexit11 = { $tok }, saída 1

trust.page.rejectedexit12 = { $tok }, saída 1

trust.page.releasemanifests = manifestos da versão

trust.page.releaserecord = registro da versão

trust.page.retired = aposentada

trust.page.rootfilesha256 = sha256 do arquivo da raiz

trust.page.rootkeyids = ids de chave da raiz

trust.page.rootversion = versão da raiz

trust.page.seqseqgenesis = { $tok } { $seq } gênese

trust.page.seqseqpreviousversion = { $tok } { $seq } anterior { $version }

trust.page.sha256digestlengthbytes = { $length ->
     [one] { $tok } { $digest } · { $length } byte
    *[other] { $tok } { $digest } · { $length } bytes
     [many] { $tok } { $digest } · { $length } de bytes
}

trust.page.signaturefailstoverify = a assinatura não confere

trust.page.signatureverifies = a assinatura confere

trust.page.signedledgerentry = entrada assinada do livro-razão

trust.page.signedpointer = ponteiro assinado

trust.page.signedrecorddsseenvelopeinside = registro assinado (envelope DSSE dentro)

trust.page.signerkeyids = ids de chave de quem assina

trust.page.signingkey = chave de assinatura

trust.page.signingkeyset = conjunto de chaves de assinatura

trust.page.signingthreshold = limiar de assinatura

trust.page.skiptocontent = pular para o conteúdo

trust.page.software = software

trust.page.softwarepublicationregistersummary = resumo do registro público de publicação de software

trust.page.softwareregister = registro público de software

trust.page.softwaretrustsolstoneapp = software — trust.solstone.app

trust.page.state = { $state }

trust.page.status = estado

trust.page.subject = sujeito

trust.page.targetpath = caminho do alvo

trust.page.targetsha256 = sha256 do alvo

trust.page.technicalfields = campos técnicos

trust.page.thecommand = o comando

trust.page.thederivedchainledger = o livro-razão derivado da cadeia

trust.page.thejournalsrecords = os registros do diário

trust.page.theregisterataglance = o registro público, de relance

trust.page.thesoftwareregister = o registro público de software

trust.page.thisisnotastatementaboutanyrecordtherawevi = isto não é uma afirmação sobre nenhum registro. a evidência bruta continua em transparency.solstone.app.

trust.page.thisportalcannotpresentcollidingrecords = este portal não pode apresentar registros em colisão

trust.page.thisportalcannotpresentcollidingrecordstrusts = este portal não pode apresentar registros em colisão — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = este portal não pode apresentar o registro público agora

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = este registro não pôde ser construído. nenhum campo do corpo que falhou é mostrado.

trust.page.thresholdofkeycount = { $threshold } de { $key_count }

trust.page.timestamprole = papel do carimbo de tempo

trust.page.trustportalhome = início do portal de confiança

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = dois registros resolveram para a mesma rota { $left } { $left_version } e { $right } { $right_version}. nenhum dos dois é mostrado.

trust.page.unavailable = indisponível

trust.page.unavailablereason = indisponível { $reason }

trust.page.unavailabletrustsolstoneapp = indisponível — trust.solstone.app

trust.page.v1tiptofirstv2record = da ponta v1 ao primeiro registro v2

trust.page.valid = válido

trust.page.verify = verificar

trust.page.verifyarecordyourself = verificar um registro por conta própria

trust.page.verifythisrecordyourself = verificar este registro por conta própria

trust.page.verifytrustsolstoneapp = verificar — trust.solstone.app

trust.page.verifywhatishereyourself = verificar o que está aqui por conta própria

trust.page.versionversion = versão { $version }

trust.page.viewproduct = ver { $product }

trust.page.wedonthaveapageatthataddress = não temos uma página nesse endereço

trust.page.whatitmeans = o que significa

trust.page.whatthisdoesnotprove = o que isto não prova

trust.page.whatthisproves = o que isto prova

trust.page.whycoverageisstatednotimplied = por que a cobertura é declarada, não implícita

trust.page.windows = windows

trust.picker.browser = idioma do navegador

trust.picker.current = idioma: { $language }

trust.picker.label = idioma

trust.product.recordunavailable = o registro de { $version } não pôde ser verificado ({ $reason }), então nada do que ele alega é mostrado aqui.

trust.product.summaryempty = este registro público não tem registros assinados de { $product }.

trust.product.summaryfailed = nenhum registro de { $product } pôde ser construído a partir deste registro público.

trust.product.summaryjournalcount = { $count ->
     [one] este registro público tem { $count } registro assinado da versão do diário do solstone, versão { $version }, publicada em { $date }.
    *[other] este registro público tem { $count } registros assinados das versões do diário do solstone, mais recentemente a versão { $version }, publicada em { $date }.
     [many] este registro público tem { $count } de registros assinados das versões do diário do solstone, mais recentemente a versão { $version }, publicada em { $date }.
}

trust.product.summarynov1v2unchecked = nenhum registro v1 está listado para { $product }; o registro público v2 não pôde ser verificado.

trust.product.summarynovalidv2 = nenhum registro v1 está listado para { $product }; veja as entradas v2 abaixo.

trust.product.summarytipfailed = o registro mais recente de { $product } não pôde ser construído a partir deste registro público.

trust.product.summarytipinvalid = o registro de { $product } ({ $version }) não passou na verificação quando esta página foi construída. veja a verificação abaixo para o motivo.

trust.product.summarytipunavailable = o registro de { $product } ({ $version }) não pôde ser verificado quando esta página foi construída. veja a verificação abaixo para o motivo.

trust.product.summaryv1failed = um registro v1 de { $product } não pôde ser construído a partir deste registro público.

trust.product.versionsummaryfresh = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. o ponteiro de atualidade do produto, assinado separadamente, é válido até { $valid_until }. o registro e a assinatura foram verificados quando esta página foi construída.

trust.product.versionsummaryinvalid = esta entrada de { $product } { $version } não passou na verificação quando esta página foi construída. veja a verificação abaixo para o motivo.

trust.product.versionsummaryunavailable = esta entrada de { $product } { $version } não pôde ser verificada quando esta página foi construída. veja a verificação abaixo para o motivo.

trust.software.journalplatforms = o registro mais recente do diário, { $version }, nomeia arquivos para { $platforms }.

trust.verify.accepted = { $tok }

trust.verify.acceptedreleaserecordproductversion = { $tok } { $product } { $version }

trust.verify.advisoriesbody = { $kind ->
     [none] { $sp2 }advisories     none
    *[list] { $sp2 }advisories     { $body }
}

trust.verify.detailline = { $sp2 }detail: { $detail }

trust.verify.evaluatedat = { $sp2 }evaluated at   { $when }

trust.verify.fetchedcountobjects = { $count ->
     [one] { $sp2 }{ $count } objeto obtido
    *[other] { $sp2 }{ $count } objetos obtidos
     [many] { $sp2 }{ $count } de objetos obtidos
}

trust.verify.fetchedcountobjectsbeforerejecting = { $count ->
     [one] { $sp2 }{ $count } objeto obtido antes de rejeitar
    *[other] { $sp2 }{ $count } objetos obtidos antes de rejeitar
     [many] { $sp2 }{ $count } de objetos obtidos antes de rejeitar
}

trust.verify.fingerprintline = { $sp2 }fingerprint    { $fingerprint }

trust.verify.rejectedlinkreason = { $tok } { $link }/{ $reason }

trust.verify.rejectedreason = { $tok } { $reason }

trust.verify.rolefailedreason = { $sp4 }{ $role } failed ({ $reason })

trust.verify.rolestate = { $sp4 }{ $role } { $state }

trust.verify.rolestatevversion = { $sp4 }{ $role } { $state } (v{ $version })

trust.vocab.afiledidnotmatchitssigneddescription = um arquivo não conferiu com a descrição assinada

trust.vocab.afiledidnotparse = um arquivo não pôde ser interpretado

trust.vocab.anolderversionwasservedthanonealreadyseen = foi servida uma versão mais antiga do que uma já vista

trust.vocab.asignaturedidnotcheckout = uma assinatura não conferiu

trust.vocab.asserteduntil = afirmado até

trust.vocab.av1objectdidnotmatchthemanifest = um objeto v1 não conferiu com o manifesto

trust.vocab.couldnotbechecked = não pôde ser verificado

trust.vocab.didnotverify = não passou na verificação

trust.vocab.evidencefreshness = atualidade da evidência

trust.vocab.expired = expirado

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = na tabela de evidência bruta de qualquer versão, baixe ledger-entry.json, ledger-entry.json.minisig e o arquivo da chave fixada nomeado em /keys/. depois execute:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = a chave de assinatura dele está marcada como comprometida na política

trust.vocab.method1av1recordwithminisign = método 1: um registro v1, com minisign

trust.vocab.method2thev2registerwithverifyv2 = método 2: o registro público v2, com verify-v2

trust.vocab.method3onev2recordwithverifyrelease = método 3: um registro v2, com verify-release

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = ainda sem registro

trust.vocab.notattempted = não tentada

trust.vocab.nottimebound = sem limite de tempo

trust.vocab.oneofitssignedvaliditywindowshadpassed = uma das janelas de validade assinadas dele tinha passado

trust.vocab.partoftheregistercouldnotbefetchedorchecked = parte do registro público não pôde ser obtida ou verificada

trust.vocab.paused = em pausa

trust.vocab.publication = publicação

trust.vocab.rebuild = reconstrução

trust.vocab.register = ▤ registro público

trust.vocab.releasetimeline = linha do tempo das versões

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = salve o arquivo bruto da raiz com link em /keys/ como tuf-root.json, byte por byte; essa cópia salva é a sua fixação. antes de usá-la, confira com o log testemunha: ache a linha sha256 que nomeia o signed.version da sua cópia e compare o digest com o sha256 dos bytes da sua cópia; compare os ids de chave que a sua cópia lista para o papel de raiz com a linha de id de chave mais próxima acima; depois confirme que não aparece uma linha de versão mais alta, porque o log guarda a linha de cada versão anterior enquanto a fixação guarda só uma. depois execute:

trust.vocab.signaturedidnotverify = a assinatura não passou na verificação

trust.vocab.signed = ✓ assinado

trust.vocab.signingkeys = chaves de assinatura

trust.vocab.solpbcsays = ◆ sol pbc diz

trust.vocab.solstoneforlinux = solstone para linux

trust.vocab.solstoneformacos = solstone para macos

trust.vocab.solstonefortmux = solstone for tmux

trust.vocab.solstoneforwindows = solstone para windows

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = o estado salvo do próprio verificador não pôde ser lido de volta

trust.vocab.thecheckreportedreason = a verificação informou "{ $reason }"

trust.vocab.thejournal = o diário

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = o registro não informa sob qual identificação foi publicado

trust.vocab.therootsrolesetupdidnotcheckout = a configuração de papéis da raiz não conferiu

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = a chave de assinatura não estava autorizada para este registro

trust.vocab.thev1signingkey = a chave de assinatura v1

trust.vocab.thev2signingroot = a raiz de assinatura v2

trust.vocab.thewitnessloglinesforthisroot = as linhas do log testemunha para esta raiz

trust.vocab.thisisthesignedrecordofproductversionpublish1 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. ele não é a última entrada da cadeia v1, então não carrega uma janela de atualidade própria; só a última entrada da cadeia carrega. a assinatura permanece exatamente como foi publicada e é verificável hoje.

trust.vocab.thisisthesignedrecordofproductversionpublish2 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. entradas superadas como esta não recebem uma janela de atualidade própria; só a ponta atual da cadeia carrega uma asserção de atualidade assinada à parte. a própria assinatura desta entrada permanece exatamente como foi publicada e é verificável de forma independente hoje.

trust.vocab.thisisthesignedrecordofproductversionpublish3 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. esta é a ponta atual da cadeia, mas o ponteiro de atualidade assinado à parte não pôde ser verificado ({ $reason }); isso é uma afirmação sobre esta verificação, não sobre a própria assinatura da entrada, que permanece exatamente como foi publicada e é verificável de forma independente hoje.

trust.vocab.thispageshowsonefactratherthanfourseparatea = esta página mostra um fato em vez de quatro eixos separados: sem registros, não há janela de atualidade, nada para verificar e nada para reconstruir.

trust.vocab.thisportalisforallofsolstonenotonlythejour = este portal é de todo o solstone, não só do diário. os produtos são listados aqui à medida que sol pbc publica registros de versão para eles, e um produto listado sem registros diz isso.

trust.vocab.v1record = registro v1

trust.vocab.v1releasetimelineclosedchain = linha do tempo das versões v1 (cadeia fechada)

trust.vocab.v2record = registro v2

trust.vocab.v2registernotchecked = registro público v2 não verificado

trust.vocab.v2releaserecords = registros de versão v2

trust.vocab.verification = verificação

trust.vocab.verifier = ⟳ verificador

trust.vocab.whattherecordsaysitproves = o que o registro diz que prova

trust.vocab.whatthev1recordsdonotprove = o que os registros v1 não provam

trust.vocab.whatthev1recordsprove = o que os registros v1 provam

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = com o mesmo tuf-root.json fixado, nomeie o registro pelo id de produto e pela versão como aparecem no caminho do registro, software/PRODUCT/VERSION, não pelo nome de exibição, e depois execute:

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.columndescribes = descreve o serviço em

trust.whitepapers.columnpublished = publicado em

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.columnversion = versão

trust.whitepapers.currentversion = { $version } (atual)

trust.whitepapers.footnote = a versão { $version } é a primeira versão pública. para conferir uma cópia, compare o SHA-256 dela com o daqui.

trust.whitepapers.heading = whitepapers

trust.whitepapers.homelink = todas as versões públicas deste documento

trust.whitepapers.lead = atualizamos este documento quando o serviço muda. as versões mais antigas continuam aqui como as publicamos, para você ainda poder ler a versão citada em outra referência. cada uma descreve o serviço na própria data, e parte do que diz não é mais verdade.

trust.whitepapers.readcurrent = ler a versão atual (versão { $version }, PDF)

trust.whitepapers.title = whitepapers — trust.solstone.app
