trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = khẳng định hiệu lực đến { $when }

trust.axis.detail = chi tiết

trust.axis.freshuntilwhen = còn mới đến { $when }

trust.axis.howthiswaschecked = cách kiểm tra

trust.axis.item = mục

trust.axis.key = khóa

trust.axis.notesha256digestbyteslength = { $length ->
    *[other] { $note } { $tok } { $digest } { $length } byte
}

trust.axis.raw = thô

trust.axis.signed = đã ký

trust.axis.signedwhen = đã ký { $when }

trust.axis.stamp = đã hết hạn { $when }

trust.axis.verified = đã xác minh

trust.axis.verifiedwhen = đã xác minh { $when }

trust.chrome.backto = quay lại { $product }

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = tệp kê khai gắn các bản ghi phát hành v1 vào gốc v2 không xác minh được khi dựng trang này ({ $reason }); bước kiểm tra đã dừng tại đây, và đây không phải kết luận về bất kỳ bản ghi v1 nào; kết quả kiểm tra của từng bản ghi nằm trên trang riêng của bản ghi đó.

trust.copy.arecordofproductversionwasexpectedbasisandi = đáng lẽ phải có bản ghi cho { $product } { $version } ({ $basis }) nhưng không thấy trong sổ này. đây là khoảng trống của sổ, không phải bằng chứng về bản phát hành.

trust.copy.asignedvaliditywindowonthisregisterhadpassed = tính đến { $date }, một thời hạn hiệu lực được ký trong sổ này đã kết thúc; các bản ghi chưa được kiểm tra lại sau ngày đó. đây là thông tin về việc khẳng định của sol pbc đã cũ đến đâu, không phải về chữ ký của bất kỳ bản ghi nào.

trust.copy.eachproductbelowshowswhetherithasasignedrec = mỗi sản phẩm bên dưới cho biết có bản ghi đã ký trong sổ này hay không (v1 hoặc v2), và mỗi bản ghi liệt kê chính xác các tệp mà bản ghi bao gồm. ứng dụng phát hành qua kho ứng dụng (ios, android) không có url tệp dựng của sol pbc và cũng không có bản ghi ở đây; đó là cách phân phối bản dựng đó, không phải đánh giá về ứng dụng. sản phẩm không có trong danh sách hoặc phiên bản thiếu bản ghi không phải bằng chứng rằng chưa phát hành gì, mà chỉ có nghĩa sổ này chưa có bản ghi.

trust.copy.everyrecordonthissiteissignedandyoucanchec = mọi bản ghi trên trang web này đều đã ký, và bạn có thể tự mình kiểm tra chữ ký đó bằng khóa công khai chúng tôi công bố kèm theo. chữ ký hợp lệ cho biết bản ghi chưa bị sửa kể từ khi chúng tôi ký; điều đó không cho biết phần mềm có an toàn hay chạy đúng như mô tả không.

trust.copy.newestrecordedreleaseversionsigneddate = bản phát hành ghi nhận mới nhất { $version } (đã ký { $date })

trust.copy.nonepublishedyet = chưa công bố bản nào

trust.copy.publicationtothisregisterispausedrightnowby = việc công bố vào sổ này hiện đang tạm dừng theo quyết định chủ động, không phải do sự cố hay gián đoạn dịch vụ. sol pbc đang tạm giữ các bản ghi đã ký mới cho đến khi chúng tôi ra một đợt phát hành đồng loạt trên mọi nền tảng solstone, và khi đó sẽ xem xét lại việc công bố. mọi bản ghi đã công bố ở đây vẫn được công bố, không đổi và xác minh được đúng như hiện tại.

trust.copy.publishingrecords = đang công bố bản ghi

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc đã tạo gốc ký v2 và gắn các bản ghi phát hành v1 vào đó. chưa có bản ghi phát hành nào được công bố dưới gốc v2. mọi bản ghi v1 vẫn được công bố, giữ nguyên và xác minh được đúng như hiện tại bằng khóa v1.

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc đã tạo gốc ký v2 và gắn các bản ghi phát hành v1 của { $products } vào đó; các bản ghi phát hành v1 còn lại chưa được gắn. chưa có bản ghi phát hành nào được công bố dưới gốc v2. mọi bản ghi v1 vẫn được công bố, giữ nguyên và xác minh được đúng như hiện tại bằng khóa v1.

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc đã tạo gốc ký v2. mọi bản ghi v1 vẫn được công bố, giữ nguyên và xác minh được đúng như hiện tại bằng khóa v1.

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc đã tạo gốc ký v2. chưa có bản ghi phát hành nào được công bố dưới gốc v2. mọi bản ghi v1 vẫn được công bố, giữ nguyên và xác minh được đúng như hiện tại bằng khóa v1.

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc đã công bố các bản ghi đã ký cho một số phần mềm của mình, không nhất thiết là tất cả.

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc công bố các bản ghi phát hành dưới gốc ký v2. bản đầu tiên là { $product } { $version }. trang phần mềm liệt kê sản phẩm nào có bản ghi tại đây.

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = solstone cho linux và solstone cho windows tách biệt với nhật ký; thông tin sổ này hiển thị cho hai ứng dụng đó chỉ áp dụng cho riêng hai ứng dụng.

