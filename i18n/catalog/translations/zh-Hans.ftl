trust.axis.asserteduntilwhen = 断言至 { $when }

trust.axis.detail = 详细信息

trust.axis.freshuntilwhen = 新鲜至 { $when }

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

trust.copy.amanifestbindingthev1releaserecordsintothev = 一份把 v1 发布记录绑定进 v2 根的清单，在构建此页面时没有验证通过（{ $reason }）。检查停在这里，这不是对任何一条 v1 记录的判定。每条记录自己的检查在它的页面上。

trust.copy.arecordofproductversionwasexpectedbasisandi = 预期应有一条 { $product } { $version } 的记录（{ $basis }），但此登记册里没有。这是登记册里的一处缺失，不是关于该发布的证据。

trust.copy.asignedvaliditywindowonthisregisterhadpassed = 此登记册上的一个已签名有效期窗口在 { $date } 之前已经过去。过了这个日期之后没有再检查记录。这说的是 sol pbc 的断言有多久，不是任何一条记录的签名。

trust.copy.eachproductbelowshowswhetherithasasignedrec = 下面每个产品显示它在此登记册里是否有已签名的记录，v1 或 v2，并且每条记录列出它覆盖的确切文件。经应用商店交付的应用（ios、android）没有 sol pbc 的产物 url，这里也没有记录。这是那些构建如何交付的事实，不是关于它们的陈述。没有列出的产品，或没有记录的版本，并不能证明什么都没有发布。它只表示此登记册里没有它的记录。

trust.copy.everyrecordonthissiteissignedandyoucanchec = 本站的每条记录都已签名，你可以用我们一并公布的公钥自行检查这个签名。有效的签名告诉你，记录自我们签名之后没有被改动。它不告诉你软件本身是否安全，也不告诉你软件是否如所描述的那样运行。

trust.copy.newestrecordedreleaseversionsigneddate = 最近记录的发布 { $version }（签名于 { $date }）

trust.copy.nonepublishedyet = 尚未发布

trust.copy.publicationtothisregisterispausedrightnowby = 向此登记册的发布目前暂停。这是有意的决定，不是因为事件或故障。sol pbc 暂留新的已签名记录，直到我们在每一个 solstone 表面上做一次协调好的发布，到那时再重新评估是否继续公布。已经公布在这里的每条记录都保持公布、保持不变，并且可以按原样验证。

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

trust.copy.thedistributedfilesthemselvesarenthostedonthi = 分发的文件本身不放在这个证据面上。它们的名称和摘要写在上面的已签名记录里。验证时，对你手头的文件做哈希，再和这里的摘要比较，而不是顺着链接去找。

trust.copy.theproductsbelowaretheoneswevepublishedatle = 下面的产品是我们至少公布过一条已签名记录的产品。没有列出的产品，或者一个已列出产品的两个已记录版本之间的空档，并不能证明什么都没有发布。它表示我们的登记册没有它的记录。这是关于我们登记册的事实，不是关于我们交付了什么。

trust.copy.therearethreewaystocheckwhatisherev1record = 这里的内容有三种检查方式。v1 记录用 minisign 和 v1 密钥检查。v2 登记册用 verify-v2 对照已固定的 v2 根做整体检查。单条 v2 记录用 verify-release 检查，它还会打开记录自己的签名，并获取记录点名的文件。每条记录的页面会说明它属于哪一条链。

trust.copy.therecordforversiondidnotverifyreasonsonoth = { $version } 的记录没有验证通过（{ $reason }），所以它声称的内容这里一律不显示。

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = 记录自己写明它证明什么、不证明什么。下面两份列表都是从已签名记录里逐字呈现的。

trust.copy.theregistermovesfromthev1tipprevtothefirst = 登记册从 v1 顶端 { $prev } 接到第一条 v2 记录 { $next }。两者之间的版本在这里没有记录。这是关于此登记册的事实，不是关于发布了什么。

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

trust.copy.thisisthesignedrecordofproductversionpublish1 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。sol pbc 签名时把它标为有效至 { $valid_until }。那个窗口已经过去，而这条记录所属的 v1 链已经关闭，所以没有更晚的 v1 记录来续上它。记录和它的签名保持公布时的原样，今天仍然可以验证。

