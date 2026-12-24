m74727573742e61626f75742e626f6479 = sol pbc release transparency — { "https://transparency.solstone.app/releases/" }{ "\u000a" }{ "\u000a" }what this surface attests:{ "\u000a" }- what sol pbc released: for each product release, a signed ledger entry{ "\u000a" }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ "\u000a" }  the companion release manifests and install/smoke proof receipts.{ "\u000a" }- that it is immutable: release entries and keys live under create-only,{ "\u000a" }  indefinitely retained object paths; nothing under releases/{ "<product>" }/v/{ "\u000a" }  or releases/keys/ is ever overwritten or deleted.{ "\u000a" }- that history is publicly reconstructible: entries are hash-chained,{ "\u000a" }  signed with the key below, and independently witnessed; anyone can{ "\u000a" }  re-derive and verify the full chain from this surface alone.{ "\u000a" }{ "\u000a" }what this surface does NOT claim:{ "\u000a" }- it does not claim the released binaries provably match their source (no{ "\u000a" }  reproducible-build claim). the guarantee is that any later rewrite of{ "\u000a" }  history is detectable, not that the original attestation is infallible.{ "\u000a" }{ "\u000a" }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ "\u000a" }publishes a successor key cross-signed by its predecessor in the same{ "\u000a" }directory.{ "\u000a" }{ "\u000a" }delivery surfaces (where the attested bytes are actually served):{ "\u000a" }- solstone-journal: { "https://pypi.org/project/solstone-journal/" } (with the{ "\u000a" }  solstone, solstone-core, solstone-journal-cuda, and{ "\u000a" }  solstone-journal-models packages on the same index){ "\u000a" }- solstone-windows: { "https://solstone.app/download/windows" }{ "\u000a" }- solstone-linux: { "https://github.com/solpbc/solstone-linux/releases" }{ "\u000a" }{ "\u000a" }note: "schema" URLs inside ledger entries are version identifiers, not{ "\u000a" }dereferenceable documents.

m74727573742e617869732e6173736572746564756e74696c7768656e = afirmado até { $when }

m74727573742e617869732e64657461696c = detalhe

m74727573742e617869732e6672657368756e74696c7768656e = atual até { $when }

m74727573742e617869732e686f7774686973776173636865636b6564 = como isto foi verificado

m74727573742e617869732e6974656d = item

m74727573742e617869732e6b6579 = chave

m74727573742e617869732e6e6f746573686132353664696765737462797465736c656e677468 = { $i18nCategory ->
    [one] { $note } { "sha256" } { $digest } byte { NUMBER($length, useGrouping: 0) }
   *[other] { $note } { "sha256" } { $digest } bytes { NUMBER($length, useGrouping: 0) }
    [many] { $note } { "sha256" } { $digest } bytes { NUMBER($length, useGrouping: 0) }
}

m74727573742e617869732e726177 = bruto

m74727573742e617869732e7369676e6564 = assinado

m74727573742e617869732e7369676e65647768656e = assinado { $when }

m74727573742e617869732e7374616d70 = expirado { $when }

m74727573742e617869732e7665726966696564 = verificado

m74727573742e617869732e76657269666965647768656e = verificado { $when }

m74727573742e6368726f6d652e6261636b746f = voltar para { $product }

m74727573742e636c61696d732e646f65736e6f7470726f7665 = { $claim }

m74727573742e636c61696d732e646f657370726f7665 = { $claim }

m74727573742e636f70792e616d616e696665737462696e64696e67746865763172656c656173657265636f726473696e746f74686576 = um manifesto que vincula os registros de versão v1 à raiz v2 não passou na verificação quando esta página foi construída ({ $reason }); a verificação parou ali, e isso não é um veredito sobre nenhum registro v1; a verificação de cada registro está na página dele.

m74727573742e636f70792e617265636f72646f6670726f6475637476657273696f6e77617365787065637465646261736973616e6469 = um registro de { $product } { $version } era esperado ({ $basis }) e não está neste registro público. isso é uma lacuna no registro público, não uma evidência sobre a versão.

m74727573742e636f70792e617369676e656476616c696469747977696e646f776f6e746869737265676973746572686164706173736564 = uma janela de validade assinada neste registro público já tinha passado em { $date }; os registros não foram verificados de novo depois dessa data. isso é uma afirmação sobre a idade da asserção de sol pbc, não sobre a assinatura de nenhum registro.

m74727573742e636f70792e6561636870726f6475637462656c6f7773686f7773776865746865726974686173617369676e6564726563 = cada produto abaixo mostra se tem um registro assinado neste registro público, v1 ou v2, e cada registro lista os arquivos exatos que cobre. apps distribuídos pelas lojas (ios, android) não têm url de artefato de sol pbc e não têm registro aqui; isso é um fato sobre como esses builds são entregues, não uma afirmação sobre eles. um produto que não está na lista, ou uma versão sem registro, não é evidência de que nada foi publicado. significa que este registro público não tem um registro para ele.

m74727573742e636f70792e65766572797265636f72646f6e746869737369746569737369676e6564616e64796f7563616e63686563 = cada registro neste site é assinado, e você pode verificar essa assinatura por conta própria com a chave pública que publicamos junto dele. uma assinatura válida diz que o registro não foi alterado desde que o assinamos; não diz nada sobre o software em si ser seguro ou se comportar como foi descrito.

m74727573742e636f70792e6e65776573747265636f7264656472656c6561736576657273696f6e7369676e656464617465 = versão registrada mais recente { $version } (assinada em { $date })

m74727573742e636f70792e6e6f6e657075626c6973686564796574 = nada publicado ainda

m74727573742e636f70792e7075626c69636174696f6e746f746869737265676973746572697370617573656472696768746e6f776279 = a publicação neste registro público está em pausa agora, por uma decisão deliberada, não por um incidente nem por uma queda. sol pbc está segurando novos registros assinados até publicarmos uma versão coordenada em cada superfície do solstone, e vamos reavaliar a publicação nesse momento. cada registro já publicado aqui continua publicado, sem alteração, e verificável exatamente como está.

m74727573742e636f70792e7075626c697368696e677265636f726473 = publicando registros

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746831 = sol pbc criou a raiz de assinatura v2 e vinculou os registros de versão v1 a ela. nenhum registro de versão foi publicado sob ela ainda. cada registro v1 continua publicado, sem alteração, e verificável exatamente como está, com a chave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746832 = sol pbc criou a raiz de assinatura v2 e vinculou a ela os registros de versão v1 de { $products }; o restante dos registros de versão v1 ainda não está vinculado. nenhum registro de versão foi publicado sob ela ainda. cada registro v1 continua publicado, sem alteração, e verificável exatamente como está, com a chave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f7465766572797631726563 = sol pbc criou a raiz de assinatura v2. cada registro v1 continua publicado, sem alteração, e verificável exatamente como está, com a chave v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f746e6f72656c6561736572 = sol pbc criou a raiz de assinatura v2. nenhum registro de versão foi publicado sob ela ainda. cada registro v1 continua publicado, sem alteração, e verificável exatamente como está, com a chave v1.