trust.copy.solstoneisatrademarkofsolpbc = solstone là nhãn hiệu của sol pbc.

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = rằng sổ này hiện chưa có bản ghi đã ký cho bản phát hành windows.

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = rằng sol pbc đã ký một bản ghi nêu đúng các tệp bản dựng đó, mã băm và ngày phát hành, và mỗi mục nối đúng với mục liền trước trong chuỗi.

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = rằng sol pbc đã ký một bản ghi nêu đúng các tệp bản dựng, mã băm và ngày phát hành của bản phát hành này.

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = rằng khóa ký của sol pbc đã chứng thực đúng các tệp bản dựng này (tên, kích thước và mã băm nêu trong bản ghi) vào thời điểm đã nêu, và mục này nối đúng với mục liền trước trong chuỗi.

trust.copy.thatsolstonehasneverbeenreleasedforwindows = rằng solstone chưa bao giờ được phát hành cho windows.

trust.copy.thattheseareallthejournalversionsweverelease = rằng đây là tất cả các phiên bản nhật ký chúng tôi đã phát hành, hoặc phiên bản ghi nhận là phiên bản bạn đang chạy.

trust.copy.thatthesourcecodewepointtoproducedtheseexac = rằng mã nguồn chúng tôi dẫn tới đã tạo ra đúng các byte đó (đó là tuyên bố về reproducible build mà chúng tôi không đưa ra), hoặc rằng đây là phiên bản đang cài hay có thể tải xuống.

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = rằng đây là bản phát hành linux duy nhất của chúng tôi, hoặc là bản bạn đang chạy.

trust.copy.thecommandexited2becauseitcouldntreaditsinp = lệnh thoát với mã 2 vì không đọc được đầu vào, thường là tệp gốc đã ghim; bước kiểm tra đã không chạy, điều này khác với kiểm tra không đạt và không phải bằng chứng về bản ghi.

trust.copy.thecommandexited2becausethepinnedrootcouldnt = lệnh thoát với mã 2 vì không đọc được tệp gốc đã ghim; bước kiểm tra đã không chạy, điều này khác với kiểm tra không đạt và không phải bằng chứng về sổ.

trust.copy.thecommandprintedacceptedandexited0theregist = lệnh in ra { $tok } và thoát với mã 0: sổ bạn tải xuống khớp với nội dung đã ký bởi các khóa mà tệp gốc đã ghim của bạn cho phép, các byte của từng bản ghi khớp với mô tả đã ký, và lúc bạn chạy lệnh, chưa thời hạn hiệu lực đã ký nào kết thúc.

trust.copy.thecommandprintedacceptedreleaserecordandexit = lệnh in ra { $tok } và thoát với mã 0: bản ghi đã xác minh qua tệp gốc đã ghim, chữ ký khớp với một khóa được cho phép, và mọi tệp nêu trong bản ghi đã được tải xuống và khớp với kích thước cùng { $tok2 } đã ghi.

trust.copy.thecommandprintedrejectedwithareasonandexite1 = lệnh in ra { $tok } kèm lý do và thoát với mã 1; hãy đọc lý do. "{ $tok2 }" nghĩa là một thời hạn hiệu lực đã ký của sol pbc đã qua (đó là thông tin về khẳng định của sol pbc, không phải về chữ ký của bất kỳ bản ghi nào). "{ $tok3 }" hoặc "{ $tok4 }" nghĩa là không tải được một đối tượng nên bước kiểm tra chưa hoàn tất. "{ $tok5 }" chỉ tới tệp trên máy của bạn, không phải sổ; "{ $tok6 }" nghĩa là không đọc được hoặc không phân tích cú pháp được một tệp; dòng chi tiết nêu tên trường chứ không phải lúc nào cũng nêu tên tệp, nên ở lần chạy đầu hãy kiểm tra tệp gốc bạn đã lưu trước. mọi lý do khác nghĩa là dữ liệu từ { $tok7 } không khớp khi kiểm tra.

trust.copy.thecommandprintedrejectedwithareasonandexite2 = lệnh in ra { $tok } kèm lý do và thoát với mã 1; hãy đọc lý do. { $tok2 } nghĩa là mã sản phẩm hoặc phiên bản bạn nhập không hợp lệ; { $tok3 } nghĩa là không có bản ghi nào ứng với mã sản phẩm và phiên bản đó (khoảng trống của sổ, không phải bằng chứng về bản phát hành). lý do liên quan đến trust store chỉ tới tệp trên máy của bạn. lý do liên quan đến việc tải tệp nghĩa là không lấy được tệp nên bước kiểm tra chưa hoàn tất. { $tok4 } có cùng nghĩa như ở cách 2. mọi lý do khác, khi dùng đúng lệnh in ở đây, nghĩa là sổ, bản ghi hoặc tệp nêu trong bản ghi, ở bản bạn nhận được, không khớp khi kiểm tra.

trust.copy.thedistributedfilesthemselvesarenthostedonthi = bản thân các tệp phân phối không nằm trên trang bằng chứng này. tên và mã băm của từng tệp nằm trong bản ghi đã ký phía trên. hãy xác minh bằng cách tính mã băm tệp bạn có rồi so với mã băm ở đây, không phải bằng cách bấm một liên kết.