trust.copy.thisisthesignedrecordofproductversionpublish2 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。sol pbc 签名时把它标为有效至 { $valid_until }。那个窗口已经过去。这反映的是我们暂停了公布，不是记录本身有问题。记录和它的签名保持公布时的原样，今天仍然可以验证。

trust.copy.thisisthev2releaserecordofproductversionsig = 这是 { $product } { $version } 的 v2 发布记录，签名于 { $issued_at }。它写明 sol pbc 记为这次发布的最终字节：每个文件的 url、长度和 { $tok }。登记册的新鲜度断言至 { $asserted_until }。

trust.copy.thiskeyverifieseverysignedrecordpublishedint = 此密钥用来验证此登记册里公布的每一条已签名记录。

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = 此密钥只验证 v1 链。它不签任何新内容。

trust.copy.thispageisaboutproductthesolstoneappthejour = 此页面讲的是 { $product }，也就是 solstone 应用。journal 是另一个产品，有它自己的记录。

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = 此登记册也保有 { $products } 的记录。此门户还没有它们的页面，所以这里改为链接原始记录。

trust.copy.thisregisterhasnosignedrecordsforawindowsre = 此登记册没有 windows 发布的已签名记录。这是关于我们向此登记册公布了什么的事实，不是关于 solstone 能否在 windows 上运行的声明。这里是零条记录，表示我们还没有记录过，不是说没有东西可记。

trust.copy.thisregisterholdsav2releaserecordofproductv1 = 此登记册保有一条 { $product } { $version } 的 v2 发布记录，签名于 { $issued_at }。

trust.copy.thisregisterholdsav2releaserecordofproductv2 = 此登记册保有一条 { $product } { $version } 的 v2 发布记录，签名于 { $issued_at }。{ $product } 的 v1 历史留在下面，保持不变，仍然可以用 v1 密钥验证。

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    *[other] 此登记册保有 { $count } 条 solstone 的 linux 发布的已签名记录，版本 { $version }，签名于 { $date }。
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = 此登记册没有 solstone 的 windows 发布的已签名记录。

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app 是 sol pbc 用明白的话说明我们对自己的软件公布了什么的地方。实际的已签名记录在 transparency.solstone.app。本站带你看这些记录，并直接链回原件。如果这里的任何内容与 transparency.solstone.app 上的一条记录不一致，以那条记录为准。

trust.copy.v1chainclosedatversionnov2recordinthisregi = v1 链在 { $version } 关闭 · 此登记册中无 v2 记录

trust.copy.v1chainclosedatversionv2registernotchecked = v1 链在 { $version } 关闭 · v2 登记册未检查

trust.copy.v1onlynonewsignatures = 仅 v1，没有新签名

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = v2 记录由 verify-v2 覆盖。它对照一份已固定的 sol pbc v2 签名根副本来检查整个登记册。检查通过告诉你：你取到的登记册与你已固定的根所授权的密钥签过的内容一致，每条记录的字节与其已签名描述一致，并且你运行它时 sol pbc 签过的有效期窗口都还没有过去。它不打开记录自己的签名，那是下面的方法 3。它不告诉你，你固定的根就是那个正确的根。这一点要自己对照见证日志的各行，那些行列在密钥页面上。而且它只说明登记册，不说明记录点名的软件。

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release 检查一条 v2 记录。它从你已固定的根出发，经登记册走到这条记录，对照登记册所授权的签名密钥检查记录自己的签名，然后按记录里的 url 获取它点名的每一个文件，并把收到的字节与记录中的长度和 sha256 比较。检查通过告诉你：那一刻送达给你的那些文件，就是 sol pbc 记为那次发布的字节。它不告诉你软件是否安全，也不告诉你你已经有的那份构建就是这些字节。把你自己那份的 sha256 和记录里的自行比较。

trust.copy.wecouldntcompletethecheckusuallyanetworkora = 我们未能完成检查，通常是我们这边的网络或可用性问题。这和检查失败不同，也不是记录有误的证据。

trust.diag.operatordecision2026081218 = 运营决定，2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = 运营决定，2026-08-12/18: 公布被有意暂停

trust.evidence.linkcount = { $count ->
    *[other] 下方 { $count } 条确切链接
}

