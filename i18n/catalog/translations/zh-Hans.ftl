trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = 声明有效至 { $when }

trust.axis.detail = 详细信息

trust.axis.freshuntilwhen = 时效截至 { $when }

trust.axis.howthiswaschecked = 这次是如何检查的

trust.axis.item = 项

trust.axis.key = 密钥

trust.axis.notesha256digestbyteslength = { $length ->
    *[other] { $note } { $tok } { $digest } { $length } 字节
}

trust.axis.raw = 原始

trust.axis.signed = 已签名

trust.axis.signedwhen = 签名于 { $when }

trust.axis.stamp = 已过期 { $when }

trust.axis.verified = 已验证

trust.axis.verifiedwhen = 验证于 { $when }

trust.chrome.backto = 返回 { $product }

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = 把 v1 发布记录绑定到 v2 根的清单在构建此页面时未通过验证（{ $reason }）。检查到此为止，无法据此判定任何 v1 记录。各条记录的检查结果可在对应页面查看。

trust.copy.arecordofproductversionwasexpectedbasisandi = 预期应有一条 { $product } { $version } 的记录（{ $basis }），但此登记册里没有。这是登记册里的一处缺失，不是关于该发布的证据。

trust.copy.asignedvaliditywindowonthisregisterhadpassed = 到 { $date } 时，此登记册经签名确认的有效期已经届满。该日期之后没有重新检查记录。这说明 sol pbc 的声明已有一段时间，与任何一条记录的签名无关。

trust.copy.eachproductbelowshowswhetherithasasignedrec = 下方列出了各产品在此登记册中是否有 v1 或 v2 的已签名记录。每条记录都列明覆盖的具体文件。通过应用商店交付的应用（ios、android）没有 sol pbc 的产物 url，所以这里没有相应记录。这说明的是这些版本如何交付，与版本本身无关。产品未列出或版本没有记录，只说明登记册中没有相应记录，不能据此断定没有发布。

trust.copy.everyrecordonthissiteissignedandyoucanchec = 本站的每条记录都已签名。你可以用我们一并公布的公钥自行验证签名。签名有效说明记录自签名后未被改动。仅凭签名无法判断软件本身是否安全，或是否按描述运行。

trust.copy.newestrecordedreleaseversionsigneddate = 最近记录的发布 { $version }（签名于 { $date }）

trust.copy.nonepublishedyet = 尚未发布

trust.copy.publicationtothisregisterispausedrightnowby = 我们主动暂停了向此登记册公布记录，并非发生了安全事件或故障。sol pbc 将暂缓公布新的已签名记录，等 solstone 的各个产品协同发布一次后再重新评估。已公布的每条记录都保持原样，仍然公开且可验证。

trust.copy.publishingrecords = 正在公布记录

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc 已经建立了 v2 签名根，并把 v1 发布记录绑定了进去。还没有在它之下公布发布记录。每条 v1 记录都保持公布、保持不变，并且可以用 v1 密钥按原样验证。

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc 已经建立了 v2 签名根，并把 { $products } 的 v1 发布记录绑定了进去。其余的 v1 发布记录尚未绑定。还没有在它之下公布发布记录。每条 v1 记录都保持公布、保持不变，并且可以用 v1 密钥按原样验证。

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc 已经建立了 v2 签名根。每条 v1 记录都保持公布、保持不变，并且可以用 v1 密钥按原样验证。

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc 已经建立了 v2 签名根。还没有在它之下公布发布记录。每条 v1 记录都保持公布、保持不变，并且可以用 v1 密钥按原样验证。

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc 已经为它的一部分软件公布了已签名记录，并不必然是全部。

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc 在 v2 签名根下公布发布记录。第一条是 { $product } { $version }。软件页面列出这里有记录的产品。

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = 用于 linux 的 solstone 和用于 windows 的 solstone 与 journal 是分开的。此登记册对它们显示的内容只关于那些应用。