trust.copy.theproductsbelowaretheoneswevepublishedatle = các sản phẩm bên dưới là những sản phẩm chúng tôi đã công bố ít nhất một bản ghi đã ký. sản phẩm không có trong danh sách, hoặc khoảng trống giữa hai phiên bản đã ghi nhận của một sản phẩm có trong danh sách, không phải bằng chứng rằng chưa phát hành gì. điều đó chỉ có nghĩa sổ này chưa có bản ghi, tức là thông tin về sổ chứ không phải về những gì chúng tôi đã phát hành.

trust.copy.therearethreewaystocheckwhatisherev1record = có ba cách kiểm tra nội dung ở đây. bản ghi v1 kiểm tra bằng minisign và khóa v1; toàn bộ sổ v2 kiểm tra bằng verify-v2 với tệp gốc v2 đã ghim; một bản ghi v2 kiểm tra bằng verify-release, lệnh này cũng mở chữ ký riêng của bản ghi và tải các tệp mà bản ghi nêu tên. trang của từng bản ghi cho biết bản ghi thuộc chuỗi nào.

trust.copy.therecordforversiondidnotverifyreasonsonoth = bản ghi cho { $version } không xác minh được ({ $reason }), nên không hiển thị nội dung nào của bản ghi đó ở đây.

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = bản ghi nêu rõ điều bản ghi chứng minh và điều bản ghi không chứng minh; cả hai danh sách bên dưới đều hiển thị nguyên văn từ bản ghi đã ký.

trust.copy.theregistermovesfromthev1tipprevtothefirst = sổ chuyển từ đỉnh chuỗi v1, { $prev }, sang bản ghi v2 đầu tiên, { $next }. các phiên bản giữa hai mốc đó không có bản ghi ở đây; đó là thông tin về sổ, không phải về những gì đã phát hành.

trust.copy.theresnorecordhereforthatversionthatisntevi = không có bản ghi nào cho phiên bản đó ở đây. đó không phải bằng chứng rằng phiên bản chưa phát hành, mà chỉ có nghĩa là sổ của chúng tôi không có mục đã ký cho phiên bản đó.

trust.copy.theresnorecordhereforversionthechainrunsfro = không có bản ghi cho { $version } ở đây; chuỗi chạy từ { $prev } đến { $next } mà bỏ qua phiên bản đó, và khoảng trống trong sổ không phải bằng chứng rằng { $version } chưa bao giờ được phát hành.

trust.copy.theresnothingatthisaddressheadbacktothetrus = không có gì ở địa chỉ này. quay lại trang chính của cổng tin cậy, hoặc kiểm tra sổ phần mềm cho một sản phẩm cụ thể.

trust.copy.theselinesarepublishedatmorethanonelocation = các dòng này được công bố tại nhiều địa chỉ do sol pbc quản lý, liệt kê bên dưới; đây là nguồn đối chiếu cho tệp gốc bạn đã ghim, bản thân không phải gốc tin cậy. trong log nhân chứng, mỗi phiên bản gốc thêm một dòng sha256, và dòng key id áp dụng cho mọi dòng sha256 bên dưới, chỉ xuất hiện lại khi bộ khóa thay đổi.

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = chữ ký khớp. đúng bản ghi này trùng với nội dung chúng tôi đã ký và chưa bị chỉnh sửa.

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = chữ ký không khớp. đừng tin cậy bản sao này, và cho chúng tôi biết bạn nhận được bản sao đó bằng cách nào.

trust.copy.thev1chainofproductclosedatversionitishist = chuỗi v1 của { $product } đã đóng tại { $version }. đây là dữ liệu lịch sử, vẫn đã ký và vẫn xác minh được bằng khóa v1; không có gì bị ký lại hay di chuyển.

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = chuỗi v1 không ghi nhận bản phát hành solstone cho windows nào và đã đóng, nên sẽ không bao giờ ghi nhận bản nào. mọi bản ghi solstone cho windows sẽ xuất hiện dưới gốc v2 và trang này sẽ hiển thị.

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    *[other] bản ghi phát hành v1 ({ $count } đối tượng) được gắn vào gốc v2 bằng tệp kê khai đã ký, và toàn bộ đã khớp khi dựng trang này.
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    *[other] bản ghi phát hành v1 của { $products } ({ $count } đối tượng) được gắn vào gốc v2 bằng tệp kê khai đã ký, và tệp kê khai này đã khớp khi dựng trang này; các bản ghi phát hành v1 còn lại chưa được gắn.
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = sổ v2 không xác minh được khi dựng trang này ({ $reason }), nên không hiển thị nội dung nào từ sổ đó ở đây. đây là thông tin về bước kiểm tra này, không phải về bất kỳ bản ghi nào.

trust.copy.thisfiledescribesthev1chaininthev1chainsow = tệp này mô tả chuỗi v1 bằng đúng lời lẽ của chuỗi v1, và hiển thị nguyên văn như đã công bố.