m74727573742e636f70792e736f6c7062636861737075626c69736865647369676e65647265636f726473666f72736f6d656f66697473 = sol pbc publicou registros assinados de parte do seu software, não necessariamente de todo ele.

m74727573742e636f70792e736f6c7062637075626c697368657372656c656173657265636f726473756e64657269747376327369676e69 = sol pbc publica registros de versão sob a raiz de assinatura v2. o primeiro é { $product } { $version }. a página de software lista quais produtos têm registros aqui.

m74727573742e636f70792e736f6c73746f6e65666f726c696e7578616e64736f6c73746f6e65666f7277696e646f777361726573657061 = o solstone para linux e o solstone para windows são separados do diário; o que este registro público mostra sobre eles é só sobre esses apps.

m74727573742e636f70792e736f6c73746f6e6569736174726164656d61726b6f66736f6c706263 = solstone é uma marca de sol pbc.

m74727573742e636f70792e746861746f7572726567697374657263757272656e746c796861736e6f7369676e65647265636f7264666f72 = que o nosso registro público atualmente não tem um registro assinado de uma versão para windows.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468657365657861637461727469 = que sol pbc assinou um registro nomeando estes artefatos exatos, os digests deles e a data da versão, e que cada entrada está ligada corretamente à anterior na cadeia.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468697372656c65617365736578 = que sol pbc assinou um registro nomeando os artefatos exatos desta versão, os digests e a data da versão.

m74727573742e636f70792e74686174736f6c706263737369676e696e676b65796174746573746564746865736565786163746172746966 = que a chave de assinatura de sol pbc atestou estes artefatos exatos, nomeados, com tamanho e com hash no registro, na hora declarada, e que esta entrada está ligada corretamente à anterior na cadeia.

m74727573742e636f70792e74686174736f6c73746f6e656861736e657665726265656e72656c6561736564666f7277696e646f7773 = que o solstone nunca foi publicado para windows.

m74727573742e636f70792e746861747468657365617265616c6c7468656a6f75726e616c76657273696f6e737765766572656c65617365 = que estas são todas as versões do diário que publicamos, ou que a versão registrada é a que você está executando agora.

m74727573742e636f70792e74686174746865736f75726365636f64657765706f696e74746f70726f6475636564746865736565786163 = que o código-fonte que indicamos produziu estes bytes exatos (essa é uma alegação de build reproduzível que não fazemos), ou que esta é a versão instalada agora ou disponível para baixar.

m74727573742e636f70792e746861747468697369737468656f6e6c796c696e757872656c65617365776576656d6164656f72746861 = que esta é a única versão para linux que fizemos, ou que é a que você está executando agora.

m74727573742e636f70792e746865636f6d6d616e6465786974656432626563617573656974636f756c646e7472656164697473696e70 = o comando saiu com 2 porque não conseguiu ler as entradas, na maior parte das vezes o arquivo da raiz fixada; a verificação não aconteceu, o que é diferente de uma verificação que falhou e não é evidência sobre o registro.

m74727573742e636f70792e746865636f6d6d616e64657869746564326265636175736574686570696e6e6564726f6f74636f756c646e74 = o comando saiu com 2 porque a raiz fixada não pôde ser lida; a verificação não aconteceu, o que é diferente de uma verificação que falhou e não é evidência sobre o registro público.

m74727573742e636f70792e746865636f6d6d616e647072696e7465646163636570746564616e6465786974656430746865726567697374 = o comando imprimiu { "ACCEPTED" } e saiu com 0: o registro público que você buscou confere com o que foi assinado pelas chaves que a sua raiz fixada autoriza, os bytes de cada registro conferem com a descrição assinada, e nenhuma janela de validade assinada tinha passado quando você executou.

m74727573742e636f70792e746865636f6d6d616e647072696e746564616363657074656472656c656173657265636f7264616e6465786974 = o comando imprimiu { "accepted release record" } e saiu com 0: o registro foi verificado pela sua raiz fixada, a assinatura conferiu com uma chave autorizada, e cada arquivo que ele nomeia foi obtido e conferiu com o tamanho registrado e com o { "sha256" }.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746531 = o comando imprimiu { "REJECTED" } com um motivo e saiu com 1; leia o motivo. "{ "expired" }" significa que uma das janelas de validade assinadas de sol pbc passou (um fato sobre a asserção de sol pbc, não sobre a assinatura de nenhum registro). "{ "unavailable" }" ou "{ "retrieval-failed" }" significa que um objeto não pôde ser obtido e a verificação não terminou. "{ "trust-store-corrupt" }" aponta para um arquivo na sua máquina, não para o registro público; "{ "malformed" }" significa que um arquivo não pôde ser lido ou não pôde ser interpretado; a linha de detalhe nomeia o campo, nem sempre o arquivo, então na primeira execução verifique primeiro o arquivo da raiz que você salvou. qualquer outro motivo significa que o que { "transparency.solstone.app" } serviu não conferiu.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746532 = o comando imprimiu { "rejected:" } com um motivo e saiu com 1; leia o motivo. { "invalid-coordinate" } significa que o id de produto ou a versão que você digitou não é um nome válido; { "record-missing" } significa que não existe registro sob esse id de produto e essa versão, o que é uma lacuna no registro público, não uma evidência sobre uma versão. um motivo de trust-store aponta para um arquivo na sua máquina. um motivo sobre uma busca significa que um arquivo não pôde ser recuperado e a verificação não terminou. { "expired" } significa o que significa no método 2. qualquer outro motivo, com o comando impresso aqui, significa que o registro público, o registro ou um arquivo que ele nomeia não conferiu como foi servido a você.

m74727573742e636f70792e746865646973747269627574656466696c65737468656d73656c7665736172656e74686f737465646f6e746869 = os arquivos distribuídos em si não estão hospedados nesta superfície de evidência. os nomes e os digests estão declarados no registro assinado acima. verifique-os calculando o hash do arquivo que você tem e comparando com o digest aqui, não seguindo um link.

m74727573742e636f70792e74686570726f647563747362656c6f776172657468656f6e6573776576657075626c697368656461746c65 = os produtos abaixo são aqueles para os quais publicamos pelo menos um registro assinado. um produto que não está na lista, ou uma lacuna entre duas versões registradas de um produto que está, não é evidência de que nada foi publicado. significa que o nosso registro público não tem um registro para ele, o que é um fato sobre o nosso registro público, não sobre o que publicamos.

m74727573742e636f70792e7468657265617265746872656577617973746f636865636b7768617469736865726576317265636f7264 = há três maneiras de verificar o que está aqui. os registros v1 são verificados com minisign e a chave v1; o registro público v2 é verificado inteiro com verify-v2 contra a raiz v2 fixada; um registro v2 é verificado com verify-release, que também abre a própria assinatura do registro e obtém os arquivos que ele nomeia. a página de cada registro diz a qual cadeia ele pertence.