trust.copy.solstoneisatrademarkofsolpbc = solstone 是 sol pbc 的商标。

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = 我们的登记册目前没有 windows 发布的已签名记录。

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = sol pbc 签了一条记录，写明这些确切产物、它们的摘要和发布日期，并且每一条都正确地连到链上的前一条。

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = sol pbc 签了一条记录，写明这次发布的确切产物、摘要和发布日期。

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = sol pbc 的签名密钥在所述时间为这些确切产物作了证：记录里写了名称、大小和哈希，并且这一条正确地连到链上的前一条。

trust.copy.thatsolstonehasneverbeenreleasedforwindows = solstone 从未为 windows 发布过。

trust.copy.thattheseareallthejournalversionsweverelease = 这些就是我们发布过的全部 journal 版本，或者记录中的版本就是你正在运行的那个。

trust.copy.thatthesourcecodewepointtoproducedtheseexac = 我们指向的源代码产生了这些确切字节（那是我们不作的可复现构建声明），或者这就是当前已安装或可供下载的版本。

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = 这是我们做过的唯一一次 linux 发布，或者它就是你现在正在运行的。

trust.copy.thecommandexited2becauseitcouldntreaditsinp = 命令以退出码 2 结束，因为它读不到输入，最常见的是已固定的根文件。检查没有发生。这和检查失败不同，也不是关于这条记录的证据。

trust.copy.thecommandexited2becausethepinnedrootcouldnt = 命令以退出码 2 结束，因为已固定的根无法读取。检查没有发生。这和检查失败不同，也不是关于此登记册的证据。

trust.copy.thecommandprintedacceptedandexited0theregist = 命令输出 { $tok } 并以退出码 0 结束：你获取的登记册与已固定的根所授权密钥签署的内容一致，每条记录的字节均符合其已签名描述，且你运行时没有任何经签名确认的有效期已经届满。

trust.copy.thecommandprintedacceptedreleaserecordandexit = 命令输出 { $tok } 并以退出码 0 结束：该记录已通过已固定的根验证，其签名已核对获授权密钥，且记录中列明的每个文件均已获取，并与所记录的长度和 { $tok2 } 一致。

trust.copy.thecommandprintedrejectedwithareasonandexite1 = 命令输出 { $tok } 并附带原因，以退出码 1 结束，可据此查看具体原因。若为 "{ $tok2 }"，表示 sol pbc 的一项经签名确认的有效期已经届满（这说明的是 sol pbc 的声明，而非任何记录的签名）。若为 "{ $tok3 }" 或 "{ $tok4 }"，表示某个对象无法获取，检查未能完成。若为 "{ $tok5 }"，则指向你本机上的文件，而不是登记册；若为 "{ $tok6 }"，表示文件无法读取或无法解析——详情行给出的是字段名，未必总是文件名，因此首次运行时先检查你保存的根文件。其他任何原因都说明 { $tok7 } 提供的内容未能验证通过。

trust.copy.thecommandprintedrejectedwithareasonandexite2 = 命令输出 { $tok } 并附带原因，以退出码 1 结束，可据此查看具体原因。{ $tok2 } 表示你输入的产品 id 或版本不是有效名称；{ $tok3 } 表示该产品 id 和版本下没有任何记录——这是登记册中的一处缺失，而非关于该发布的证据。与信任存储相关的原因指向你本机上的文件。与获取相关的原因表示某个文件无法获取，检查未能完成。{ $tok4 } 的含义与方法 2 中的相同。若使用此处给出的命令出现其他任何原因，则说明向你提供的登记册、记录或其列明的文件未能验证通过。

trust.copy.thedistributedfilesthemselvesarenthostedonthi = 分发的文件本身不放在这个证据面上。它们的名称和摘要写在上面的已签名记录里。验证时，对你手头的文件做哈希，再和这里的摘要比较，而不是顺着链接去找。

trust.copy.theproductsbelowaretheoneswevepublishedatle = 下面的产品是我们至少公布过一条已签名记录的产品。没有列出的产品，或者一个已列出产品的两个已记录版本之间的空档，并不能证明什么都没有发布。它表示我们的登记册没有它的记录。这是关于我们登记册的事实，不是关于我们交付了什么。