trust.copy.thisisthesignedrecordofproductversionpublish1 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. con trỏ độ mới ký riêng của sản phẩm có hiệu lực đến { $valid_until }; thời hạn đó đã qua, và chuỗi v1 chứa bản ghi này đã đóng nên không có con trỏ v1 mới hơn gia hạn. bản ghi và chữ ký vẫn nguyên vẹn như đã công bố và vẫn xác minh được hôm nay.

trust.copy.thisisthesignedrecordofproductversionpublish2 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. con trỏ độ mới ký riêng của sản phẩm có hiệu lực đến { $valid_until }; thời hạn đó đã qua, phản ánh việc chúng tôi tạm dừng công bố chứ không phải sự cố với bản ghi. bản ghi và chữ ký vẫn nguyên vẹn như đã công bố và vẫn xác minh được hôm nay.

trust.copy.thisisthev2releaserecordofproductversionsig = đây là bản ghi phát hành v2 của { $product } { $version }, đã ký { $issued_at }. bản ghi nêu đúng các byte cuối cùng mà sol pbc ghi nhận cho bản phát hành này: url, kích thước và { $tok } của từng tệp. độ mới của sổ được khẳng định đến { $asserted_until }.

trust.copy.thiskeyverifieseverysignedrecordpublishedint = khóa này xác minh mọi bản ghi đã ký được công bố trong sổ này.

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = khóa này chỉ xác minh chuỗi v1; khóa không ký gì mới.

trust.copy.thispageisaboutproductthesolstoneappthejour = trang này nói về { $product }, ứng dụng solstone. nhật ký là một sản phẩm riêng, có bản ghi riêng.

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = sổ này còn giữ bản ghi cho { $products }; trang web này chưa có trang riêng cho các sản phẩm đó nên liên kết thẳng tới bản ghi thô.

trust.copy.thisregisterhasnosignedrecordsforawindowsre = sổ này chưa có bản ghi đã ký nào cho bản phát hành windows. đó là thông tin về những gì chúng tôi đã công bố vào sổ, không phải nhận định về việc solstone có chạy trên windows hay không. không có bản ghi ở đây nghĩa là chúng tôi chưa ghi nhận bản nào, không phải không có bản nào để ghi nhận.

trust.copy.thisregisterholdsav2releaserecordofproductv1 = sổ này giữ một bản ghi phát hành v2 của { $product } { $version }, đã ký { $issued_at }.

trust.copy.thisregisterholdsav2releaserecordofproductv2 = sổ này giữ một bản ghi phát hành v2 của { $product } { $version }, đã ký { $issued_at }. lịch sử v1 của { $product } vẫn nằm bên dưới, không đổi và vẫn xác minh được bằng khóa v1.

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    *[other] sổ này giữ { $count } bản ghi đã ký cho bản phát hành linux của solstone, gần nhất là phiên bản { $version }, công bố { $date }.
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = sổ này chưa giữ bản ghi đã ký nào cho bản phát hành windows của solstone.

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app là nơi sol pbc giải thích dễ hiểu những gì chúng tôi đã công bố về phần mềm của chúng tôi. các bản ghi đã ký thực tế nằm tại transparency.solstone.app; trang web này trình bày lại và liên kết thẳng về bản gốc. nếu có điểm nào không khớp với bản ghi trên transparency.solstone.app, hãy tin bản ghi gốc đó.

trust.copy.v1chainclosedatversionnov2recordinthisregi = chuỗi v1 đã đóng tại { $version } · chưa có bản ghi v2 trong sổ này

trust.copy.v1chainclosedatversionv2registernotchecked = chuỗi v1 đã đóng tại { $version } · chưa kiểm tra sổ v2

trust.copy.v1onlynonewsignatures = chỉ v1, không có chữ ký mới

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = bản ghi v2 được kiểm tra bằng verify-v2, lệnh đối chiếu toàn bộ sổ với bản sao đã ghim của gốc ký v2 từ sol pbc. kiểm tra đạt nghĩa là sổ bạn tải xuống khớp với nội dung được ký bởi các khóa mà tệp gốc đã ghim cho phép, các byte của từng bản ghi khớp với mô tả đã ký, và lúc bạn chạy lệnh, chưa thời hạn hiệu lực đã ký nào của sol pbc kết thúc. lệnh này không mở chữ ký riêng của từng bản ghi (đó là cách 3 bên dưới), và không cho biết tệp gốc bạn ghim có đúng không (bạn tự đối chiếu với các dòng log nhân chứng trên trang khóa). lệnh cũng chỉ xác minh sổ, không xác minh phần mềm nêu trong bản ghi.

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release kiểm tra một bản ghi v2. lệnh đi từ tệp gốc đã ghim tới bản ghi qua sổ, kiểm tra chữ ký riêng của bản ghi bằng các khóa ký mà sổ cho phép, rồi tải mọi tệp nêu trong bản ghi từ url đã ghi và so sánh các byte nhận được với kích thước và mã sha256 đã ghi. kiểm tra đạt nghĩa là các tệp bạn nhận được tại thời điểm đó đúng là các byte mà sol pbc ghi nhận cho bản phát hành. lệnh không khẳng định phần mềm an toàn, hay bản dựng trên máy bạn trùng với các byte đó; hãy tự so sánh sha256 của bản sao bạn có với bản ghi.