m74727573742e636f70792e7468657265636f7264666f7276657273696f6e6469646e6f74766572696679726561736f6e736f6e6f7468 = o registro de { $version } não passou na verificação ({ $reason }), então nada do que ele alega aparece aqui.

m74727573742e636f70792e7468657265636f7264737461746573776861746974646f6573616e64646f65736e6f7470726f7665626f = o registro declara o que prova e o que não prova; as duas listas abaixo são renderizadas a partir do registro assinado, palavra por palavra.

m74727573742e636f70792e74686572656769737465726d6f76657366726f6d746865763174697070726576746f7468656669727374 = o registro público vai da ponta v1, { $prev }, ao primeiro registro v2, { $next }. as versões entre os dois não têm registro aqui; isso é um fato sobre este registro público, não sobre o que foi publicado.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f727468617476657273696f6e7468617469736e74657669 = não há registro aqui para essa versão. isso não é evidência de que ela não foi publicada, só de que o nosso registro público não tem uma entrada assinada para ela.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f7276657273696f6e746865636861696e72756e7366726f = não há registro aqui para { $version }; a cadeia vai de { $prev } a { $next } sem ela, e uma lacuna neste registro público não é evidência de que { $version } nunca foi publicada.

m74727573742e636f70792e7468657265736e6f7468696e6761747468697361646472657373686561646261636b746f74686574727573 = não há nada neste endereço. volte ao início do portal de confiança, ou consulte o registro público de software para um produto específico.

m74727573742e636f70792e74686573656c696e65736172657075626c697368656461746d6f72657468616e6f6e656c6f636174696f6e = estas linhas são publicadas em mais de um lugar que sol pbc controla, listados abaixo; elas são uma contraprova de uma raiz que você já fixou, não uma raiz de confiança em si. no log testemunha, cada versão da raiz acrescenta uma linha sha256, e a linha de id de chave cobre cada linha sha256 abaixo dela, reaparecendo só quando o conjunto de chaves muda.

m74727573742e636f70792e7468657369676e6174757265636865636b736f75747468697365786163747265636f72646d61746368657377 = a assinatura confere. este registro exato corresponde ao que assinamos e não foi alterado.

m74727573742e636f70792e7468657369676e6174757265646f65736e74636865636b6f7574646f6e74747275737474686973636f7079 = a assinatura não confere. não confie nesta cópia, e nos conte como você a obteve.

m74727573742e636f70792e7468657631636861696e6f6670726f64756374636c6f736564617476657273696f6e6974697368697374 = a cadeia v1 de { $product } fechou em { $version }. ela faz parte do histórico, ainda assinada e ainda verificável com a chave v1; nada nela foi reassinado ou movido.

m74727573742e636f70792e7468657631636861696e7265636f726465646e6f72656c656173656f66736f6c73746f6e65666f7277696e = a cadeia v1 não registrou nenhuma versão do solstone para windows e está fechada, então nunca vai registrar uma. qualquer registro do solstone para windows vai aparecer sob a raiz v2 e esta página vai mostrá-lo.

m74727573742e636f70792e746865763172656c656173657265636f726473636f756e746f626a65637473617265626f756e64696e746f = { $i18nCategory ->
    [one] os registros de versão v1 ({ NUMBER($count, useGrouping: 0) } objeto) estão vinculados à raiz v2 por manifestos assinados, e cada um deles conferiu quando esta página foi construída.
   *[other] os registros de versão v1 ({ NUMBER($count, useGrouping: 0) } objetos) estão vinculados à raiz v2 por manifestos assinados, e cada um deles conferiu quando esta página foi construída.
    [many] os registros de versão v1 ({ NUMBER($count, useGrouping: 0) } de objetos) estão vinculados à raiz v2 por manifestos assinados, e cada um deles conferiu quando esta página foi construída.
}

m74727573742e636f70792e746865763172656c656173657265636f7264736f6670726f6475637473636f756e746f626a65637473617265 = { $i18nCategory ->
    [one] os registros de versão v1 de { $products } ({ NUMBER($count, useGrouping: 0) } objeto) estão vinculados à raiz v2 por manifestos assinados que conferiram quando esta página foi construída; o restante dos registros de versão v1 ainda não está vinculado.
   *[other] os registros de versão v1 de { $products } ({ NUMBER($count, useGrouping: 0) } objetos) estão vinculados à raiz v2 por manifestos assinados que conferiram quando esta página foi construída; o restante dos registros de versão v1 ainda não está vinculado.
    [many] os registros de versão v1 de { $products } ({ NUMBER($count, useGrouping: 0) } de objetos) estão vinculados à raiz v2 por manifestos assinados que conferiram quando esta página foi construída; o restante dos registros de versão v1 ainda não está vinculado.
}

m74727573742e636f70792e746865763272656769737465726469646e6f747665726966797768656e74686973706167657761736275 = o registro público v2 não passou na verificação quando esta página foi construída ({ $reason }), então nada dele aparece aqui. isso é uma afirmação sobre esta verificação, não sobre nenhum registro.

m74727573742e636f70792e7468697366696c656465736372696265737468657631636861696e696e7468657631636861696e736f77 = este arquivo descreve a cadeia v1, nas próprias palavras da cadeia v1, e é mostrado exatamente como foi publicado.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. o ponteiro de atualidade do produto, assinado separadamente, foi válido até { $valid_until }; essa janela já passou, e a cadeia v1 a que este registro pertence está fechada, então nenhum ponteiro v1 mais novo a renova. o registro e a assinatura permanecem exatamente como foram publicados e continuam verificáveis hoje.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. o ponteiro de atualidade do produto, assinado separadamente, foi válido até { $valid_until }; essa janela já passou, o que reflete a nossa pausa de publicação, não um problema no próprio registro. o registro e a assinatura permanecem exatamente como foram publicados e continuam verificáveis hoje.

m74727573742e636f70792e746869736973746865763272656c656173657265636f72646f6670726f6475637476657273696f6e736967 = este é o registro de versão v2 de { $product } { $version }, assinado em { $issued_at }. ele nomeia os bytes finais exatos que sol pbc registrou como esta versão: a url, o tamanho e o { "sha256" } de cada arquivo. a atualidade do registro público está afirmada até { $asserted_until }.

m74727573742e636f70792e746869736b6579766572696669657365766572797369676e65647265636f72647075626c6973686564696e74 = esta chave verifica cada registro assinado publicado neste registro público.

m74727573742e636f70792e746869736b657976657269666965737468657631636861696e6f6e6c7969747369676e736e6f7468696e67 = esta chave verifica só a cadeia v1; ela não assina nada novo.

m74727573742e636f70792e7468697370616765697361626f757470726f64756374746865736f6c73746f6e656170707468656a6f7572 = esta página é sobre { $product }, o app solstone. o diário é um produto separado, com os próprios registros.

m74727573742e636f70792e746869737265676973746572616c736f686f6c64737265636f726473666f7270726f64756374737468697370 = este registro público também tem registros de { $products }; este portal ainda não tem página para eles, então traz links para os registros brutos.