trust.copy.therearethreewaystocheckwhatisherev1record = 这里的内容有三种验证方式。用 minisign 和 v1 密钥验证 v1 记录。用 verify-v2 对照已固定的 v2 根验证整个 v2 登记册。用 verify-release 验证单条 v2 记录，包括验证记录本身的签名并获取记录列出的文件。每条记录的页面都会说明它属于哪条链。

trust.copy.therecordforversiondidnotverifyreasonsonoth = { $version } 的记录没有验证通过（{ $reason }），所以它声称的内容这里一律不显示。

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = 记录自己写明它证明什么、不证明什么。下面两份列表都是从已签名记录里逐字呈现的。

trust.copy.theregistermovesfromthev1tipprevtothefirst = 登记册从 v1 的末条记录 { $prev } 接到第一条 v2 记录 { $next }。两者之间的版本在这里没有记录。这仅说明登记册里有什么，无法据此判断发布过什么。

trust.copy.theresnorecordhereforthatversionthatisntevi = 这里没有那个版本的记录。这并不能证明它没有发布，只说明我们的登记册里没有它的已签名条目。

trust.copy.theresnorecordhereforversionthechainrunsfro = 这里没有 { $version } 的记录。链从 { $prev } 接到 { $next }，中间没有它。此登记册里的空档并不能证明 { $version } 从未发布。

trust.copy.theresnothingatthisaddressheadbacktothetrus = 这个地址上什么都没有。返回信任门户主页，或到软件登记册查看某个具体产品。

trust.copy.theselinesarepublishedatmorethanonelocation = 这些行公布在 sol pbc 控制的不止一个位置，列在下面。它们用来交叉核对一个你已经固定的根，它们自己不是信任根。在见证日志里，每个根版本增加一行 sha256，密钥 id 那一行覆盖它下面的每一行 sha256，只有密钥集变化时才再次出现。

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = 签名验证通过。这条确切记录与我们签名时的内容一致，并且没有被改动。

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = 签名没有验证通过。不要信任这份副本，并告诉我们你是从哪里得到它的。

trust.copy.thev1chainofproductclosedatversionitishist = { $product } 的 v1 链在 { $version } 关闭。它是历史，仍然带有签名，仍然可以用 v1 密钥验证。里面的内容没有被重新签名，也没有被移走。

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = v1 链没有记录用于 windows 的 solstone 的发布，并且已经关闭，所以以后也不会记录。用于 windows 的 solstone 若有记录，会出现在 v2 根之下，此页面会显示它。

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    *[other] v1 发布记录（{ $count } 个对象）由已签名的清单绑定进 v2 根，并且在构建此页面时每一条都验证通过。
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    *[other] { $products } 的 v1 发布记录（{ $count } 个对象）由已签名的清单绑定进 v2 根，这些清单在构建此页面时验证通过。其余的 v1 发布记录尚未绑定。
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = 构建此页面时 v2 登记册没有验证通过（{ $reason }），所以这里不显示来自它的任何内容。这说的是这次检查，不是任何一条记录。

trust.copy.thisfiledescribesthev1chaininthev1chainsow = 此文件用 v1 链自己的措辞描述这条 v1 链，并按公布时的原样显示。

trust.copy.thisisthesignedrecordofproductversionpublish1 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。该产品单独签名的时效指针有效期截至 { $valid_until }。该期限已过，而此记录所在的 v1 链已经关闭，因此不会有更新的 v1 指针续期。记录和签名均保持公布时的原样，今天仍可验证。

trust.copy.thisisthesignedrecordofproductversionpublish2 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。该产品单独签名的时效指针有效期截至 { $valid_until }。该期限已过，原因是我们暂停了公布，并非记录本身有问题。记录和签名均保持公布时的原样，今天仍可验证。

trust.copy.thisisthev2releaserecordofproductversionsig = 这是 { $product } { $version } 的 v2 发布记录，签名于 { $issued_at }。记录明确列出了 sol pbc 登记为此次发布的最终字节，包括每个文件的 url、长度和 { $tok }。登记册声明有效至 { $asserted_until }。

trust.copy.thiskeyverifieseverysignedrecordpublishedint = 此密钥用来验证此登记册里公布的每一条已签名记录。

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = 此密钥只验证 v1 链。它不签任何新内容。