trust.home.registerrow = { $state ->
    *[empty] 公布已暂停 · 此登记册中无记录
     [hasrecord] 公布已暂停 · 最近记录的发布 { $version }（签名于 { $date }）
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

trust.page.algorithm = 算法

trust.page.authorizationpolicy = 授权策略

trust.page.backtothesoftwareregister = 返回软件登记册

trust.page.breadcrumb = 面包屑

trust.page.buildandverificationreportid = 构建与验证报告，{ $id }

trust.page.chainledgerderived = 链账本（派生）

trust.page.chainposition = 链上位置

trust.page.confidentialprocessingappliance = confidential processing 设备

trust.page.confidentialprocessingappliancerecord1630bf4pub = confidential processing 设备记录，1630bf4: 已公布

trust.page.confidentialprocessingappliancerecord8e4291dpub = confidential processing 设备记录，8e4291d: 已公布

trust.page.confidentialprocessingappliancerecord9968c21pub = confidential processing 设备记录，9968c21: 已公布

trust.page.confidentialprocessingwhitepaper = solstone 里的 confidential processing：你的 journal 在发送之前如何检查这项服务（安全白皮书，PDF）

trust.page.couldnotrunexit2 = 无法运行，退出码 2

trust.page.curlorfetchfails = curl 或 fetch 失败

trust.page.entrysha256 = 条目 sha256

trust.page.entrysignature = 条目签名

trust.page.expectedrecordmissing = 预期记录缺失

trust.page.fingerprint = 密钥指纹

trust.page.footer = 页脚

trust.page.freshnessassertion = 新鲜度断言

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

trust.page.latestrecordedrelease = 最近记录的发布

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = 主导航

trust.page.minisignsignatureovertheentry = 覆盖条目的 minisign 签名

trust.page.minisignsignatureoverthepointer = 覆盖指针的 minisign 签名

trust.page.mutablelatestpointer = 可变的最新指针

trust.page.namesand = { $items }

trust.page.nativeproofreceipts = 原生证明回执

trust.page.nopublishdate = 无公布日期

trust.page.norecord = 无记录

trust.page.norecordatthisversion = 此版本无记录

trust.page.norecordatthisversiontrustsolstoneapp = 此版本无记录 — trust.solstone.app

trust.page.norecordsinthisregister = 此登记册中无记录

trust.page.notarawlink = 不是原始链接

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

trust.page.releasemanifests = 发布清单

trust.page.releaserecord = 发布记录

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

trust.page.signedrecorddsseenvelopeinside = 已签名的记录（内有 DSSE 信封）

trust.page.signerkeyids = 签名者密钥 id

trust.page.signingkey = 签名密钥

trust.page.signingkeyset = 签名密钥集

trust.page.signingthreshold = 签名阈值

trust.page.skiptocontent = 跳到内容

trust.page.software = 软件

trust.page.softwarepublicationregistersummary = 软件公布登记册摘要

trust.page.softwareregister = 软件登记册

trust.page.softwaretrustsolstoneapp = 软件 — trust.solstone.app

trust.page.status = 状态

trust.page.subject = 主题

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

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = 这条记录无法组装。失败正文里的字段一律不显示。

trust.page.thresholdofkeycount = { $threshold } / { $key_count }

trust.page.timestamprole = 时间戳角色

trust.page.trustportalhome = 信任门户主页

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = 两条记录解析到了同一条路由 { $left } { $left_version } 与 { $right } { $right_version}。两条都不显示。

trust.page.unavailable = 不可用

trust.page.unavailablereason = 不可用 { $reason }

trust.page.unavailabletrustsolstoneapp = 不可用 — trust.solstone.app

trust.page.v1tiptofirstv2record = v1 顶端到第一条 v2 记录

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

trust.product.summaryjournalcount = { $count ->
    *[other] 此登记册保有 { $count } 条 solstone 的 journal 发布的已签名记录，最近的版本是 { $version }，签名于 { $date }。
}

trust.software.journalplatforms = journal 最新的记录 { $version } 为 { $platforms } 点名了文件。

trust.vocab.afiledidnotmatchitssigneddescription = 有一个文件与它的已签名描述不符

trust.vocab.afiledidnotparse = 有一个文件无法解析

trust.vocab.anolderversionwasservedthanonealreadyseen = 送达的版本比已经见过的一个更旧

trust.vocab.asignaturedidnotcheckout = 有一个签名没有验证通过

trust.vocab.asserteduntil = 断言至

trust.vocab.av1objectdidnotmatchthemanifest = 有一个 v1 对象与清单不符

trust.vocab.couldnotbechecked = 未能检查

trust.vocab.didnotverify = 没有验证通过

trust.vocab.evidencefreshness = 证据新鲜度

trust.vocab.expired = 已过期

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = 在任意一次发布的原始证据表里，下载 ledger-entry.json、ledger-entry.json.minisig，以及 /keys/ 上点名的已固定密钥文件。然后运行：

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = 它的签名密钥在策略里被标为已泄露

trust.vocab.method1av1recordwithminisign = 方法 1：一条 v1 记录，用 minisign

trust.vocab.method2thev2registerwithverifyv2 = 方法 2：v2 登记册，用 verify-v2

trust.vocab.method3onev2recordwithverifyrelease = 方法 3：一条 v2 记录，用 verify-release

trust.vocab.norecordyet = 还没有记录

trust.vocab.notattempted = 未尝试

trust.vocab.nottimebound = 不限时间

trust.vocab.oneofitssignedvaliditywindowshadpassed = 它的一个已签名有效期窗口已经过去

trust.vocab.partoftheregistercouldnotbefetchedorchecked = 登记册有一部分未能获取或未能检查

trust.vocab.paused = 已暂停

trust.vocab.publication = 公布

trust.vocab.rebuild = 重建

trust.vocab.register = ▤ 登记册

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = 把 /keys/ 上链接的原始根文件按字节原样存成 tuf-root.json。这份存下的副本就是你的固定点。使用前先对照见证日志：找到写着你这份副本的 signed.version 的那一行 sha256，把它的摘要和你这份副本字节的 sha256 比对；把你这份副本为根角色列出的密钥 id，和那一行上方最近的密钥 id 行比对；再确认没有出现更高的版本行，因为日志保留每一个更早版本的行，而固定点只留一份。然后运行：

trust.vocab.signaturedidnotverify = 签名没有验证通过

trust.vocab.signed = ✓ 已签名

trust.vocab.signingkeys = 签名密钥

trust.vocab.solpbcsays = ◆ sol pbc 说明

trust.vocab.solstoneforlinux = 用于 linux 的 solstone

trust.vocab.solstoneformacos = 用于 macos 的 solstone

trust.vocab.solstonefortmux = 用于 tmux 的 solstone

trust.vocab.solstoneforwindows = 用于 windows 的 solstone

trust.vocab.thecheckersownsavedstatedidnotreadback = 检查器自己保存的状态没有读回来

trust.vocab.thejournal = journal

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = 这条记录没有写明它是作为什么公布的

trust.vocab.therootsrolesetupdidnotcheckout = 根的角色配置没有验证通过

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = 这个签名密钥没有被授权给这条记录

trust.vocab.thev1signingkey = v1 签名密钥

trust.vocab.thev2signingroot = v2 签名根

trust.vocab.thewitnessloglinesforthisroot = 此根的见证日志各行

trust.vocab.thisisthesignedrecordofproductversionpublish1 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。它不是 v1 链的最后一条，所以它自己没有新鲜度窗口。只有链的最后一条才有。它的签名保持公布时的原样，今天可以验证。

trust.vocab.thisisthesignedrecordofproductversionpublish2 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。像这样已被取代的条目没有自己的新鲜度窗口，只有链的当前顶端带有单独签名的新鲜度断言。此条目自己的签名保持公布时的原样，今天可以独立验证。

trust.vocab.thisisthesignedrecordofproductversionpublish3 = 这是 { $product } { $version } 的已签名记录，公布于 { $published_utc }。这是链的当前顶端，但它单独签名的新鲜度指针未能检查（{ $reason }）。这说的是这次检查，不是条目自己的签名。条目自己的签名保持公布时的原样，今天可以独立验证。

trust.vocab.thispageshowsonefactratherthanfourseparatea = 此页面显示一个事实，而不是四条分开的轴：没有记录，就没有新鲜度窗口，没有要验证的内容，也没有要重建的内容。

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

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = 用同一份已固定的 tuf-root.json，按记录路径里的产品 id 和版本来点名这条记录，也就是 software/PRODUCT/VERSION，而不是用显示名称。然后运行：