m74727573742e636f70792e7468697372656769737465726861736e6f7369676e65647265636f726473666f726177696e646f77737265 = este registro público não tem registros assinados de uma versão para windows. isso é um fato sobre o que publicamos neste registro público, não uma afirmação sobre se o solstone roda ou não no windows. zero registros aqui significa que ainda não registramos um, não que não exista um para registrar.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747631 = este registro público tem um registro de versão v2 de { $product } { $version }, assinado em { $issued_at }.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747632 = este registro público tem um registro de versão v2 de { $product } { $version }, assinado em { $issued_at }. o histórico v1 de { $product } continua abaixo, sem alteração e ainda verificável com a chave v1.

m74727573742e636f70792e746869737265676973746572686f6c6473636f756e747369676e65647265636f7264666f72736f6c73746f6e65 = { $i18nCategory ->
    [one] este registro público tem { NUMBER($count, useGrouping: 0) } registro assinado da versão do solstone para linux, versão { $version }, publicada em { $date }.
   *[other] este registro público tem { NUMBER($count, useGrouping: 0) } registros assinados das versões do solstone para linux, mais recentemente a versão { $version }, publicada em { $date }.
    [many] este registro público tem { NUMBER($count, useGrouping: 0) } de registros assinados das versões do solstone para linux, mais recentemente a versão { $version }, publicada em { $date }.
}

m74727573742e636f70792e746869737265676973746572686f6c64736e6f7369676e65647265636f726473666f72736f6c73746f6e6573 = este registro público não tem registros assinados da versão do solstone para windows.

m74727573742e636f70792e7472757374736f6c73746f6e6561707069737768657265736f6c7062636578706c61696e73696e706c6169 = trust.solstone.app é onde sol pbc explica, em linguagem direta, o que publicamos sobre o nosso próprio software. os registros assinados de fato estão em transparency.solstone.app; este site os percorre e traz links diretos para os originais. se algo aqui discordar de um registro em transparency.solstone.app, o registro é o que vale.

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e6e6f76327265636f7264696e7468697372656769 = cadeia v1 fechada em { $version } · nenhum registro v2 neste registro público

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e763272656769737465726e6f74636865636b6564 = cadeia v1 fechada em { $version } · registro público v2 não verificado

m74727573742e636f70792e76316f6e6c796e6f6e65777369676e617475726573 = só v1, nenhuma assinatura nova

m74727573742e636f70792e76327265636f726473617265636f7665726564627976657269667976327768696368636865636b73746865 = os registros v2 são cobertos pelo verify-v2, que verifica o registro público inteiro contra uma cópia fixada da raiz de assinatura v2 de sol pbc. uma verificação que passa diz que o registro público que você buscou confere com o que foi assinado pelas chaves que a sua raiz fixada autoriza, que os bytes de cada registro conferem com a descrição assinada, e que nenhuma das janelas de validade assinadas de sol pbc tinha passado quando você executou. ela não abre a própria assinatura de um registro; isso é o método 3 abaixo. ela não diz que a raiz que você fixou é a certa; você compara isso por conta própria com as linhas do log testemunha, listadas na página de chaves. e ela fala só do registro público, não do software que os registros nomeiam.

m74727573742e636f70792e76657269667972656c65617365636865636b736f6e6576327265636f7264697477616c6b7366726f6d796f = o verify-release verifica um registro v2. ele caminha da sua raiz fixada até o registro através do registro público, verifica a própria assinatura do registro contra as chaves de assinatura que o registro público autoriza, e então obtém cada arquivo que o registro nomeia a partir da url registrada e compara os bytes que recebe com o tamanho registrado e com o sha256. uma verificação que passa diz que esses arquivos, como servidos a você naquele momento, são os bytes que sol pbc registrou como essa versão. ela não diz que o software é seguro, nem que um build que você já tem corresponde a estes bytes; compare o sha256 da sua própria cópia com o do registro, por conta própria.

m74727573742e636f70792e7765636f756c646e74636f6d706c657465746865636865636b757375616c6c79616e6574776f726b6f7261 = não conseguimos concluir a verificação, em geral por um problema de rede ou de disponibilidade do nosso lado; isso é diferente de uma verificação que falhou e não é evidência de que o registro está errado.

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

m74727573742e646961672e6f70657261746f726465636973696f6e32303236303831323138 = decisão do operador, 2026-08-12/18

m74727573742e646961672e6f70657261746f726465636973696f6e323032363038313231387075626c69636174696f6e697364656c6962 = decisão do operador, 2026-08-12/18: a publicação está em pausa de propósito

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
    [one] { NUMBER($count, useGrouping: 0) } link exato abaixo
   *[other] { NUMBER($count, useGrouping: 0) } links exatos abaixo
    [many] { NUMBER($count, useGrouping: 0) } de links exatos abaixo
}

m74727573742e686f6d652e7265676973746572726f77_v656d707479 = publicação em pausa · nenhum registro neste registro público

m74727573742e686f6d652e7265676973746572726f77_v6861737265636f7264 = publicação em pausa · versão registrada mais recente { $version } (publicada em { $date })

m74727573742e686f6d652e7665726966796c656164_v7631 = como verificar um registro por conta própria

m74727573742e686f6d652e7665726966796c656164_v7632 = como verificar o que está aqui por conta própria

m74727573742e6b6579732e6c696e6b6c6162656c_v7631 = a chave pública

m74727573742e6b6579732e6c696e6b6c6162656c_v7632 = as chaves de assinatura

m74727573742e6b6579732e6e616d65646173657870656374656461746275696c6474696d65 = indicado como esperado na hora da construção

m74727573742e6b6579732e726f6f74696e74726f = { $i18nCategory ->
    [one] esta é a raiz de assinatura v2 de sol pbc, versão { $root_version }: um id de chave, que assina sozinho. ela é renovada todo ano, e cada linha anterior do log testemunha continua publicada quando isso acontece.
   *[other] esta é a raiz de assinatura v2 de sol pbc, versão { $root_version }: { NUMBER($key_count, useGrouping: 0) } ids de chave, dos quais { NUMBER($threshold, useGrouping: 0) } têm de assinar. ela é renovada todo ano, e cada linha anterior do log testemunha continua publicada quando isso acontece.
    [many] esta é a raiz de assinatura v2 de sol pbc, versão { $root_version }: { NUMBER($key_count, useGrouping: 0) } de ids de chave, dos quais { NUMBER($threshold, useGrouping: 0) } têm de assinar. ela é renovada todo ano, e cada linha anterior do log testemunha continua publicada quando isso acontece.
}

m74727573742e6b6579732e74686570696e6e6564726f6f74696e7468657075626c696376657269666965727265706f7369746f7279 = a raiz fixada no repositório público do verificador

m74727573742e6b6579732e7468657769746e6573736c6f676f6e736f6c7062636f7267 = o log testemunha em solpbc.org

m74727573742e706167652e61626f7574746869737265676973746572 = sobre este registro público

m74727573742e706167652e61626f75747468697372656769737465727472757374736f6c73746f6e65617070 = sobre este registro público — trust.solstone.app