trust.copy.thispageisaboutproductthesolstoneappthejour = 此页面讲的是 { $product }，也就是 solstone 应用。journal 是另一个产品，有它自己的记录。

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = 此登记册也保有 { $products } 的记录。此门户还没有它们的页面，所以这里改为链接原始记录。

trust.copy.thisregisterhasnosignedrecordsforawindowsre = 此登记册没有 windows 发布的已签名记录。这是关于我们向此登记册公布了什么的事实，不是关于 solstone 能否在 windows 上运行的声明。这里是零条记录，表示我们还没有记录过，不是说没有东西可记。

trust.copy.thisregisterholdsav2releaserecordofproductv1 = 此登记册保有一条 { $product } { $version } 的 v2 发布记录，签名于 { $issued_at }。

trust.copy.thisregisterholdsav2releaserecordofproductv2 = 此登记册保有一条 { $product } { $version } 的 v2 发布记录，签名于 { $issued_at }。{ $product } 的 v1 历史留在下面，保持不变，仍然可以用 v1 密钥验证。

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    *[other] 此登记册保有 { $count } 条 solstone 的 linux 发布的已签名记录，最近版本为 { $version }，公布于 { $date }。
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = 此登记册没有 solstone 的 windows 发布的已签名记录。

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app 是 sol pbc 用明白的话说明我们对自己的软件公布了什么的地方。实际的已签名记录在 transparency.solstone.app。本站带你看这些记录，并直接链回原始文件。如果这里的任何内容与 transparency.solstone.app 上的一条记录不一致，以那条记录为准。

trust.copy.v1chainclosedatversionnov2recordinthisregi = v1 链在 { $version } 关闭 · 此登记册中无 v2 记录

trust.copy.v1chainclosedatversionv2registernotchecked = v1 链在 { $version } 关闭 · v2 登记册未检查

trust.copy.v1onlynonewsignatures = 仅 v1，没有新签名

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = verify-v2 会对照 sol pbc 已固定的 v2 签名根副本验证整个登记册，包括 v2 记录。通过验证说明：获取的登记册与已固定的根所授权密钥签署的内容一致，每条记录的字节与其已签名描述一致，而且 sol pbc 签名确认的各项有效期在运行命令时均未届满。这个方法不验证记录本身的签名，签名要用下面的方法 3 验证。它也无法确认你固定的是正确的根。你需要自行对照密钥页面列出的见证日志。验证结果只涉及登记册，不能说明记录里列出的软件本身。

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release 验证单条 v2 记录。它从你已固定的根出发，通过登记册找到这条记录，再用登记册授权的签名密钥验证记录本身的签名。随后按记录中的 url 获取列出的每个文件，并核对实际收到的字节是否符合记录中的长度和 sha256。验证通过说明，当时收到的文件就是 sol pbc 为该次发布所登记的字节。验证结果无法判断软件是否安全，也无法确认你手头的版本是否与这些字节相同。你需要自行对照手头副本与记录中的 sha256。

trust.copy.wecouldntcompletethecheckusuallyanetworkora = 我们未能完成检查，通常是我们这边的网络或可用性问题。这和检查失败不同，也不是记录有误的证据。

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

trust.diag.operatordecision2026081218 = 运营决定，2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = 运营决定，2026-08-12/18：公布被有意暂停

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
    *[other] 下方 { $count } 条确切链接
}

trust.home.registerrow = { $state ->
    *[empty] 公布已暂停 · 此登记册中无记录
     [hasrecord] 公布已暂停 · 最新有记录的版本 { $version }（公布于 { $date }）
}

trust.home.verifylead = { $lead ->
    *[v1] 如何自行验证一条记录
     [v2] 如何自行验证这里的内容
}

trust.keys.linklabel = { $label ->
    *[v1] 公钥
     [v2] 签名密钥
}

trust.keys.namedasexpectedatbuildtime = 构建时的名称与预期一致