trust.copy.wecouldntcompletethecheckusuallyanetworkora = không hoàn tất được bước kiểm tra, thường do sự cố mạng hoặc hệ thống bên chúng tôi; điều này khác với kiểm tra không đạt và không phải bằng chứng rằng bản ghi bị sai.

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

trust.diag.operatordecision2026081218 = quyết định vận hành, 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = quyết định vận hành, 2026-08-12/18: việc công bố đang chủ động tạm dừng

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
    *[other] { $count } liên kết chính xác bên dưới
}

trust.home.registerrow = { $state ->
    *[empty] đã tạm dừng công bố · chưa có bản ghi nào trong sổ này
     [hasrecord] đã tạm dừng công bố · bản phát hành ghi nhận mới nhất { $version } (công bố { $date })
}

trust.home.verifylead = { $lead ->
    *[v1] cách tự mình xác minh một bản ghi
     [v2] cách tự mình xác minh nội dung ở đây
}

trust.keys.linklabel = { $label ->
    *[v1] khóa công khai
     [v2] khóa ký
}

trust.keys.namedasexpectedatbuildtime = được đặt tên đúng như dự kiến lúc dựng bản

trust.keys.rootintro = { $key_count ->
    *[other] đây là gốc ký v2 của sol pbc, phiên bản { $root_version }: { $key_count } mã khóa (key id), cần { $threshold } chữ ký. gốc này gia hạn hàng năm, và mọi dòng log nhân chứng trước đó vẫn được công bố khi gia hạn.
}

trust.keys.thepinnedrootinthepublicverifierrepository = tệp gốc đã ghim trong kho mã công cụ xác minh công khai

trust.keys.thewitnesslogonsolpbcorg = log nhân chứng trên solpbc.org

trust.page.aboutthisregister = giới thiệu về sổ này

trust.page.aboutthisregistertrustsolstoneapp = giới thiệu về sổ này · trust.solstone.app

trust.page.acceptedexit0 = { $tok }, mã thoát 0

trust.page.acceptedreleaserecordexit0 = { $tok }, mã thoát 0

trust.page.active = đang hoạt động

trust.page.algorithm = thuật toán

trust.page.authorizationpolicy = chính sách ủy quyền

trust.page.backtothesoftwareregister = quay lại sổ phần mềm

trust.page.breadcrumb = điều hướng phân cấp

trust.page.buildandverificationreportid = báo cáo bản dựng và xác minh, { $id }

trust.page.chainledgerderived = chuỗi bản phát hành (được tính ra)

trust.page.chainposition = vị trí trong chuỗi

trust.page.confidentialprocessingappliance = máy chủ xử lý bảo mật

trust.page.confidentialprocessingappliancerecord1630bf4pub = bản ghi máy chủ xử lý bảo mật, 1630bf4: đã công bố

trust.page.confidentialprocessingappliancerecord8bd8173pub = bản ghi máy chủ xử lý bảo mật, 8bd8173: đã công bố

trust.page.confidentialprocessingappliancerecord8e4291dpub = bản ghi máy chủ xử lý bảo mật, 8e4291d: đã công bố

trust.page.confidentialprocessingappliancerecord9968c21pub = bản ghi máy chủ xử lý bảo mật, 9968c21: đã công bố

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (bài nghiên cứu bảo mật, PDF)

trust.page.couldnotrunexit2 = không chạy được, mã thoát 2

trust.page.curlorfetchfails = lỗi curl hoặc tải tệp

trust.page.degraded = chạy kém

trust.page.ed25519 = ed25519

trust.page.entrysha256 = sha256 của mục

trust.page.entrysignature = chữ ký mục

trust.page.expectedrecordmissing = thiếu bản ghi dự kiến

trust.page.fingerprint = mã nhận diện

trust.page.footer = chân trang

trust.page.freshnessassertion = khẳng định độ mới

trust.page.fullpublickeytext = toàn bộ khóa công khai

trust.page.godeeper = xem kỹ hơn

trust.page.home = trang chính

trust.page.immutableentry = mục bất biến

trust.page.issuedat = phát hành lúc

trust.page.issuetime = thời điểm phát hành

trust.page.keys = khóa

trust.page.keystrustsolstoneapp = khóa · trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = ghi nhận mới nhất

trust.page.latestrecordedrelease = bản phát hành ghi nhận mới nhất

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = điều hướng chính

trust.page.minisignsignatureovertheentry = chữ ký minisign trên mục

trust.page.minisignsignatureoverthepointer = chữ ký minisign trên con trỏ

trust.page.missingsubject = thiếu chủ thể

trust.page.mutablelatestpointer = con trỏ mới nhất có thể thay đổi

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } và { $last }

trust.page.nativeproofreceipts = xác nhận kiểm chứng gốc

trust.page.noevidenceobjectatname = không có đối tượng bằng chứng tại { $name }

trust.page.nopublishdate = không có ngày công bố

trust.page.norecord = không có bản ghi

trust.page.norecordatthisversion = không có bản ghi cho phiên bản này

trust.page.norecordatthisversiontrustsolstoneapp = không có bản ghi cho phiên bản này · trust.solstone.app