m74727573742e706167652e61636365707465646578697430 = { "ACCEPTED" }, saída 0

m74727573742e706167652e616363657074656472656c656173657265636f72646578697430 = { "accepted release record" }, saída 0

m74727573742e706167652e616374697665 = ativa

m74727573742e706167652e616c676f726974686d = algoritmo

m74727573742e706167652e617574686f72697a6174696f6e706f6c696379 = política de autorização

m74727573742e706167652e6261636b746f746865736f6674776172657265676973746572 = voltar ao registro público de software

m74727573742e706167652e62726561646372756d62 = trilha

m74727573742e706167652e6275696c64616e64766572696669636174696f6e7265706f72746964 = relatório de build e de verificação, { $id }

m74727573742e706167652e636861696e6c656467657264657269766564 = livro-razão da cadeia (derivado)

m74727573742e706167652e636861696e706f736974696f6e = posição na cadeia

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e6365 = equipamento de processamento confidencial

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726431363330626634707562 = registro do equipamento de processamento confidencial, 1630bf4: publicado

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438626438313733707562 = registro do equipamento de processamento confidencial, 8bd8173: publicado

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438653432393164707562 = registro do equipamento de processamento confidencial, 8e4291d: publicado

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726439393638633231707562 = registro do equipamento de processamento confidencial, 9968c21: publicado

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e6777686974657061706572 = confidential processing in solstone: how your journal checks the service before it sends (whitepaper de segurança, PDF)

m74727573742e706167652e636f756c646e6f7472756e6578697432 = não foi possível executar, saída 2

m74727573742e706167652e6375726c6f7266657463686661696c73 = curl ou fetch falha

m74727573742e706167652e6465677261646564 = degradado

m74727573742e706167652e65643235353139 = ed25519

m74727573742e706167652e656e747279736861323536 = sha256 da entrada

m74727573742e706167652e656e7472797369676e6174757265 = assinatura da entrada

m74727573742e706167652e65787065637465647265636f72646d697373696e67 = falta o registro esperado

m74727573742e706167652e66696e6765727072696e74 = impressão digital

m74727573742e706167652e666f6f746572 = rodapé

m74727573742e706167652e66726573686e657373617373657274696f6e = asserção de atualidade

m74727573742e706167652e66756c6c7075626c69636b657974657874 = texto completo da chave pública

m74727573742e706167652e676f646565706572 = ir mais a fundo

m74727573742e706167652e686f6d65 = início

m74727573742e706167652e696d6d757461626c65656e747279 = entrada imutável

m74727573742e706167652e6973737565646174 = emitido em

m74727573742e706167652e697373756574696d65 = hora de emissão

m74727573742e706167652e6b657973 = chaves

m74727573742e706167652e6b6579737472757374736f6c73746f6e65617070 = chaves — trust.solstone.app

m74727573742e706167652e6c6162656c636f756e74 = { $label } (×{ NUMBER($count, useGrouping: 0) })

m74727573742e706167652e6c61746573747265636f72646564 = registrada mais recente

m74727573742e706167652e6c61746573747265636f7264656472656c65617365 = versão registrada mais recente

m74727573742e706167652e6c696e7578 = linux

m74727573742e706167652e6d6163 = mac

m74727573742e706167652e6d61696e6e617669676174696f6e = navegação principal

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865656e747279 = assinatura minisign sobre a entrada

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865706f696e746572 = assinatura minisign sobre o ponteiro

m74727573742e706167652e6d697373696e677375626a656374 = sujeito ausente

m74727573742e706167652e6d757461626c656c6174657374706f696e746572 = ponteiro mais recente, mutável

m74727573742e706167652e6e616d6573616e64 = { $items }

m74727573742e706167652e6e616d65736974656d = { $head }, { $tail }

m74727573742e706167652e6e616d657370616972 = { $first } e { $last }

m74727573742e706167652e6e617469766570726f6f667265636569707473 = comprovantes de prova nativa

m74727573742e706167652e6e6f65766964656e63656f626a65637461746e616d65 = nenhum objeto de evidência em { $name }

m74727573742e706167652e6e6f7075626c69736864617465 = sem data de publicação

m74727573742e706167652e6e6f7265636f7264 = sem registro

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e = sem registro nesta versão

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e7472757374736f6c73746f6e65617070 = sem registro nesta versão — trust.solstone.app

m74727573742e706167652e6e6f7265636f726473696e746869737265676973746572 = nenhum registro neste registro público

m74727573742e706167652e6e6f7265636f7264776173636f6e7374727563746564666f727468697370726f64756374 = nenhum registro foi construído para este produto

m74727573742e706167652e6e6f74617261776c696e6b = não é um link bruto

m74727573742e706167652e6e6f74636865636b656462656361757365746865746970656e747279697473656c66636f756c646e6f7462 = não verificado porque a própria entrada da ponta não pôde ser construída

m74727573742e706167652e6e6f74666f756e647472757374736f6c73746f6e65617070 = não encontrado — trust.solstone.app

m74727573742e706167652e6f7574636f6d65 = resultado

m74727573742e706167652e70696e6e6564726f6f74 = raiz fixada

m74727573742e706167652e706f696e7465727369676e6174757265 = assinatura do ponteiro

m74727573742e706167652e706f6c696379736861323536 = sha256 da política

m74727573742e706167652e70726f64756374 = produto

m74727573742e706167652e70726f6475637473 = produtos

m74727573742e706167652e70726f647563747472757374736f6c73746f6e65617070 = { $product } — { "trust.solstone.app" }

m74727573742e706167652e70726f6475637476657273696f6e7472757374736f6c73746f6e65617070 = { $product } { $version } — { "trust.solstone.app" }

m74727573742e706167652e72617765766964656e6365 = evidência bruta

m74727573742e706167652e7261776b657966696c65 = arquivo bruto da chave

m74727573742e706167652e726177726f6f7466696c65 = arquivo bruto da raiz

m74727573742e706167652e72656164696e67746865726573756c74 = como ler o resultado

m74727573742e706167652e7265636f7264 = registro

m74727573742e706167652e7265636f726465646279746573 = bytes registrados

m74727573742e706167652e7265636f726470726f64756374 = produto do registro

m74727573742e706167652e72656a6563746564657869743131 = { "REJECTED" }, saída 1

m74727573742e706167652e72656a6563746564657869743132 = { "rejected:" }, saída 1

m74727573742e706167652e72656c656173656d616e696665737473 = manifestos da versão

m74727573742e706167652e72656c656173657265636f7264 = registro da versão

m74727573742e706167652e72657469726564 = aposentada

m74727573742e706167652e726f6f7466696c65736861323536 = sha256 do arquivo da raiz

m74727573742e706167652e726f6f746b6579696473 = ids de chave da raiz

m74727573742e706167652e726f6f7476657273696f6e = versão da raiz

m74727573742e706167652e73657173657167656e65736973 = { "seq" } { NUMBER($seq, useGrouping: 0) } gênese

m74727573742e706167652e73657173657170726576696f757376657273696f6e = { "seq" } { NUMBER($seq, useGrouping: 0) } anterior { $version }