trust.keys.rootintro = { $key_count ->
    *[other] 这是 sol pbc 的 v2 签名根，版本 { $root_version }：{ $key_count } 个密钥 id，其中 { $threshold } 个必须签名。它每年续期一次，续期时先前的每一行见证日志都保持公布。
}

trust.keys.thepinnedrootinthepublicverifierrepository = 公共验证器代码库里已固定的根

trust.keys.thewitnesslogonsolpbcorg = solpbc.org 上的见证日志

trust.page.aboutthisregister = 关于此登记册

trust.page.aboutthisregistertrustsolstoneapp = 关于此登记册 — trust.solstone.app

trust.page.acceptedexit0 = { $tok }，退出码 0

trust.page.acceptedreleaserecordexit0 = { $tok }，退出码 0

trust.page.active = 在用

trust.page.algorithm = 算法

trust.page.authorizationpolicy = 授权策略

trust.page.backtothesoftwareregister = 返回软件登记册

trust.page.breadcrumb = 面包屑

trust.page.buildandverificationreportid = 构建与验证报告，{ $id }

trust.page.chainledgerderived = 链账本（派生）

trust.page.chainposition = 链上位置

trust.page.confidentialprocessingappliance = confidential processing 设备

trust.page.confidentialprocessingappliancerecord1630bf4pub = confidential processing 设备记录，1630bf4：已公布

trust.page.confidentialprocessingappliancerecord8bd8173pub = confidential processing 设备记录，8bd8173：已公布

trust.page.confidentialprocessingappliancerecord8e4291dpub = confidential processing 设备记录，8e4291d：已公布

trust.page.confidentialprocessingappliancerecord9968c21pub = confidential processing 设备记录，9968c21：已公布

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends（安全白皮书，PDF）

trust.page.couldnotrunexit2 = 无法运行，退出码 2

trust.page.curlorfetchfails = curl 或 fetch 失败

trust.page.degraded = 已降级

trust.page.ed25519 = ed25519

trust.page.entrysha256 = 条目 sha256

trust.page.entrysignature = 条目签名

trust.page.expectedrecordmissing = 预期记录缺失

trust.page.fingerprint = 密钥指纹

trust.page.footer = 页脚

trust.page.freshnessassertion = 时效声明

trust.page.fullpublickeytext = 完整的公钥文本

trust.page.godeeper = 深入查看

trust.page.home = 主页

trust.page.immutableentry = 不可变条目

trust.page.issuedat = 签发于

trust.page.issuetime = 签发时间

trust.page.keys = 密钥

trust.page.keystrustsolstoneapp = 密钥 — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = 最近记录

trust.page.latestrecordedrelease = 最新有记录的版本

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = 主导航

trust.page.minisignsignatureovertheentry = 覆盖条目的 minisign 签名

trust.page.minisignsignatureoverthepointer = 覆盖指针的 minisign 签名

trust.page.missingsubject = 缺少记录对象

trust.page.mutablelatestpointer = 可变的最新指针

trust.page.namesand = { $items }

trust.page.namesitem = { $head }、{ $tail }

trust.page.namespair = { $first } 和 { $last }

trust.page.nativeproofreceipts = 原生证明回执

trust.page.noevidenceobjectatname = { $name } 处没有证据对象

trust.page.nopublishdate = 无公布日期

trust.page.norecord = 无记录

trust.page.norecordatthisversion = 此版本无记录

trust.page.norecordatthisversiontrustsolstoneapp = 此版本无记录 — trust.solstone.app

trust.page.norecordsinthisregister = 此登记册中无记录

trust.page.norecordwasconstructedforthisproduct = 未能为此产品构建任何记录

trust.page.notarawlink = 不是原始链接

trust.page.notcheckedbecausethetipentryitselfcouldnotb = 未能检查，因为无法构建末条记录本身

trust.page.notfoundtrustsolstoneapp = 未找到 — trust.solstone.app

trust.page.outcome = 结果

trust.page.pinnedroot = 已固定的根

trust.page.pointersignature = 指针签名

trust.page.policysha256 = 策略 sha256

trust.page.product = 产品

trust.page.products = 产品

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = 原始证据

trust.page.rawkeyfile = 原始密钥文件