trust.page.norecordsinthisregister = chưa có bản ghi nào trong sổ này

trust.page.norecordwasconstructedforthisproduct = không dựng được bản ghi nào cho sản phẩm này

trust.page.notarawlink = không phải liên kết thô

trust.page.notcheckedbecausethetipentryitselfcouldnotb = chưa kiểm tra vì bản thân mục đỉnh chuỗi không dựng được

trust.page.notfoundtrustsolstoneapp = không tìm thấy · trust.solstone.app

trust.page.outcome = kết quả

trust.page.pinnedroot = tệp gốc đã ghim

trust.page.pointersignature = chữ ký con trỏ

trust.page.policysha256 = sha256 chính sách

trust.page.product = sản phẩm

trust.page.products = sản phẩm

trust.page.producttrustsolstoneapp = { $product } · { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } · { $tok }

trust.page.rawevidence = bằng chứng thô

trust.page.rawkeyfile = tệp khóa thô

trust.page.rawrootfile = tệp gốc thô

trust.page.readingtheresult = đọc kết quả

trust.page.record = bản ghi

trust.page.recordedbytes = byte đã ghi nhận

trust.page.recordproduct = sản phẩm của bản ghi

trust.page.rejectedexit11 = { $tok }, mã thoát 1

trust.page.rejectedexit12 = { $tok }, mã thoát 1

trust.page.releasemanifests = tệp kê khai phát hành

trust.page.releaserecord = bản ghi phát hành

trust.page.retired = đã ngừng dùng

trust.page.rootfilesha256 = sha256 tệp gốc

trust.page.rootkeyids = mã khóa (key id) của gốc

trust.page.rootversion = phiên bản gốc

trust.page.seqseqgenesis = { $tok } { $seq } khởi đầu

trust.page.seqseqpreviousversion = { $tok } { $seq } trước đó { $version }

trust.page.sha256digestlengthbytes = { $length ->
    *[other] { $tok } { $digest } · { $length } byte
}

trust.page.signaturefailstoverify = chữ ký không xác minh được

trust.page.signatureverifies = chữ ký đã xác minh

trust.page.signedledgerentry = mục sổ đã ký

trust.page.signedpointer = con trỏ đã ký

trust.page.signedrecorddsseenvelopeinside = bản ghi đã ký (bọc DSSE bên trong)

trust.page.signerkeyids = mã khóa (key id) của người ký

trust.page.signingkey = khóa ký

trust.page.signingkeyset = bộ khóa ký

trust.page.signingthreshold = ngưỡng chữ ký

trust.page.skiptocontent = chuyển đến nội dung

trust.page.software = phần mềm

trust.page.softwarepublicationregistersummary = tóm tắt sổ công bố phần mềm

trust.page.softwareregister = sổ phần mềm

trust.page.softwaretrustsolstoneapp = phần mềm · trust.solstone.app

trust.page.state = { $state }

trust.page.status = trạng thái

trust.page.subject = chủ thể

trust.page.targetpath = đường dẫn đích

trust.page.targetsha256 = sha256 đích

trust.page.technicalfields = trường kỹ thuật

trust.page.thecommand = lệnh

trust.page.thederivedchainledger = chuỗi bản phát hành được tính ra

trust.page.thejournalsrecords = bản ghi của nhật ký

trust.page.theregisterataglance = tổng quan sổ

trust.page.thesoftwareregister = sổ phần mềm

trust.page.thisisnotastatementaboutanyrecordtherawevi = đây không phải nhận định về bất kỳ bản ghi nào. bằng chứng thô vẫn nằm tại transparency.solstone.app.

trust.page.thisportalcannotpresentcollidingrecords = trang này không thể hiển thị các bản ghi trùng nhau

trust.page.thisportalcannotpresentcollidingrecordstrusts = trang này không thể hiển thị các bản ghi trùng nhau · trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = trang này hiện không thể hiển thị sổ

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = không dựng được bản ghi này. không có trường nào từ nội dung lỗi được hiển thị.

trust.page.thresholdofkeycount = { $threshold } trong { $key_count }

trust.page.timestamprole = vai trò dấu thời gian

trust.page.trustportalhome = trang chính của cổng tin cậy

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = hai bản ghi trỏ về cùng một tuyến { $left } { $left_version } và { $right } { $right_version }. không bản nào được hiển thị.

trust.page.unavailable = không có sẵn

trust.page.unavailablereason = không có sẵn { $reason }

trust.page.unavailabletrustsolstoneapp = hiện không dùng được · trust.solstone.app

trust.page.v1tiptofirstv2record = đỉnh v1 tới bản ghi v2 đầu tiên

trust.page.valid = hợp lệ

trust.page.verify = xác minh

trust.page.verifyarecordyourself = tự mình xác minh một bản ghi

trust.page.verifythisrecordyourself = tự mình xác minh bản ghi này

trust.page.verifytrustsolstoneapp = xác minh · trust.solstone.app

trust.page.verifywhatishereyourself = tự mình xác minh nội dung ở đây

trust.page.versionversion = phiên bản { $version }

trust.page.viewproduct = xem { $product }