m74727573742e706167652e7368613235366469676573746c656e6774686279746573 = { $i18nCategory ->
    [one] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } byte
   *[other] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } bytes
    [many] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } de bytes
}

m74727573742e706167652e7369676e61747572656661696c73746f766572696679 = a assinatura não confere

m74727573742e706167652e7369676e61747572657665726966696573 = a assinatura confere

m74727573742e706167652e7369676e65646c6564676572656e747279 = entrada assinada do livro-razão

m74727573742e706167652e7369676e6564706f696e746572 = ponteiro assinado

m74727573742e706167652e7369676e65647265636f726464737365656e76656c6f7065696e73696465 = registro assinado (envelope DSSE dentro)

m74727573742e706167652e7369676e65726b6579696473 = ids de chave de quem assina

m74727573742e706167652e7369676e696e676b6579 = chave de assinatura

m74727573742e706167652e7369676e696e676b6579736574 = conjunto de chaves de assinatura

m74727573742e706167652e7369676e696e677468726573686f6c64 = limiar de assinatura

m74727573742e706167652e736b6970746f636f6e74656e74 = pular para o conteúdo

m74727573742e706167652e736f667477617265 = software

m74727573742e706167652e736f6674776172657075626c69636174696f6e726567697374657273756d6d617279 = resumo do registro público de publicação de software

m74727573742e706167652e736f6674776172657265676973746572 = registro público de software

m74727573742e706167652e736f6674776172657472757374736f6c73746f6e65617070 = software — trust.solstone.app

m74727573742e706167652e7374617465 = { $state }

m74727573742e706167652e737461747573 = estado

m74727573742e706167652e7375626a656374 = sujeito

m74727573742e706167652e74617267657470617468 = caminho do alvo

m74727573742e706167652e746172676574736861323536 = sha256 do alvo

m74727573742e706167652e746563686e6963616c6669656c6473 = campos técnicos

m74727573742e706167652e746865636f6d6d616e64 = o comando

m74727573742e706167652e74686564657269766564636861696e6c6564676572 = o livro-razão derivado da cadeia

m74727573742e706167652e7468656a6f75726e616c737265636f726473 = os registros do diário

m74727573742e706167652e7468657265676973746572617461676c616e6365 = o registro público, de relance

m74727573742e706167652e746865736f6674776172657265676973746572 = o registro público de software

m74727573742e706167652e7468697369736e6f746173746174656d656e7461626f7574616e797265636f7264746865726177657669 = isto não é uma afirmação sobre nenhum registro. a evidência bruta continua em transparency.solstone.app.

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473 = este portal não pode apresentar registros em colisão

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473747275737473 = este portal não pode apresentar registros em colisão — trust.solstone.app

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74746865726567697374657272696768746e6f77 = este portal não pode apresentar o registro público agora

m74727573742e706167652e746869737265636f7264636f756c646e6f746265636f6e73747275637465646e6f6669656c647366726f6d = este registro não pôde ser construído. nenhum campo do corpo que falhou é mostrado.

m74727573742e706167652e7468726573686f6c646f666b6579636f756e74 = { NUMBER($threshold, useGrouping: 0) } de { NUMBER($key_count, useGrouping: 0) }

m74727573742e706167652e74696d657374616d70726f6c65 = papel do carimbo de tempo

m74727573742e706167652e7472757374706f7274616c686f6d65 = início do portal de confiança

m74727573742e706167652e7472757374736f6c73746f6e65617070 = trust.solstone.app

m74727573742e706167652e74776f7265636f7264737265736f6c766564746f74686573616d65726f7574656c6566746c656674766572 = dois registros resolveram para a mesma rota { $left } { $left_version } e { $right } { $right_version }. nenhum dos dois é mostrado.

m74727573742e706167652e756e617661696c61626c65 = indisponível

m74727573742e706167652e756e617661696c61626c65726561736f6e = indisponível { $reason }

m74727573742e706167652e756e617661696c61626c657472757374736f6c73746f6e65617070 = indisponível — trust.solstone.app

m74727573742e706167652e7631746970746f666972737476327265636f7264 = da ponta v1 ao primeiro registro v2

m74727573742e706167652e76616c6964 = válido

m74727573742e706167652e766572696679 = verificar

m74727573742e706167652e766572696679617265636f7264796f757273656c66 = verificar um registro por conta própria

m74727573742e706167652e766572696679746869737265636f7264796f757273656c66 = verificar este registro por conta própria

m74727573742e706167652e7665726966797472757374736f6c73746f6e65617070 = verificar — trust.solstone.app

m74727573742e706167652e76657269667977686174697368657265796f757273656c66 = verificar o que está aqui por conta própria

m74727573742e706167652e76657273696f6e76657273696f6e = versão { $version }

m74727573742e706167652e7669657770726f64756374 = ver { $product }

m74727573742e706167652e7765646f6e7468617665617061676561747468617461646472657373 = não temos uma página nesse endereço

m74727573742e706167652e7768617469746d65616e73 = o que significa

m74727573742e706167652e7768617474686973646f65736e6f7470726f7665 = o que isto não prova

m74727573742e706167652e776861747468697370726f766573 = o que isto prova

m74727573742e706167652e776879636f76657261676569737374617465646e6f74696d706c696564 = por que a cobertura é declarada, não implícita

m74727573742e706167652e77696e646f7773 = windows

m74727573742e7069636b65722e62726f77736572 = idioma do navegador

m74727573742e7069636b65722e63757272656e74 = idioma: { $language }

m74727573742e7069636b65722e6c6162656c = idioma

m74727573742e70726f647563742e7265636f7264756e617661696c61626c65 = o registro de { $version } não pôde ser verificado ({ $reason }), então nada do que ele alega é mostrado aqui.

m74727573742e70726f647563742e73756d6d617279656d707479 = este registro público não tem registros assinados de { $product }.

m74727573742e70726f647563742e73756d6d6172796661696c6564 = nenhum registro de { $product } pôde ser construído a partir deste registro público.

m74727573742e70726f647563742e73756d6d6172796a6f75726e616c636f756e74 = { $i18nCategory ->
    [one] este registro público tem { NUMBER($count, useGrouping: 0) } registro assinado da versão do diário do solstone, versão { $version }, publicada em { $date }.
   *[other] este registro público tem { NUMBER($count, useGrouping: 0) } registros assinados das versões do diário do solstone, mais recentemente a versão { $version }, publicada em { $date }.
    [many] este registro público tem { NUMBER($count, useGrouping: 0) } de registros assinados das versões do diário do solstone, mais recentemente a versão { $version }, publicada em { $date }.
}

m74727573742e70726f647563742e73756d6d6172796e6f76317632756e636865636b6564 = nenhum registro v1 está listado para { $product }; o registro público v2 não pôde ser verificado.

m74727573742e70726f647563742e73756d6d6172796e6f76616c69647632 = nenhum registro v1 está listado para { $product }; veja as entradas v2 abaixo.