trust.page.rawrootfile = 原始根文件

trust.page.readingtheresult = 如何读这个结果

trust.page.record = 记录

trust.page.recordedbytes = 已记录的字节

trust.page.recordproduct = 记录的产品

trust.page.rejectedexit11 = { $tok }，退出码 1

trust.page.rejectedexit12 = { $tok }，退出码 1

trust.page.releasemanifests = 发布清单

trust.page.releaserecord = 发布记录

trust.page.retired = 已停用

trust.page.rootfilesha256 = 根文件 sha256

trust.page.rootkeyids = 根密钥 id

trust.page.rootversion = 根版本

trust.page.seqseqgenesis = { $tok } { $seq } 起始

trust.page.seqseqpreviousversion = { $tok } { $seq } 上一条 { $version }

trust.page.sha256digestlengthbytes = { $length ->
    *[other] { $tok } { $digest } · { $length } 字节
}

trust.page.signaturefailstoverify = 签名验证失败

trust.page.signatureverifies = 签名验证通过

trust.page.signedledgerentry = 已签名的账本条目

trust.page.signedpointer = 已签名的指针

trust.page.signedrecorddsseenvelopeinside = 已签名的记录（包含 DSSE 封装）

trust.page.signerkeyids = 签名者密钥 id

trust.page.signingkey = 签名密钥

trust.page.signingkeyset = 签名密钥集

trust.page.signingthreshold = 签名阈值

trust.page.skiptocontent = 跳到内容

trust.page.software = 软件

trust.page.softwarepublicationregistersummary = 软件公布登记册摘要

trust.page.softwareregister = 软件登记册

trust.page.softwaretrustsolstoneapp = 软件 — trust.solstone.app

trust.page.state = { $state }

trust.page.status = 状态

trust.page.subject = 记录对象

trust.page.targetpath = 目标路径

trust.page.targetsha256 = 目标 sha256

trust.page.technicalfields = 技术字段

trust.page.thecommand = 此命令

trust.page.thederivedchainledger = 派生的链账本

trust.page.thejournalsrecords = journal 的记录

trust.page.theregisterataglance = 登记册一览

trust.page.thesoftwareregister = 软件登记册

trust.page.thisisnotastatementaboutanyrecordtherawevi = 这不是关于任何一条记录的陈述。原始证据仍在 transparency.solstone.app。

trust.page.thisportalcannotpresentcollidingrecords = 此门户无法呈现互相冲突的记录

trust.page.thisportalcannotpresentcollidingrecordstrusts = 此门户无法呈现互相冲突的记录 — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = 此门户现在无法呈现登记册

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = 无法构建此记录。不显示这份解析失败的记录正文中的任何字段。

trust.page.thresholdofkeycount = { $threshold } / { $key_count }

trust.page.timestamprole = 时间戳角色

trust.page.trustportalhome = 信任门户主页

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = 两条记录解析到了同一条路由 { $left } { $left_version } 与 { $right } { $right_version}。两条都不显示。

trust.page.unavailable = 不可用

trust.page.unavailablereason = 不可用 { $reason }

trust.page.unavailabletrustsolstoneapp = 不可用 — trust.solstone.app

trust.page.v1tiptofirstv2record = 从 v1 末条记录到首条 v2 记录

trust.page.valid = 有效

trust.page.verify = 验证

trust.page.verifyarecordyourself = 自行验证一条记录

trust.page.verifythisrecordyourself = 自行验证这条记录

trust.page.verifytrustsolstoneapp = 验证 — trust.solstone.app

trust.page.verifywhatishereyourself = 自行验证这里的内容

trust.page.versionversion = 版本 { $version }

trust.page.viewproduct = 查看 { $product }

trust.page.wedonthaveapageatthataddress = 这个地址上没有页面

trust.page.whatitmeans = 这意味着什么

trust.page.whatthisdoesnotprove = 这不证明什么

trust.page.whatthisproves = 这证明什么

trust.page.whycoverageisstatednotimplied = 为什么覆盖范围要写明，而不是靠推断

trust.page.windows = windows

trust.picker.browser = 浏览器语言