trust.page.wedonthaveapageatthataddress = không có trang nào ở địa chỉ đó

trust.page.whatitmeans = ý nghĩa

trust.page.whatthisdoesnotprove = những gì điều này không chứng minh

trust.page.whatthisproves = những gì điều này chứng minh

trust.page.whycoverageisstatednotimplied = vì sao phạm vi được nêu rõ thay vì ngụ ý

trust.page.windows = windows

trust.picker.browser = ngôn ngữ trình duyệt

trust.picker.current = ngôn ngữ: { $language }

trust.picker.label = ngôn ngữ

trust.product.recordunavailable = không kiểm tra được bản ghi cho { $version } ({ $reason }), nên không hiển thị nội dung nào của bản ghi đó ở đây.

trust.product.summaryempty = sổ này chưa giữ bản ghi đã ký nào cho { $product }.

trust.product.summaryfailed = không dựng được bản ghi nào cho { $product } từ sổ này.

trust.product.summaryjournalcount = { $count ->
    *[other] sổ này giữ { $count } bản ghi đã ký cho bản phát hành nhật ký của solstone, gần nhất là phiên bản { $version }, công bố { $date }.
}

trust.product.summarynov1v2unchecked = không có bản ghi v1 nào được liệt kê cho { $product }; không kiểm tra được sổ v2.

trust.product.summarynovalidv2 = không có bản ghi v1 nào được liệt kê cho { $product }; xem các mục v2 bên dưới.

trust.product.summarytipfailed = không dựng được bản ghi mới nhất cho { $product } từ sổ này.

trust.product.summarytipinvalid = bản ghi cho { $product } ({ $version }) không xác minh được khi dựng trang này. xem phần xác minh bên dưới để biết lý do.

trust.product.summarytipunavailable = không kiểm tra được bản ghi cho { $product } ({ $version }) khi dựng trang này. xem phần xác minh bên dưới để biết lý do.

trust.product.summaryv1failed = không dựng được một bản ghi v1 cho { $product } từ sổ này.

trust.product.versionsummaryfresh = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. con trỏ độ mới ký riêng của sản phẩm có hiệu lực đến { $valid_until }. bản ghi và chữ ký đã xác minh khi dựng trang này.

trust.product.versionsummaryinvalid = mục này cho { $product } { $version } không xác minh được khi dựng trang này. xem phần xác minh bên dưới để biết lý do.

trust.product.versionsummaryunavailable = không kiểm tra được mục này cho { $product } { $version } khi dựng trang này. xem phần xác minh bên dưới để biết lý do.

trust.software.journalplatforms = bản ghi mới nhất của nhật ký, { $version }, liệt kê tệp cho { $platforms }.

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

trust.vocab.afiledidnotmatchitssigneddescription = một tệp không khớp với mô tả đã ký

trust.vocab.afiledidnotparse = một tệp không phân tích cú pháp được

trust.vocab.anolderversionwasservedthanonealreadyseen = nhận được phiên bản cũ hơn phiên bản đã thấy trước đó

trust.vocab.asignaturedidnotcheckout = một chữ ký không khớp

trust.vocab.asserteduntil = khẳng định hiệu lực đến

trust.vocab.av1objectdidnotmatchthemanifest = một đối tượng v1 không khớp với tệp kê khai

trust.vocab.couldnotbechecked = không kiểm tra được

trust.vocab.didnotverify = không xác minh được

trust.vocab.evidencefreshness = độ mới của bằng chứng

trust.vocab.expired = đã hết hạn

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = từ bảng bằng chứng thô của bất kỳ bản phát hành nào, hãy tải ledger-entry.json, ledger-entry.json.minisig và tệp khóa đã ghim nêu tại /keys/. rồi chạy:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = khóa ký của bản ghi bị đánh dấu là đã lộ trong chính sách

trust.vocab.method1av1recordwithminisign = cách 1: bản ghi v1, dùng minisign

trust.vocab.method2thev2registerwithverifyv2 = cách 2: sổ v2, dùng verify-v2

trust.vocab.method3onev2recordwithverifyrelease = cách 3: một bản ghi v2, dùng verify-release

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = chưa có bản ghi

trust.vocab.notattempted = chưa chạy

trust.vocab.nottimebound = không giới hạn thời gian

trust.vocab.oneofitssignedvaliditywindowshadpassed = một trong các thời hạn hiệu lực được ký đã kết thúc

trust.vocab.partoftheregistercouldnotbefetchedorchecked = không tải hoặc kiểm tra được một phần của sổ

trust.vocab.paused = đã tạm dừng

trust.vocab.publication = công bố

trust.vocab.rebuild = dựng lại

trust.vocab.register = ▤ sổ

trust.vocab.releasetimeline = dòng thời gian phát hành

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = lưu tệp gốc thô liên kết tại /keys/ thành tuf-root.json, giữ nguyên từng byte; bản sao đã lưu đó là bản ghim của bạn. trước khi dùng, hãy đối chiếu với log nhân chứng: tìm dòng sha256 nêu signed.version của bản sao và so mã băm trong dòng đó với sha256 của toàn bộ byte trong bản sao; đối chiếu các mã khóa (key id) của vai trò gốc trong bản sao với dòng key id gần nhất phía trên; rồi xác nhận không có dòng phiên bản nào cao hơn, vì log giữ mọi dòng phiên bản cũ trong khi bản ghim chỉ giữ một. rồi chạy:

trust.vocab.signaturedidnotverify = chữ ký không xác minh được

trust.vocab.signed = ✓ đã ký

trust.vocab.signingkeys = khóa ký

trust.vocab.solpbcsays = ◆ sol pbc cho biết

trust.vocab.solstoneforlinux = solstone cho linux

trust.vocab.solstoneformacos = solstone cho macos

trust.vocab.solstonefortmux = solstone cho tmux

trust.vocab.solstoneforwindows = solstone cho windows

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = không đọc lại được trạng thái đã lưu của chính trình kiểm tra

trust.vocab.thecheckreportedreason = bước kiểm tra báo "{ $reason }"

trust.vocab.thejournal = nhật ký

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = bản ghi không nêu tên đã dùng khi công bố

trust.vocab.therootsrolesetupdidnotcheckout = thiết lập vai trò của tệp gốc không khớp

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = khóa ký không được phép dùng cho bản ghi này

trust.vocab.thev1signingkey = khóa ký v1

trust.vocab.thev2signingroot = gốc ký v2

trust.vocab.thewitnessloglinesforthisroot = các dòng log nhân chứng cho gốc này

trust.vocab.thisisthesignedrecordofproductversionpublish1 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. đây không phải mục cuối trong chuỗi v1 nên không mang thời hạn hiệu lực riêng; chỉ mục cuối cùng của chuỗi mới có. chữ ký vẫn nguyên vẹn như đã công bố và vẫn xác minh được hôm nay.

trust.vocab.thisisthesignedrecordofproductversionpublish2 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. các mục đã bị thay thế như mục này không có thời hạn hiệu lực riêng; chỉ đỉnh hiện tại của chuỗi mới mang khẳng định độ mới ký riêng. chữ ký riêng của mục này vẫn nguyên vẹn như đã công bố và hôm nay vẫn xác minh độc lập được.

trust.vocab.thisisthesignedrecordofproductversionpublish3 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. đây là đỉnh hiện tại của chuỗi, nhưng không kiểm tra được con trỏ độ mới ký riêng của mục ({ $reason }); đây là thông tin về bước kiểm tra này, không phải về chữ ký riêng của mục, vốn vẫn nguyên vẹn như đã công bố và hôm nay vẫn xác minh độc lập được.

trust.vocab.thispageshowsonefactratherthanfourseparatea = trang này hiển thị một thông tin thay vì bốn trục tách biệt: khi chưa có bản ghi nào thì không có thời hạn hiệu lực, không có gì để xác minh và không có gì để dựng lại.

trust.vocab.thisportalisforallofsolstonenotonlythejour = trang này dành cho toàn bộ solstone, không chỉ riêng nhật ký. sản phẩm được liệt kê ở đây khi sol pbc công bố bản ghi phát hành cho sản phẩm đó, và sản phẩm đã liệt kê mà chưa có bản ghi sẽ ghi rõ.

trust.vocab.v1record = bản ghi v1

trust.vocab.v1releasetimelineclosedchain = dòng thời gian phát hành v1 (chuỗi đã đóng)

trust.vocab.v2record = bản ghi v2

trust.vocab.v2registernotchecked = chưa kiểm tra sổ v2

trust.vocab.v2releaserecords = bản ghi phát hành v2

trust.vocab.verification = việc xác minh

trust.vocab.verifier = ⟳ trình xác minh

trust.vocab.whattherecordsaysitproves = điều bản ghi nêu là chứng minh được

trust.vocab.whatthev1recordsdonotprove = điều các bản ghi v1 không chứng minh

trust.vocab.whatthev1recordsprove = điều các bản ghi v1 chứng minh

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = với cùng tệp tuf-root.json đã ghim, hãy gọi tên bản ghi theo mã sản phẩm và phiên bản như trong đường dẫn software/PRODUCT/VERSION, không theo tên hiển thị, rồi chạy:

trust.whitepapers.columndescribes = mô tả dịch vụ vào ngày

trust.whitepapers.columnpublished = đã công bố

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.columnversion = phiên bản

trust.whitepapers.currentversion = { $version } (hiện tại)

trust.whitepapers.footnote = phiên bản { $version } là phiên bản công khai đầu tiên. để kiểm tra một bản sao, so sánh mã SHA-256 của bản sao với mã ở đây.

trust.whitepapers.heading = bài nghiên cứu

trust.whitepapers.homelink = mọi phiên bản công khai của bài viết này

trust.whitepapers.lead = chúng tôi cập nhật bài viết này khi dịch vụ thay đổi. các phiên bản cũ vẫn giữ nguyên ở đây như lúc công bố để bạn vẫn đọc được phiên bản mà một trích dẫn nêu. mỗi bản mô tả dịch vụ tại thời điểm đó, và một số điều trong đó không còn đúng nữa.

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.readcurrent = đọc phiên bản hiện tại (phiên bản { $version }, PDF)

trust.whitepapers.title = bài nghiên cứu · trust.solstone.app