m74727573742e70726f647563742e73756d6d6172797469706661696c6564 = o registro mais recente de { $product } não pôde ser construído a partir deste registro público.

m74727573742e70726f647563742e73756d6d617279746970696e76616c6964 = o registro de { $product } ({ $version }) não passou na verificação quando esta página foi construída. veja a verificação abaixo para o motivo.

m74727573742e70726f647563742e73756d6d617279746970756e617661696c61626c65 = o registro de { $product } ({ $version }) não pôde ser verificado quando esta página foi construída. veja a verificação abaixo para o motivo.

m74727573742e70726f647563742e73756d6d61727976316661696c6564 = um registro v1 de { $product } não pôde ser construído a partir deste registro público.

m74727573742e70726f647563742e76657273696f6e73756d6d6172796672657368 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. o ponteiro de atualidade do produto, assinado separadamente, é válido até { $valid_until }. o registro e a assinatura foram verificados quando esta página foi construída.

m74727573742e70726f647563742e76657273696f6e73756d6d617279696e76616c6964 = esta entrada de { $product } { $version } não passou na verificação quando esta página foi construída. veja a verificação abaixo para o motivo.

m74727573742e70726f647563742e76657273696f6e73756d6d617279756e617661696c61626c65 = esta entrada de { $product } { $version } não pôde ser verificada quando esta página foi construída. veja a verificação abaixo para o motivo.

m74727573742e736f6674776172652e6a6f75726e616c706c6174666f726d73 = o registro mais recente do diário, { $version }, nomeia arquivos para { $platforms }.

m74727573742e7665726966792e6163636570746564 = { "ACCEPTED" }

m74727573742e7665726966792e616363657074656472656c656173657265636f726470726f6475637476657273696f6e = { "accepted release record:" } { $product } { $version }

m74727573742e7665726966792e61647669736f72696573626f6479_v6e6f6e65 = { "  " }advisories     none

m74727573742e7665726966792e61647669736f72696573626f6479_v6c697374 = { "  " }advisories     { $body }

m74727573742e7665726966792e64657461696c6c696e65 = { "  " }detail: { $detail }

m74727573742e7665726966792e6576616c75617465646174 = { "  " }evaluated at   { $when }

m74727573742e7665726966792e66657463686564636f756e746f626a65637473 = { $i18nCategory ->
    [one] { "  " }{ NUMBER($count, useGrouping: 0) } objeto obtido
   *[other] { "  " }{ NUMBER($count, useGrouping: 0) } objetos obtidos
    [many] { "  " }{ NUMBER($count, useGrouping: 0) } de objetos obtidos
}

m74727573742e7665726966792e66657463686564636f756e746f626a656374736265666f726572656a656374696e67 = { $i18nCategory ->
    [one] { "  " }{ NUMBER($count, useGrouping: 0) } objeto obtido antes de rejeitar
   *[other] { "  " }{ NUMBER($count, useGrouping: 0) } objetos obtidos antes de rejeitar
    [many] { "  " }{ NUMBER($count, useGrouping: 0) } de objetos obtidos antes de rejeitar
}

m74727573742e7665726966792e66696e6765727072696e746c696e65 = { "  " }fingerprint    { $fingerprint }

m74727573742e7665726966792e72656a65637465646c696e6b726561736f6e = { "rejected:" } { $link }/{ $reason }

m74727573742e7665726966792e72656a6563746564726561736f6e = { "REJECTED:" } { $reason }

m74727573742e7665726966792e726f6c656661696c6564726561736f6e = { "    " }{ $role } failed ({ $reason })

m74727573742e7665726966792e726f6c657374617465 = { "    " }{ $role } { $state }

m74727573742e7665726966792e726f6c6573746174657676657273696f6e = { "    " }{ $role } { $state } (v{ $version })

m74727573742e766f6361622e6166696c656469646e6f746d617463686974737369676e65646465736372697074696f6e = um arquivo não conferiu com a descrição assinada

m74727573742e766f6361622e6166696c656469646e6f747061727365 = um arquivo não pôde ser interpretado

m74727573742e766f6361622e616e6f6c64657276657273696f6e7761737365727665647468616e6f6e65616c72656164797365656e = foi servida uma versão mais antiga do que uma já vista

m74727573742e766f6361622e617369676e61747572656469646e6f74636865636b6f7574 = uma assinatura não conferiu

m74727573742e766f6361622e6173736572746564756e74696c = afirmado até

m74727573742e766f6361622e6176316f626a6563746469646e6f746d617463687468656d616e6966657374 = um objeto v1 não conferiu com o manifesto

m74727573742e766f6361622e636f756c646e6f746265636865636b6564 = não pôde ser verificado

m74727573742e766f6361622e6469646e6f74766572696679 = não passou na verificação

m74727573742e766f6361622e65766964656e636566726573686e657373 = atualidade da evidência

m74727573742e766f6361622e65787069726564 = expirado

m74727573742e766f6361622e66726f6d616e7972656c656173657372617765766964656e63657461626c65646f776e6c6f61646c6564676572 = na tabela de evidência bruta de qualquer versão, baixe ledger-entry.json, ledger-entry.json.minisig e o arquivo da chave fixada nomeado em /keys/. depois execute:

m74727573742e766f6361622e6974737369676e696e676b657969736d61726b6564636f6d70726f6d69736564696e746865706f6c696379 = a chave de assinatura dele está marcada como comprometida na política

m74727573742e766f6361622e6d6574686f64316176317265636f7264776974686d696e697369676e = método 1: um registro v1, com minisign

m74727573742e766f6361622e6d6574686f643274686576327265676973746572776974687665726966797632 = método 2: o registro público v2, com verify-v2

m74727573742e766f6361622e6d6574686f64336f6e6576327265636f72647769746876657269667972656c65617365 = método 3: um registro v2, com verify-release

m74727573742e766f6361622e6d696e697369676e766d6c6564676572656e7472796a736f6e7066696c656e616d65786c6564676572656e = { "minisign -Vm ledger-entry.json -p " }{ $filename }{ " -x ledger-entry.json.minisig" }

m74727573742e766f6361622e6e6f7265636f7264796574 = ainda sem registro

m74727573742e766f6361622e6e6f74617474656d70746564 = não tentada

m74727573742e766f6361622e6e6f7474696d65626f756e64 = sem limite de tempo

m74727573742e766f6361622e6f6e656f666974737369676e656476616c696469747977696e646f7773686164706173736564 = uma das janelas de validade assinadas dele tinha passado

m74727573742e766f6361622e706172746f667468657265676973746572636f756c646e6f746265666574636865646f72636865636b6564 = parte do registro público não pôde ser obtida ou verificada

m74727573742e766f6361622e706175736564 = em pausa

m74727573742e766f6361622e7075626c69636174696f6e = publicação

m74727573742e766f6361622e72656275696c64 = reconstrução

m74727573742e766f6361622e7265676973746572 = ▤ registro público

m74727573742e766f6361622e72656c6561736574696d656c696e65 = linha do tempo das versões