trust.picker.current = 语言：{ $language }

trust.picker.label = 语言

trust.product.recordunavailable = 未能检查 { $version } 的记录（{ $reason }），所以它声称的内容这里一律不显示。

trust.product.summaryempty = 此登记册没有 { $product } 的已签名记录。

trust.product.summaryfailed = 无法从此登记册构建 { $product } 的记录。

trust.product.summaryjournalcount = { $count ->
    *[other] 此登记册保有 { $count } 条 solstone 的 journal 发布的已签名记录，最近版本为 { $version }，公布于 { $date }。
}

trust.product.summarynov1v2unchecked = 未列出 { $product } 的 v1 记录；未能检查 v2 登记册。

trust.product.summarynovalidv2 = 未列出 { $product } 的 v1 记录；见下方的 v2 条目。

trust.product.summarytipfailed = 无法从此登记册构建 { $product } 的最新记录。

trust.product.summarytipinvalid = 构建此页面时 { $product }（{ $version }）的记录没有验证通过。原因见下方的验证。

trust.product.summarytipunavailable = 构建此页面时未能检查 { $product }（{ $version }）的记录。原因见下方的验证。

trust.product.summaryv1failed = 无法从此登记册构建 { $product } 的 v1 记录。

trust.product.versionsummaryfresh = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。该产品单独签名的时效指针有效期截至 { $valid_until }。构建此页面时，记录及其签名均验证通过。

trust.product.versionsummaryinvalid = 构建此页面时 { $product } { $version } 的此条目没有验证通过。原因见下方的验证。

trust.product.versionsummaryunavailable = 构建此页面时未能检查 { $product } { $version } 的此条目。原因见下方的验证。

trust.software.journalplatforms = journal 的最新记录 { $version } 列出了 { $platforms } 的文件。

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

trust.vocab.afiledidnotmatchitssigneddescription = 有一个文件与它的已签名描述不符

trust.vocab.afiledidnotparse = 有一个文件无法解析

trust.vocab.anolderversionwasservedthanonealreadyseen = 收到的版本比先前见到的版本更旧

trust.vocab.asignaturedidnotcheckout = 有一个签名没有验证通过

trust.vocab.asserteduntil = 声明有效至

trust.vocab.av1objectdidnotmatchthemanifest = 有一个 v1 对象与清单不符

trust.vocab.couldnotbechecked = 未能检查

trust.vocab.didnotverify = 没有验证通过

trust.vocab.evidencefreshness = 证据时效

trust.vocab.expired = 已过期

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = 在任意一次发布的原始证据表里，下载 ledger-entry.json、ledger-entry.json.minisig，以及 /keys/ 上列出的已固定密钥文件。然后运行：

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = 它的签名密钥在策略里被标为已泄露

trust.vocab.method1av1recordwithminisign = 方法 1：一条 v1 记录，用 minisign

trust.vocab.method2thev2registerwithverifyv2 = 方法 2：v2 登记册，用 verify-v2

trust.vocab.method3onev2recordwithverifyrelease = 方法 3：一条 v2 记录，用 verify-release

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = 还没有记录

trust.vocab.notattempted = 未尝试

trust.vocab.nottimebound = 不限时间

trust.vocab.oneofitssignedvaliditywindowshadpassed = 其中一项经签名确认的有效期已届满

trust.vocab.partoftheregistercouldnotbefetchedorchecked = 登记册有一部分未能获取或未能检查

trust.vocab.paused = 已暂停

trust.vocab.publication = 公布

trust.vocab.rebuild = 重建

trust.vocab.register = ▤ 登记册

trust.vocab.releasetimeline = 发布时间线

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = 把 /keys/ 上链接的原始根文件按字节原样存成 tuf-root.json。这份存下的副本就是你的固定点。使用前先对照见证日志：找到写着你这份副本的 signed.version 的那一行 sha256，把它的摘要和你这份副本字节的 sha256 比对；把你这份副本为根角色列出的密钥 id，和那一行上方最近的密钥 id 行比对；再确认没有出现更高的版本行，因为日志保留每一个更早版本的行，而固定点只留一份。然后运行：