m74727573742e766f6361622e73617665746865726177726f6f7466696c656c696e6b65646f6e6b6579736173747566726f6f746a73 = salve o arquivo bruto da raiz com link em /keys/ como tuf-root.json, byte por byte; essa cópia salva é a sua fixação. antes de usá-la, confira com o log testemunha: ache a linha sha256 que nomeia o signed.version da sua cópia e compare o digest com o sha256 dos bytes da sua cópia; compare os ids de chave que a sua cópia lista para o papel de raiz com a linha de id de chave mais próxima acima; depois confirme que não aparece uma linha de versão mais alta, porque o log guarda a linha de cada versão anterior enquanto a fixação guarda só uma. depois execute:

m74727573742e766f6361622e7369676e61747572656469646e6f74766572696679 = a assinatura não passou na verificação

m74727573742e766f6361622e7369676e6564 = ✓ assinado

m74727573742e766f6361622e7369676e696e676b657973 = chaves de assinatura

m74727573742e766f6361622e736f6c70626373617973 = ◆ sol pbc diz

m74727573742e766f6361622e736f6c73746f6e65666f726c696e7578 = solstone para linux

m74727573742e766f6361622e736f6c73746f6e65666f726d61636f73 = solstone para macos

m74727573742e766f6361622e736f6c73746f6e65666f72746d7578 = solstone for tmux

m74727573742e766f6361622e736f6c73746f6e65666f7277696e646f7773 = solstone para windows

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a31 = { "solstone-transparency verify-release --root tuf-root.json --product PRODUCT --version VERSION --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a32 = { "solstone-transparency verify-release --root tuf-root.json --product " }{ $product }{ " --version " }{ $version }{ " --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e63797665726966797632726f6f74747566726f6f746a736f6e6d = { "solstone-transparency verify-v2 --root tuf-root.json --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e746865636865636b6572736f776e736176656473746174656469646e6f74726561646261636b = o estado salvo do próprio verificador não pôde ser lido de volta

m74727573742e766f6361622e746865636865636b7265706f72746564726561736f6e = a verificação informou "{ $reason }"

m74727573742e766f6361622e7468656a6f75726e616c = o diário

m74727573742e766f6361622e7468657265636f7264646f65736e6f746e616d657768617469747761737075626c69736865646173 = o registro não informa sob qual identificação foi publicado

m74727573742e766f6361622e746865726f6f7473726f6c6573657475706469646e6f74636865636b6f7574 = a configuração de papéis da raiz não conferiu

m74727573742e766f6361622e7468657369676e696e676b65797761736e6f74617574686f72697a6564666f72746869737265636f7264 = a chave de assinatura não estava autorizada para este registro

m74727573742e766f6361622e74686576317369676e696e676b6579 = a chave de assinatura v1

m74727573742e766f6361622e74686576327369676e696e67726f6f74 = a raiz de assinatura v2

m74727573742e766f6361622e7468657769746e6573736c6f676c696e6573666f7274686973726f6f74 = as linhas do log testemunha para esta raiz

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. ele não é a última entrada da cadeia v1, então não carrega uma janela de atualidade própria; só a última entrada da cadeia carrega. a assinatura permanece exatamente como foi publicada e é verificável hoje.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. entradas superadas como esta não recebem uma janela de atualidade própria; só a ponta atual da cadeia carrega uma asserção de atualidade assinada à parte. a própria assinatura desta entrada permanece exatamente como foi publicada e é verificável de forma independente hoje.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736833 = este é o registro assinado de { $product } { $version }, publicado em { $published_utc }. esta é a ponta atual da cadeia, mas o ponteiro de atualidade assinado à parte não pôde ser verificado ({ $reason }); isso é uma afirmação sobre esta verificação, não sobre a própria assinatura da entrada, que permanece exatamente como foi publicada e é verificável de forma independente hoje.

m74727573742e766f6361622e746869737061676573686f77736f6e65666163747261746865727468616e666f7572736570617261746561 = esta página mostra um fato em vez de quatro eixos separados: sem registros, não há janela de atualidade, nada para verificar e nada para reconstruir.

m74727573742e766f6361622e74686973706f7274616c6973666f72616c6c6f66736f6c73746f6e656e6f746f6e6c797468656a6f7572 = este portal é de todo o solstone, não só do diário. os produtos são listados aqui à medida que sol pbc publica registros de versão para eles, e um produto listado sem registros diz isso.

m74727573742e766f6361622e76317265636f7264 = registro v1

m74727573742e766f6361622e763172656c6561736574696d656c696e65636c6f736564636861696e = linha do tempo das versões v1 (cadeia fechada)

m74727573742e766f6361622e76327265636f7264 = registro v2

m74727573742e766f6361622e763272656769737465726e6f74636865636b6564 = registro público v2 não verificado

m74727573742e766f6361622e763272656c656173657265636f726473 = registros de versão v2

m74727573742e766f6361622e766572696669636174696f6e = verificação

m74727573742e766f6361622e7665726966696572 = ⟳ verificador

m74727573742e766f6361622e776861747468657265636f726473617973697470726f766573 = o que o registro diz que prova

m74727573742e766f6361622e7768617474686576317265636f726473646f6e6f7470726f7665 = o que os registros v1 não provam

m74727573742e766f6361622e7768617474686576317265636f72647370726f7665 = o que os registros v1 provam

m74727573742e766f6361622e7769746874686573616d6570696e6e6564747566726f6f746a736f6e6e616d657468657265636f726462 = com o mesmo tuf-root.json fixado, nomeie o registro pelo id de produto e pela versão como aparecem no caminho do registro, software/PRODUCT/VERSION, não pelo nome de exibição, e depois execute:

m74727573742e77686974657061706572732e636f6c756d6e646573637269626573 = descreve o serviço em

m74727573742e77686974657061706572732e636f6c756d6e7075626c6973686564 = publicado em

m74727573742e77686974657061706572732e636f6c756d6e736861323536 = SHA-256

m74727573742e77686974657061706572732e636f6c756d6e76657273696f6e = versão

m74727573742e77686974657061706572732e63757272656e7476657273696f6e = { $version } (atual)

m74727573742e77686974657061706572732e666f6f746e6f7465 = a versão { $version } é a primeira versão pública. para conferir uma cópia, compare o SHA-256 dela com o daqui.

m74727573742e77686974657061706572732e68656164696e67 = whitepapers

m74727573742e77686974657061706572732e686f6d656c696e6b = todas as versões públicas deste documento

m74727573742e77686974657061706572732e6c656164 = atualizamos este documento quando o serviço muda. as versões mais antigas continuam aqui como as publicamos, para você ainda poder ler a versão citada em outra referência. cada uma descreve o serviço na própria data, e parte do que diz não é mais verdade.

m74727573742e77686974657061706572732e70617065727469746c65 = confidential processing in solstone: how your journal checks the service before it sends

m74727573742e77686974657061706572732e7265616463757272656e74 = ler a versão atual (versão { $version }, PDF)

m74727573742e77686974657061706572732e7469746c65 = whitepapers — trust.solstone.app