trust.vocab.signaturedidnotverify = 签名没有验证通过

trust.vocab.signed = ✓ 已签名

trust.vocab.signingkeys = 签名密钥

trust.vocab.solpbcsays = ◆ sol pbc 说明

trust.vocab.solstoneforlinux = 用于 linux 的 solstone

trust.vocab.solstoneformacos = 用于 macos 的 solstone

trust.vocab.solstonefortmux = 用于 tmux 的 solstone

trust.vocab.solstoneforwindows = 用于 windows 的 solstone

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = 无法读回验证器保存的状态

trust.vocab.thecheckreportedreason = 检查报出“{ $reason }”

trust.vocab.thejournal = journal

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = 这条记录没有写明它是作为什么公布的

trust.vocab.therootsrolesetupdidnotcheckout = 根的角色配置没有验证通过

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = 此签名密钥未获授权签署这条记录

trust.vocab.thev1signingkey = v1 签名密钥

trust.vocab.thev2signingroot = v2 签名根

trust.vocab.thewitnessloglinesforthisroot = 此根的见证日志各行

trust.vocab.thisisthesignedrecordofproductversionpublish1 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。这不是 v1 链的末条记录，因此没有单独的时效期限。只有链上的末条记录才有。记录的签名保持公布时的原样，今天仍可验证。

trust.vocab.thisisthesignedrecordofproductversionpublish2 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。这类已被后续记录取代的条目没有各自的时效期限。只有链上最新一条记录附有单独签名的时效声明。此条目的签名保持公布时的原样，今天仍可独立验证。

trust.vocab.thisisthesignedrecordofproductversionpublish3 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。这是链上最新一条记录，但未能检查单独签名的时效指针（{ $reason }）。这只说明此次检查的结果。条目本身的签名仍保持公布时的原样，今天可以独立验证。

trust.vocab.thispageshowsonefactratherthanfourseparatea = 此页面只展示一项事实，无须分别从四个维度说明：没有记录，就没有时效期限，也无从验证或重新构建。

trust.vocab.thisportalisforallofsolstonenotonlythejour = 此门户面向整个 solstone，不只是 journal。sol pbc 为哪些产品公布了发布记录，哪些产品就列在这里。列出来的产品如果没有记录，页面会照实写明。

trust.vocab.v1record = v1 记录

trust.vocab.v1releasetimelineclosedchain = v1 发布时间线（已关闭的链）

trust.vocab.v2record = v2 记录

trust.vocab.v2registernotchecked = v2 登记册未检查

trust.vocab.v2releaserecords = v2 发布记录

trust.vocab.verification = 验证

trust.vocab.verifier = ⟳ 验证器

trust.vocab.whattherecordsaysitproves = 记录说它证明了什么

trust.vocab.whatthev1recordsdonotprove = v1 记录不证明什么

trust.vocab.whatthev1recordsprove = v1 记录证明什么

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = 用同一份已固定的 tuf-root.json，按记录路径里的产品 id 和版本来指定这条记录，也就是 software/PRODUCT/VERSION，而不是用显示名称。然后运行：

trust.diag.pointerdoesnotmatchtipdetail = the pointer does not name this release: { $detail }

trust.whitepapers.title = 白皮书 — trust.solstone.app

trust.whitepapers.heading = 白皮书

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.lead = 服务有变化时，我们会更新这份白皮书。旧版本会按我们发布时的原样留在这里，所以你仍然可以读到引用中提到的那个版本。每个旧版本描述的都是它所标日期当天的服务，其中有些内容现在已经不属实。

trust.whitepapers.readcurrent = 阅读当前版本（版本 { $version }，PDF）

trust.whitepapers.columnversion = 版本

trust.whitepapers.columndescribes = 描述的是这一天的服务

trust.whitepapers.columnpublished = 发布日期

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.currentversion = { $version }（当前）

trust.whitepapers.footnote = 版本 { $version } 是第一个公开版本。要检查一份副本，把它的 SHA-256 和这里列出的 SHA-256 进行比较。

trust.whitepapers.homelink = 这份白皮书的所有公开版本
