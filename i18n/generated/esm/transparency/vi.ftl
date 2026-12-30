m74727573742e61626f75742e626f6479 = sol pbc release transparency — { "https://transparency.solstone.app/releases/" }{ "\u000a" }{ "\u000a" }what this surface attests:{ "\u000a" }- what sol pbc released: for each product release, a signed ledger entry{ "\u000a" }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ "\u000a" }  the companion release manifests and install/smoke proof receipts.{ "\u000a" }- that it is immutable: release entries and keys live under create-only,{ "\u000a" }  indefinitely retained object paths; nothing under releases/{ "<product>" }/v/{ "\u000a" }  or releases/keys/ is ever overwritten or deleted.{ "\u000a" }- that history is publicly reconstructible: entries are hash-chained,{ "\u000a" }  signed with the key below, and independently witnessed; anyone can{ "\u000a" }  re-derive and verify the full chain from this surface alone.{ "\u000a" }{ "\u000a" }what this surface does NOT claim:{ "\u000a" }- it does not claim the released binaries provably match their source (no{ "\u000a" }  reproducible-build claim). the guarantee is that any later rewrite of{ "\u000a" }  history is detectable, not that the original attestation is infallible.{ "\u000a" }{ "\u000a" }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ "\u000a" }publishes a successor key cross-signed by its predecessor in the same{ "\u000a" }directory.{ "\u000a" }{ "\u000a" }delivery surfaces (where the attested bytes are actually served):{ "\u000a" }- solstone-journal: { "https://pypi.org/project/solstone-journal/" } (with the{ "\u000a" }  solstone, solstone-core, solstone-journal-cuda, and{ "\u000a" }  solstone-journal-models packages on the same index){ "\u000a" }- solstone-windows: { "https://solstone.app/download/windows" }{ "\u000a" }- solstone-linux: { "https://github.com/solpbc/solstone-linux/releases" }{ "\u000a" }{ "\u000a" }note: "schema" URLs inside ledger entries are version identifiers, not{ "\u000a" }dereferenceable documents.

m74727573742e617869732e6173736572746564756e74696c7768656e = khẳng định hiệu lực đến { $when }

m74727573742e617869732e64657461696c = chi tiết

m74727573742e617869732e6672657368756e74696c7768656e = còn mới đến { $when }

m74727573742e617869732e686f7774686973776173636865636b6564 = cách kiểm tra

m74727573742e617869732e6974656d = mục

m74727573742e617869732e6b6579 = khóa

m74727573742e617869732e6e6f746573686132353664696765737462797465736c656e677468 = { $i18nCategory ->
   *[other] { $note } { "sha256" } { $digest } { NUMBER($length, useGrouping: 0) } byte
}

m74727573742e617869732e726177 = thô

m74727573742e617869732e7369676e6564 = đã ký

m74727573742e617869732e7369676e65647768656e = đã ký { $when }

m74727573742e617869732e7374616d70 = đã hết hạn { $when }

m74727573742e617869732e7665726966696564 = đã xác minh

m74727573742e617869732e76657269666965647768656e = đã xác minh { $when }

m74727573742e6368726f6d652e6261636b746f = quay lại { $product }

m74727573742e636c61696d732e646f65736e6f7470726f7665 = { $claim }

m74727573742e636c61696d732e646f657370726f7665 = { $claim }

m74727573742e636f70792e616d616e696665737462696e64696e67746865763172656c656173657265636f726473696e746f74686576 = tệp kê khai gắn các bản ghi phát hành v1 vào gốc v2 không xác minh được khi dựng trang này ({ $reason }); bước kiểm tra đã dừng tại đây, và đây không phải kết luận về bất kỳ bản ghi v1 nào; kết quả kiểm tra của từng bản ghi nằm trên trang riêng của bản ghi đó.

m74727573742e636f70792e617265636f72646f6670726f6475637476657273696f6e77617365787065637465646261736973616e6469 = đáng lẽ phải có bản ghi cho { $product } { $version } ({ $basis }) nhưng không thấy trong sổ này. đây là khoảng trống của sổ, không phải bằng chứng về bản phát hành.

m74727573742e636f70792e617369676e656476616c696469747977696e646f776f6e746869737265676973746572686164706173736564 = tính đến { $date }, một thời hạn hiệu lực được ký trong sổ này đã kết thúc; các bản ghi chưa được kiểm tra lại sau ngày đó. đây là thông tin về việc khẳng định của sol pbc đã cũ đến đâu, không phải về chữ ký của bất kỳ bản ghi nào.

m74727573742e636f70792e6561636870726f6475637462656c6f7773686f7773776865746865726974686173617369676e6564726563 = mỗi sản phẩm bên dưới cho biết có bản ghi đã ký trong sổ này hay không (v1 hoặc v2), và mỗi bản ghi liệt kê chính xác các tệp mà bản ghi bao gồm. ứng dụng phát hành qua kho ứng dụng (ios, android) không có url tệp dựng của sol pbc và cũng không có bản ghi ở đây; đó là cách phân phối bản dựng đó, không phải đánh giá về ứng dụng. sản phẩm không có trong danh sách hoặc phiên bản thiếu bản ghi không phải bằng chứng rằng chưa phát hành gì, mà chỉ có nghĩa sổ này chưa có bản ghi.

m74727573742e636f70792e65766572797265636f72646f6e746869737369746569737369676e6564616e64796f7563616e63686563 = mọi bản ghi trên trang web này đều đã ký, và bạn có thể tự mình kiểm tra chữ ký đó bằng khóa công khai chúng tôi công bố kèm theo. chữ ký hợp lệ cho biết bản ghi chưa bị sửa kể từ khi chúng tôi ký; điều đó không cho biết phần mềm có an toàn hay chạy đúng như mô tả không.

m74727573742e636f70792e6e65776573747265636f7264656472656c6561736576657273696f6e7369676e656464617465 = bản phát hành ghi nhận mới nhất { $version } (đã ký { $date })

m74727573742e636f70792e6e6f6e657075626c6973686564796574 = chưa công bố bản nào

m74727573742e636f70792e7075626c69636174696f6e746f746869737265676973746572697370617573656472696768746e6f776279 = việc công bố vào sổ này hiện đang tạm dừng theo quyết định chủ động, không phải do sự cố hay gián đoạn dịch vụ. sol pbc đang tạm giữ các bản ghi đã ký mới cho đến khi chúng tôi ra một đợt phát hành đồng loạt trên mọi nền tảng solstone, và khi đó sẽ xem xét lại việc công bố. mọi bản ghi đã công bố ở đây vẫn được công bố, không đổi và xác minh được đúng như hiện tại.

m74727573742e636f70792e7075626c697368696e677265636f726473 = đang công bố bản ghi

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746831 = sol pbc đã tạo gốc ký v2 và gắn các bản ghi phát hành v1 vào đó. chưa có bản ghi phát hành nào được công bố dưới gốc v2. mọi bản ghi v1 vẫn được công bố, giữ nguyên và xác minh được đúng như hiện tại bằng khóa v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f74616e64626f756e64746832 = sol pbc đã tạo gốc ký v2 và gắn các bản ghi phát hành v1 của { $products } vào đó; các bản ghi phát hành v1 còn lại chưa được gắn. chưa có bản ghi phát hành nào được công bố dưới gốc v2. mọi bản ghi v1 vẫn được công bố, giữ nguyên và xác minh được đúng như hiện tại bằng khóa v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f7465766572797631726563 = sol pbc đã tạo gốc ký v2. mọi bản ghi v1 vẫn được công bố, giữ nguyên và xác minh được đúng như hiện tại bằng khóa v1.

m74727573742e636f70792e736f6c7062636861736372656174656469747376327369676e696e67726f6f746e6f72656c6561736572 = sol pbc đã tạo gốc ký v2. chưa có bản ghi phát hành nào được công bố dưới gốc v2. mọi bản ghi v1 vẫn được công bố, giữ nguyên và xác minh được đúng như hiện tại bằng khóa v1.

m74727573742e636f70792e736f6c7062636861737075626c69736865647369676e65647265636f726473666f72736f6d656f66697473 = sol pbc đã công bố các bản ghi đã ký cho một số phần mềm của mình, không nhất thiết là tất cả.

m74727573742e636f70792e736f6c7062637075626c697368657372656c656173657265636f726473756e64657269747376327369676e69 = sol pbc công bố các bản ghi phát hành dưới gốc ký v2. bản đầu tiên là { $product } { $version }. trang phần mềm liệt kê sản phẩm nào có bản ghi tại đây.

m74727573742e636f70792e736f6c73746f6e65666f726c696e7578616e64736f6c73746f6e65666f7277696e646f777361726573657061 = solstone cho linux và solstone cho windows tách biệt với nhật ký; thông tin sổ này hiển thị cho hai ứng dụng đó chỉ áp dụng cho riêng hai ứng dụng.

m74727573742e636f70792e736f6c73746f6e6569736174726164656d61726b6f66736f6c706263 = solstone là nhãn hiệu của sol pbc.

m74727573742e636f70792e746861746f7572726567697374657263757272656e746c796861736e6f7369676e65647265636f7264666f72 = rằng sổ này hiện chưa có bản ghi đã ký cho bản phát hành windows.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468657365657861637461727469 = rằng sol pbc đã ký một bản ghi nêu đúng các tệp bản dựng đó, mã băm và ngày phát hành, và mỗi mục nối đúng với mục liền trước trong chuỗi.

m74727573742e636f70792e74686174736f6c7062637369676e6564617265636f72646e616d696e677468697372656c65617365736578 = rằng sol pbc đã ký một bản ghi nêu đúng các tệp bản dựng, mã băm và ngày phát hành của bản phát hành này.

m74727573742e636f70792e74686174736f6c706263737369676e696e676b65796174746573746564746865736565786163746172746966 = rằng khóa ký của sol pbc đã chứng thực đúng các tệp bản dựng này (tên, kích thước và mã băm nêu trong bản ghi) vào thời điểm đã nêu, và mục này nối đúng với mục liền trước trong chuỗi.

m74727573742e636f70792e74686174736f6c73746f6e656861736e657665726265656e72656c6561736564666f7277696e646f7773 = rằng solstone chưa bao giờ được phát hành cho windows.

m74727573742e636f70792e746861747468657365617265616c6c7468656a6f75726e616c76657273696f6e737765766572656c65617365 = rằng đây là tất cả các phiên bản nhật ký chúng tôi đã phát hành, hoặc phiên bản ghi nhận là phiên bản bạn đang chạy.

m74727573742e636f70792e74686174746865736f75726365636f64657765706f696e74746f70726f6475636564746865736565786163 = rằng mã nguồn chúng tôi dẫn tới đã tạo ra đúng các byte đó (đó là tuyên bố về reproducible build mà chúng tôi không đưa ra), hoặc rằng đây là phiên bản đang cài hay có thể tải xuống.

m74727573742e636f70792e746861747468697369737468656f6e6c796c696e757872656c65617365776576656d6164656f72746861 = rằng đây là bản phát hành linux duy nhất của chúng tôi, hoặc là bản bạn đang chạy.

m74727573742e636f70792e746865636f6d6d616e6465786974656432626563617573656974636f756c646e7472656164697473696e70 = lệnh thoát với mã 2 vì không đọc được đầu vào, thường là tệp gốc đã ghim; bước kiểm tra đã không chạy, điều này khác với kiểm tra không đạt và không phải bằng chứng về bản ghi.

m74727573742e636f70792e746865636f6d6d616e64657869746564326265636175736574686570696e6e6564726f6f74636f756c646e74 = lệnh thoát với mã 2 vì không đọc được tệp gốc đã ghim; bước kiểm tra đã không chạy, điều này khác với kiểm tra không đạt và không phải bằng chứng về sổ.

m74727573742e636f70792e746865636f6d6d616e647072696e7465646163636570746564616e6465786974656430746865726567697374 = lệnh in ra { "ACCEPTED" } và thoát với mã 0: sổ bạn tải xuống khớp với nội dung đã ký bởi các khóa mà tệp gốc đã ghim của bạn cho phép, các byte của từng bản ghi khớp với mô tả đã ký, và lúc bạn chạy lệnh, chưa thời hạn hiệu lực đã ký nào kết thúc.

m74727573742e636f70792e746865636f6d6d616e647072696e746564616363657074656472656c656173657265636f7264616e6465786974 = lệnh in ra { "accepted release record" } và thoát với mã 0: bản ghi đã xác minh qua tệp gốc đã ghim, chữ ký khớp với một khóa được cho phép, và mọi tệp nêu trong bản ghi đã được tải xuống và khớp với kích thước cùng { "sha256" } đã ghi.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746531 = lệnh in ra { "REJECTED" } kèm lý do và thoát với mã 1; hãy đọc lý do. "{ "expired" }" nghĩa là một thời hạn hiệu lực đã ký của sol pbc đã qua (đó là thông tin về khẳng định của sol pbc, không phải về chữ ký của bất kỳ bản ghi nào). "{ "unavailable" }" hoặc "{ "retrieval-failed" }" nghĩa là không tải được một đối tượng nên bước kiểm tra chưa hoàn tất. "{ "trust-store-corrupt" }" chỉ tới tệp trên máy của bạn, không phải sổ; "{ "malformed" }" nghĩa là không đọc được hoặc không phân tích cú pháp được một tệp; dòng chi tiết nêu tên trường chứ không phải lúc nào cũng nêu tên tệp, nên ở lần chạy đầu hãy kiểm tra tệp gốc bạn đã lưu trước. mọi lý do khác nghĩa là dữ liệu từ { "transparency.solstone.app" } không khớp khi kiểm tra.

m74727573742e636f70792e746865636f6d6d616e647072696e74656472656a65637465647769746861726561736f6e616e64657869746532 = lệnh in ra { "rejected:" } kèm lý do và thoát với mã 1; hãy đọc lý do. { "invalid-coordinate" } nghĩa là mã sản phẩm hoặc phiên bản bạn nhập không hợp lệ; { "record-missing" } nghĩa là không có bản ghi nào ứng với mã sản phẩm và phiên bản đó (khoảng trống của sổ, không phải bằng chứng về bản phát hành). lý do liên quan đến trust store chỉ tới tệp trên máy của bạn. lý do liên quan đến việc tải tệp nghĩa là không lấy được tệp nên bước kiểm tra chưa hoàn tất. { "expired" } có cùng nghĩa như ở cách 2. mọi lý do khác, khi dùng đúng lệnh in ở đây, nghĩa là sổ, bản ghi hoặc tệp nêu trong bản ghi, ở bản bạn nhận được, không khớp khi kiểm tra.

m74727573742e636f70792e746865646973747269627574656466696c65737468656d73656c7665736172656e74686f737465646f6e746869 = bản thân các tệp phân phối không nằm trên trang bằng chứng này. tên và mã băm của từng tệp nằm trong bản ghi đã ký phía trên. hãy xác minh bằng cách tính mã băm tệp bạn có rồi so với mã băm ở đây, không phải bằng cách bấm một liên kết.

m74727573742e636f70792e74686570726f647563747362656c6f776172657468656f6e6573776576657075626c697368656461746c65 = các sản phẩm bên dưới là những sản phẩm chúng tôi đã công bố ít nhất một bản ghi đã ký. sản phẩm không có trong danh sách, hoặc khoảng trống giữa hai phiên bản đã ghi nhận của một sản phẩm có trong danh sách, không phải bằng chứng rằng chưa phát hành gì. điều đó chỉ có nghĩa sổ này chưa có bản ghi, tức là thông tin về sổ chứ không phải về những gì chúng tôi đã phát hành.

m74727573742e636f70792e7468657265617265746872656577617973746f636865636b7768617469736865726576317265636f7264 = có ba cách kiểm tra nội dung ở đây. bản ghi v1 kiểm tra bằng minisign và khóa v1; toàn bộ sổ v2 kiểm tra bằng verify-v2 với tệp gốc v2 đã ghim; một bản ghi v2 kiểm tra bằng verify-release, lệnh này cũng mở chữ ký riêng của bản ghi và tải các tệp mà bản ghi nêu tên. trang của từng bản ghi cho biết bản ghi thuộc chuỗi nào.

m74727573742e636f70792e7468657265636f7264666f7276657273696f6e6469646e6f74766572696679726561736f6e736f6e6f7468 = bản ghi cho { $version } không xác minh được ({ $reason }), nên không hiển thị nội dung nào của bản ghi đó ở đây.

m74727573742e636f70792e7468657265636f7264737461746573776861746974646f6573616e64646f65736e6f7470726f7665626f = bản ghi nêu rõ điều bản ghi chứng minh và điều bản ghi không chứng minh; cả hai danh sách bên dưới đều hiển thị nguyên văn từ bản ghi đã ký.

m74727573742e636f70792e74686572656769737465726d6f76657366726f6d746865763174697070726576746f7468656669727374 = sổ chuyển từ đỉnh chuỗi v1, { $prev }, sang bản ghi v2 đầu tiên, { $next }. các phiên bản giữa hai mốc đó không có bản ghi ở đây; đó là thông tin về sổ, không phải về những gì đã phát hành.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f727468617476657273696f6e7468617469736e74657669 = không có bản ghi nào cho phiên bản đó ở đây. đó không phải bằng chứng rằng phiên bản chưa phát hành, mà chỉ có nghĩa là sổ của chúng tôi không có mục đã ký cho phiên bản đó.

m74727573742e636f70792e7468657265736e6f7265636f726468657265666f7276657273696f6e746865636861696e72756e7366726f = không có bản ghi cho { $version } ở đây; chuỗi chạy từ { $prev } đến { $next } mà bỏ qua phiên bản đó, và khoảng trống trong sổ không phải bằng chứng rằng { $version } chưa bao giờ được phát hành.

m74727573742e636f70792e7468657265736e6f7468696e6761747468697361646472657373686561646261636b746f74686574727573 = không có gì ở địa chỉ này. quay lại trang chính của cổng tin cậy, hoặc kiểm tra sổ phần mềm cho một sản phẩm cụ thể.

m74727573742e636f70792e74686573656c696e65736172657075626c697368656461746d6f72657468616e6f6e656c6f636174696f6e = các dòng này được công bố tại nhiều địa chỉ do sol pbc quản lý, liệt kê bên dưới; đây là nguồn đối chiếu cho tệp gốc bạn đã ghim, bản thân không phải gốc tin cậy. trong log nhân chứng, mỗi phiên bản gốc thêm một dòng sha256, và dòng key id áp dụng cho mọi dòng sha256 bên dưới, chỉ xuất hiện lại khi bộ khóa thay đổi.

m74727573742e636f70792e7468657369676e6174757265636865636b736f75747468697365786163747265636f72646d61746368657377 = chữ ký khớp. đúng bản ghi này trùng với nội dung chúng tôi đã ký và chưa bị chỉnh sửa.

m74727573742e636f70792e7468657369676e6174757265646f65736e74636865636b6f7574646f6e74747275737474686973636f7079 = chữ ký không khớp. đừng tin cậy bản sao này, và cho chúng tôi biết bạn nhận được bản sao đó bằng cách nào.

m74727573742e636f70792e7468657631636861696e6f6670726f64756374636c6f736564617476657273696f6e6974697368697374 = chuỗi v1 của { $product } đã đóng tại { $version }. đây là dữ liệu lịch sử, vẫn đã ký và vẫn xác minh được bằng khóa v1; không có gì bị ký lại hay di chuyển.

m74727573742e636f70792e7468657631636861696e7265636f726465646e6f72656c656173656f66736f6c73746f6e65666f7277696e = chuỗi v1 không ghi nhận bản phát hành solstone cho windows nào và đã đóng, nên sẽ không bao giờ ghi nhận bản nào. mọi bản ghi solstone cho windows sẽ xuất hiện dưới gốc v2 và trang này sẽ hiển thị.

m74727573742e636f70792e746865763172656c656173657265636f726473636f756e746f626a65637473617265626f756e64696e746f = { $i18nCategory ->
   *[other] bản ghi phát hành v1 ({ NUMBER($count, useGrouping: 0) } đối tượng) được gắn vào gốc v2 bằng tệp kê khai đã ký, và toàn bộ đã khớp khi dựng trang này.
}

m74727573742e636f70792e746865763172656c656173657265636f7264736f6670726f6475637473636f756e746f626a65637473617265 = { $i18nCategory ->
   *[other] bản ghi phát hành v1 của { $products } ({ NUMBER($count, useGrouping: 0) } đối tượng) được gắn vào gốc v2 bằng tệp kê khai đã ký, và tệp kê khai này đã khớp khi dựng trang này; các bản ghi phát hành v1 còn lại chưa được gắn.
}

m74727573742e636f70792e746865763272656769737465726469646e6f747665726966797768656e74686973706167657761736275 = sổ v2 không xác minh được khi dựng trang này ({ $reason }), nên không hiển thị nội dung nào từ sổ đó ở đây. đây là thông tin về bước kiểm tra này, không phải về bất kỳ bản ghi nào.

m74727573742e636f70792e7468697366696c656465736372696265737468657631636861696e696e7468657631636861696e736f77 = tệp này mô tả chuỗi v1 bằng đúng lời lẽ của chuỗi v1, và hiển thị nguyên văn như đã công bố.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. con trỏ độ mới ký riêng của sản phẩm có hiệu lực đến { $valid_until }; thời hạn đó đã qua, và chuỗi v1 chứa bản ghi này đã đóng nên không có con trỏ v1 mới hơn gia hạn. bản ghi và chữ ký vẫn nguyên vẹn như đã công bố và vẫn xác minh được hôm nay.

m74727573742e636f70792e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. con trỏ độ mới ký riêng của sản phẩm có hiệu lực đến { $valid_until }; thời hạn đó đã qua, phản ánh việc chúng tôi tạm dừng công bố chứ không phải sự cố với bản ghi. bản ghi và chữ ký vẫn nguyên vẹn như đã công bố và vẫn xác minh được hôm nay.

m74727573742e636f70792e746869736973746865763272656c656173657265636f72646f6670726f6475637476657273696f6e736967 = đây là bản ghi phát hành v2 của { $product } { $version }, đã ký { $issued_at }. bản ghi nêu đúng các byte cuối cùng mà sol pbc ghi nhận cho bản phát hành này: url, kích thước và { "sha256" } của từng tệp. độ mới của sổ được khẳng định đến { $asserted_until }.

m74727573742e636f70792e746869736b6579766572696669657365766572797369676e65647265636f72647075626c6973686564696e74 = khóa này xác minh mọi bản ghi đã ký được công bố trong sổ này.

m74727573742e636f70792e746869736b657976657269666965737468657631636861696e6f6e6c7969747369676e736e6f7468696e67 = khóa này chỉ xác minh chuỗi v1; khóa không ký gì mới.

m74727573742e636f70792e7468697370616765697361626f757470726f64756374746865736f6c73746f6e656170707468656a6f7572 = trang này nói về { $product }, ứng dụng solstone. nhật ký là một sản phẩm riêng, có bản ghi riêng.

m74727573742e636f70792e746869737265676973746572616c736f686f6c64737265636f726473666f7270726f64756374737468697370 = sổ này còn giữ bản ghi cho { $products }; trang web này chưa có trang riêng cho các sản phẩm đó nên liên kết thẳng tới bản ghi thô.

m74727573742e636f70792e7468697372656769737465726861736e6f7369676e65647265636f726473666f726177696e646f77737265 = sổ này chưa có bản ghi đã ký nào cho bản phát hành windows. đó là thông tin về những gì chúng tôi đã công bố vào sổ, không phải nhận định về việc solstone có chạy trên windows hay không. không có bản ghi ở đây nghĩa là chúng tôi chưa ghi nhận bản nào, không phải không có bản nào để ghi nhận.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747631 = sổ này giữ một bản ghi phát hành v2 của { $product } { $version }, đã ký { $issued_at }.

m74727573742e636f70792e746869737265676973746572686f6c647361763272656c656173657265636f72646f6670726f647563747632 = sổ này giữ một bản ghi phát hành v2 của { $product } { $version }, đã ký { $issued_at }. lịch sử v1 của { $product } vẫn nằm bên dưới, không đổi và vẫn xác minh được bằng khóa v1.

m74727573742e636f70792e746869737265676973746572686f6c6473636f756e747369676e65647265636f7264666f72736f6c73746f6e65 = { $i18nCategory ->
   *[other] sổ này giữ { NUMBER($count, useGrouping: 0) } bản ghi đã ký cho bản phát hành linux của solstone, gần nhất là phiên bản { $version }, công bố { $date }.
}

m74727573742e636f70792e746869737265676973746572686f6c64736e6f7369676e65647265636f726473666f72736f6c73746f6e6573 = sổ này chưa giữ bản ghi đã ký nào cho bản phát hành windows của solstone.

m74727573742e636f70792e7472757374736f6c73746f6e6561707069737768657265736f6c7062636578706c61696e73696e706c6169 = trust.solstone.app là nơi sol pbc giải thích dễ hiểu những gì chúng tôi đã công bố về phần mềm của chúng tôi. các bản ghi đã ký thực tế nằm tại transparency.solstone.app; trang web này trình bày lại và liên kết thẳng về bản gốc. nếu có điểm nào không khớp với bản ghi trên transparency.solstone.app, hãy tin bản ghi gốc đó.

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e6e6f76327265636f7264696e7468697372656769 = chuỗi v1 đã đóng tại { $version } · chưa có bản ghi v2 trong sổ này

m74727573742e636f70792e7631636861696e636c6f736564617476657273696f6e763272656769737465726e6f74636865636b6564 = chuỗi v1 đã đóng tại { $version } · chưa kiểm tra sổ v2

m74727573742e636f70792e76316f6e6c796e6f6e65777369676e617475726573 = chỉ v1, không có chữ ký mới

m74727573742e636f70792e76327265636f726473617265636f7665726564627976657269667976327768696368636865636b73746865 = bản ghi v2 được kiểm tra bằng verify-v2, lệnh đối chiếu toàn bộ sổ với bản sao đã ghim của gốc ký v2 từ sol pbc. kiểm tra đạt nghĩa là sổ bạn tải xuống khớp với nội dung được ký bởi các khóa mà tệp gốc đã ghim cho phép, các byte của từng bản ghi khớp với mô tả đã ký, và lúc bạn chạy lệnh, chưa thời hạn hiệu lực đã ký nào của sol pbc kết thúc. lệnh này không mở chữ ký riêng của từng bản ghi (đó là cách 3 bên dưới), và không cho biết tệp gốc bạn ghim có đúng không (bạn tự đối chiếu với các dòng log nhân chứng trên trang khóa). lệnh cũng chỉ xác minh sổ, không xác minh phần mềm nêu trong bản ghi.

m74727573742e636f70792e76657269667972656c65617365636865636b736f6e6576327265636f7264697477616c6b7366726f6d796f = verify-release kiểm tra một bản ghi v2. lệnh đi từ tệp gốc đã ghim tới bản ghi qua sổ, kiểm tra chữ ký riêng của bản ghi bằng các khóa ký mà sổ cho phép, rồi tải mọi tệp nêu trong bản ghi từ url đã ghi và so sánh các byte nhận được với kích thước và mã sha256 đã ghi. kiểm tra đạt nghĩa là các tệp bạn nhận được tại thời điểm đó đúng là các byte mà sol pbc ghi nhận cho bản phát hành. lệnh không khẳng định phần mềm an toàn, hay bản dựng trên máy bạn trùng với các byte đó; hãy tự so sánh sha256 của bản sao bạn có với bản ghi.

m74727573742e636f70792e7765636f756c646e74636f6d706c657465746865636865636b757375616c6c79616e6574776f726b6f7261 = không hoàn tất được bước kiểm tra, thường do sự cố mạng hoặc hệ thống bên chúng tôi; điều này khác với kiểm tra không đạt và không phải bằng chứng rằng bản ghi bị sai.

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

m74727573742e646961672e6f70657261746f726465636973696f6e32303236303831323138 = quyết định vận hành, 2026-08-12/18

m74727573742e646961672e6f70657261746f726465636973696f6e323032363038313231387075626c69636174696f6e697364656c6962 = quyết định vận hành, 2026-08-12/18: việc công bố đang chủ động tạm dừng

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
   *[other] { NUMBER($count, useGrouping: 0) } liên kết chính xác bên dưới
}

m74727573742e686f6d652e7265676973746572726f77_v656d707479 = đã tạm dừng công bố · chưa có bản ghi nào trong sổ này

m74727573742e686f6d652e7265676973746572726f77_v6861737265636f7264 = đã tạm dừng công bố · bản phát hành ghi nhận mới nhất { $version } (công bố { $date })

m74727573742e686f6d652e7665726966796c656164_v7631 = cách tự mình xác minh một bản ghi

m74727573742e686f6d652e7665726966796c656164_v7632 = cách tự mình xác minh nội dung ở đây

m74727573742e6b6579732e6c696e6b6c6162656c_v7631 = khóa công khai

m74727573742e6b6579732e6c696e6b6c6162656c_v7632 = khóa ký

m74727573742e6b6579732e6e616d65646173657870656374656461746275696c6474696d65 = được đặt tên đúng như dự kiến lúc dựng bản

m74727573742e6b6579732e726f6f74696e74726f = { $i18nCategory ->
   *[other] đây là gốc ký v2 của sol pbc, phiên bản { $root_version }: { NUMBER($key_count, useGrouping: 0) } mã khóa (key id), cần { NUMBER($threshold, useGrouping: 0) } chữ ký. gốc này gia hạn hàng năm, và mọi dòng log nhân chứng trước đó vẫn được công bố khi gia hạn.
}

m74727573742e6b6579732e74686570696e6e6564726f6f74696e7468657075626c696376657269666965727265706f7369746f7279 = tệp gốc đã ghim trong kho mã công cụ xác minh công khai

m74727573742e6b6579732e7468657769746e6573736c6f676f6e736f6c7062636f7267 = log nhân chứng trên solpbc.org

m74727573742e706167652e61626f7574746869737265676973746572 = giới thiệu về sổ này

m74727573742e706167652e61626f75747468697372656769737465727472757374736f6c73746f6e65617070 = giới thiệu về sổ này · trust.solstone.app

m74727573742e706167652e61636365707465646578697430 = { "ACCEPTED" }, mã thoát 0

m74727573742e706167652e616363657074656472656c656173657265636f72646578697430 = { "accepted release record" }, mã thoát 0

m74727573742e706167652e616374697665 = đang hoạt động

m74727573742e706167652e616c676f726974686d = thuật toán

m74727573742e706167652e617574686f72697a6174696f6e706f6c696379 = chính sách ủy quyền

m74727573742e706167652e6261636b746f746865736f6674776172657265676973746572 = quay lại sổ phần mềm

m74727573742e706167652e62726561646372756d62 = điều hướng phân cấp

m74727573742e706167652e6275696c64616e64766572696669636174696f6e7265706f72746964 = báo cáo bản dựng và xác minh, { $id }

m74727573742e706167652e636861696e6c656467657264657269766564 = chuỗi bản phát hành (được tính ra)

m74727573742e706167652e636861696e706f736974696f6e = vị trí trong chuỗi

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e6365 = máy chủ xử lý bảo mật

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726431363330626634707562 = bản ghi máy chủ xử lý bảo mật, 1630bf4: đã công bố

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438626438313733707562 = bản ghi máy chủ xử lý bảo mật, 8bd8173: đã công bố

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726438653432393164707562 = bản ghi máy chủ xử lý bảo mật, 8e4291d: đã công bố

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e676170706c69616e63657265636f726439393638633231707562 = bản ghi máy chủ xử lý bảo mật, 9968c21: đã công bố

m74727573742e706167652e636f6e666964656e7469616c70726f63657373696e6777686974657061706572 = confidential processing in solstone: how your journal checks the service before it sends (bài nghiên cứu bảo mật, PDF)

m74727573742e706167652e636f756c646e6f7472756e6578697432 = không chạy được, mã thoát 2

m74727573742e706167652e6375726c6f7266657463686661696c73 = lỗi curl hoặc tải tệp

m74727573742e706167652e6465677261646564 = chạy kém

m74727573742e706167652e65643235353139 = ed25519

m74727573742e706167652e656e747279736861323536 = sha256 của mục

m74727573742e706167652e656e7472797369676e6174757265 = chữ ký mục

m74727573742e706167652e65787065637465647265636f72646d697373696e67 = thiếu bản ghi dự kiến

m74727573742e706167652e66696e6765727072696e74 = mã nhận diện

m74727573742e706167652e666f6f746572 = chân trang

m74727573742e706167652e66726573686e657373617373657274696f6e = khẳng định độ mới

m74727573742e706167652e66756c6c7075626c69636b657974657874 = toàn bộ khóa công khai

m74727573742e706167652e676f646565706572 = xem kỹ hơn

m74727573742e706167652e686f6d65 = trang chính

m74727573742e706167652e696d6d757461626c65656e747279 = mục bất biến

m74727573742e706167652e6973737565646174 = phát hành lúc

m74727573742e706167652e697373756574696d65 = thời điểm phát hành

m74727573742e706167652e6b657973 = khóa

m74727573742e706167652e6b6579737472757374736f6c73746f6e65617070 = khóa · trust.solstone.app

m74727573742e706167652e6c6162656c636f756e74 = { $label } (×{ NUMBER($count, useGrouping: 0) })

m74727573742e706167652e6c61746573747265636f72646564 = ghi nhận mới nhất

m74727573742e706167652e6c61746573747265636f7264656472656c65617365 = bản phát hành ghi nhận mới nhất

m74727573742e706167652e6c696e7578 = linux

m74727573742e706167652e6d6163 = mac

m74727573742e706167652e6d61696e6e617669676174696f6e = điều hướng chính

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865656e747279 = chữ ký minisign trên mục

m74727573742e706167652e6d696e697369676e7369676e61747572656f766572746865706f696e746572 = chữ ký minisign trên con trỏ

m74727573742e706167652e6d697373696e677375626a656374 = thiếu chủ thể

m74727573742e706167652e6d757461626c656c6174657374706f696e746572 = con trỏ mới nhất có thể thay đổi

m74727573742e706167652e6e616d6573616e64 = { $items }

m74727573742e706167652e6e616d65736974656d = { $head }, { $tail }

m74727573742e706167652e6e616d657370616972 = { $first } và { $last }

m74727573742e706167652e6e617469766570726f6f667265636569707473 = xác nhận kiểm chứng gốc

m74727573742e706167652e6e6f65766964656e63656f626a65637461746e616d65 = không có đối tượng bằng chứng tại { $name }

m74727573742e706167652e6e6f7075626c69736864617465 = không có ngày công bố

m74727573742e706167652e6e6f7265636f7264 = không có bản ghi

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e = không có bản ghi cho phiên bản này

m74727573742e706167652e6e6f7265636f726461747468697376657273696f6e7472757374736f6c73746f6e65617070 = không có bản ghi cho phiên bản này · trust.solstone.app

m74727573742e706167652e6e6f7265636f726473696e746869737265676973746572 = chưa có bản ghi nào trong sổ này

m74727573742e706167652e6e6f7265636f7264776173636f6e7374727563746564666f727468697370726f64756374 = không dựng được bản ghi nào cho sản phẩm này

m74727573742e706167652e6e6f74617261776c696e6b = không phải liên kết thô

m74727573742e706167652e6e6f74636865636b656462656361757365746865746970656e747279697473656c66636f756c646e6f7462 = chưa kiểm tra vì bản thân mục đỉnh chuỗi không dựng được

m74727573742e706167652e6e6f74666f756e647472757374736f6c73746f6e65617070 = không tìm thấy · trust.solstone.app

m74727573742e706167652e6f7574636f6d65 = kết quả

m74727573742e706167652e70696e6e6564726f6f74 = tệp gốc đã ghim

m74727573742e706167652e706f696e7465727369676e6174757265 = chữ ký con trỏ

m74727573742e706167652e706f6c696379736861323536 = sha256 chính sách

m74727573742e706167652e70726f64756374 = sản phẩm

m74727573742e706167652e70726f6475637473 = sản phẩm

m74727573742e706167652e70726f647563747472757374736f6c73746f6e65617070 = { $product } · { "trust.solstone.app" }

m74727573742e706167652e70726f6475637476657273696f6e7472757374736f6c73746f6e65617070 = { $product } { $version } · { "trust.solstone.app" }

m74727573742e706167652e72617765766964656e6365 = bằng chứng thô

m74727573742e706167652e7261776b657966696c65 = tệp khóa thô

m74727573742e706167652e726177726f6f7466696c65 = tệp gốc thô

m74727573742e706167652e72656164696e67746865726573756c74 = đọc kết quả

m74727573742e706167652e7265636f7264 = bản ghi

m74727573742e706167652e7265636f726465646279746573 = byte đã ghi nhận

m74727573742e706167652e7265636f726470726f64756374 = sản phẩm của bản ghi

m74727573742e706167652e72656a6563746564657869743131 = { "REJECTED" }, mã thoát 1

m74727573742e706167652e72656a6563746564657869743132 = { "rejected:" }, mã thoát 1

m74727573742e706167652e72656c656173656d616e696665737473 = tệp kê khai phát hành

m74727573742e706167652e72656c656173657265636f7264 = bản ghi phát hành

m74727573742e706167652e72657469726564 = đã ngừng dùng

m74727573742e706167652e726f6f7466696c65736861323536 = sha256 tệp gốc

m74727573742e706167652e726f6f746b6579696473 = mã khóa (key id) của gốc

m74727573742e706167652e726f6f7476657273696f6e = phiên bản gốc

m74727573742e706167652e73657173657167656e65736973 = { "seq" } { NUMBER($seq, useGrouping: 0) } khởi đầu

m74727573742e706167652e73657173657170726576696f757376657273696f6e = { "seq" } { NUMBER($seq, useGrouping: 0) } trước đó { $version }

m74727573742e706167652e7368613235366469676573746c656e6774686279746573 = { $i18nCategory ->
   *[other] { "sha256" } { $digest } · { NUMBER($length, useGrouping: 0) } byte
}

m74727573742e706167652e7369676e61747572656661696c73746f766572696679 = chữ ký không xác minh được

m74727573742e706167652e7369676e61747572657665726966696573 = chữ ký đã xác minh

m74727573742e706167652e7369676e65646c6564676572656e747279 = mục sổ đã ký

m74727573742e706167652e7369676e6564706f696e746572 = con trỏ đã ký

m74727573742e706167652e7369676e65647265636f726464737365656e76656c6f7065696e73696465 = bản ghi đã ký (bọc DSSE bên trong)

m74727573742e706167652e7369676e65726b6579696473 = mã khóa (key id) của người ký

m74727573742e706167652e7369676e696e676b6579 = khóa ký

m74727573742e706167652e7369676e696e676b6579736574 = bộ khóa ký

m74727573742e706167652e7369676e696e677468726573686f6c64 = ngưỡng chữ ký

m74727573742e706167652e736b6970746f636f6e74656e74 = chuyển đến nội dung

m74727573742e706167652e736f667477617265 = phần mềm

m74727573742e706167652e736f6674776172657075626c69636174696f6e726567697374657273756d6d617279 = tóm tắt sổ công bố phần mềm

m74727573742e706167652e736f6674776172657265676973746572 = sổ phần mềm

m74727573742e706167652e736f6674776172657472757374736f6c73746f6e65617070 = phần mềm · trust.solstone.app

m74727573742e706167652e7374617465 = { $state }

m74727573742e706167652e737461747573 = trạng thái

m74727573742e706167652e7375626a656374 = chủ thể

m74727573742e706167652e74617267657470617468 = đường dẫn đích

m74727573742e706167652e746172676574736861323536 = sha256 đích

m74727573742e706167652e746563686e6963616c6669656c6473 = trường kỹ thuật

m74727573742e706167652e746865636f6d6d616e64 = lệnh

m74727573742e706167652e74686564657269766564636861696e6c6564676572 = chuỗi bản phát hành được tính ra

m74727573742e706167652e7468656a6f75726e616c737265636f726473 = bản ghi của nhật ký

m74727573742e706167652e7468657265676973746572617461676c616e6365 = tổng quan sổ

m74727573742e706167652e746865736f6674776172657265676973746572 = sổ phần mềm

m74727573742e706167652e7468697369736e6f746173746174656d656e7461626f7574616e797265636f7264746865726177657669 = đây không phải nhận định về bất kỳ bản ghi nào. bằng chứng thô vẫn nằm tại transparency.solstone.app.

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473 = trang này không thể hiển thị các bản ghi trùng nhau

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74636f6c6c6964696e677265636f726473747275737473 = trang này không thể hiển thị các bản ghi trùng nhau · trust.solstone.app

m74727573742e706167652e74686973706f7274616c63616e6e6f7470726573656e74746865726567697374657272696768746e6f77 = trang này hiện không thể hiển thị sổ

m74727573742e706167652e746869737265636f7264636f756c646e6f746265636f6e73747275637465646e6f6669656c647366726f6d = không dựng được bản ghi này. không có trường nào từ nội dung lỗi được hiển thị.

m74727573742e706167652e7468726573686f6c646f666b6579636f756e74 = { NUMBER($threshold, useGrouping: 0) } trong { NUMBER($key_count, useGrouping: 0) }

m74727573742e706167652e74696d657374616d70726f6c65 = vai trò dấu thời gian

m74727573742e706167652e7472757374706f7274616c686f6d65 = trang chính của cổng tin cậy

m74727573742e706167652e7472757374736f6c73746f6e65617070 = trust.solstone.app

m74727573742e706167652e74776f7265636f7264737265736f6c766564746f74686573616d65726f7574656c6566746c656674766572 = hai bản ghi trỏ về cùng một tuyến { $left } { $left_version } và { $right } { $right_version }. không bản nào được hiển thị.

m74727573742e706167652e756e617661696c61626c65 = không có sẵn

m74727573742e706167652e756e617661696c61626c65726561736f6e = không có sẵn { $reason }

m74727573742e706167652e756e617661696c61626c657472757374736f6c73746f6e65617070 = hiện không dùng được · trust.solstone.app

m74727573742e706167652e7631746970746f666972737476327265636f7264 = đỉnh v1 tới bản ghi v2 đầu tiên

m74727573742e706167652e76616c6964 = hợp lệ

m74727573742e706167652e766572696679 = xác minh

m74727573742e706167652e766572696679617265636f7264796f757273656c66 = tự mình xác minh một bản ghi

m74727573742e706167652e766572696679746869737265636f7264796f757273656c66 = tự mình xác minh bản ghi này

m74727573742e706167652e7665726966797472757374736f6c73746f6e65617070 = xác minh · trust.solstone.app

m74727573742e706167652e76657269667977686174697368657265796f757273656c66 = tự mình xác minh nội dung ở đây

m74727573742e706167652e76657273696f6e76657273696f6e = phiên bản { $version }

m74727573742e706167652e7669657770726f64756374 = xem { $product }

m74727573742e706167652e7765646f6e7468617665617061676561747468617461646472657373 = không có trang nào ở địa chỉ đó

m74727573742e706167652e7768617469746d65616e73 = ý nghĩa

m74727573742e706167652e7768617474686973646f65736e6f7470726f7665 = những gì điều này không chứng minh

m74727573742e706167652e776861747468697370726f766573 = những gì điều này chứng minh

m74727573742e706167652e776879636f76657261676569737374617465646e6f74696d706c696564 = vì sao phạm vi được nêu rõ thay vì ngụ ý

m74727573742e706167652e77696e646f7773 = windows

m74727573742e7069636b65722e62726f77736572 = ngôn ngữ trình duyệt

m74727573742e7069636b65722e63757272656e74 = ngôn ngữ: { $language }

m74727573742e7069636b65722e6c6162656c = ngôn ngữ

m74727573742e70726f647563742e7265636f7264756e617661696c61626c65 = không kiểm tra được bản ghi cho { $version } ({ $reason }), nên không hiển thị nội dung nào của bản ghi đó ở đây.

m74727573742e70726f647563742e73756d6d617279656d707479 = sổ này chưa giữ bản ghi đã ký nào cho { $product }.

m74727573742e70726f647563742e73756d6d6172796661696c6564 = không dựng được bản ghi nào cho { $product } từ sổ này.

m74727573742e70726f647563742e73756d6d6172796a6f75726e616c636f756e74 = { $i18nCategory ->
   *[other] sổ này giữ { NUMBER($count, useGrouping: 0) } bản ghi đã ký cho bản phát hành nhật ký của solstone, gần nhất là phiên bản { $version }, công bố { $date }.
}

m74727573742e70726f647563742e73756d6d6172796e6f76317632756e636865636b6564 = không có bản ghi v1 nào được liệt kê cho { $product }; không kiểm tra được sổ v2.

m74727573742e70726f647563742e73756d6d6172796e6f76616c69647632 = không có bản ghi v1 nào được liệt kê cho { $product }; xem các mục v2 bên dưới.

m74727573742e70726f647563742e73756d6d6172797469706661696c6564 = không dựng được bản ghi mới nhất cho { $product } từ sổ này.

m74727573742e70726f647563742e73756d6d617279746970696e76616c6964 = bản ghi cho { $product } ({ $version }) không xác minh được khi dựng trang này. xem phần xác minh bên dưới để biết lý do.

m74727573742e70726f647563742e73756d6d617279746970756e617661696c61626c65 = không kiểm tra được bản ghi cho { $product } ({ $version }) khi dựng trang này. xem phần xác minh bên dưới để biết lý do.

m74727573742e70726f647563742e73756d6d61727976316661696c6564 = không dựng được một bản ghi v1 cho { $product } từ sổ này.

m74727573742e70726f647563742e76657273696f6e73756d6d6172796672657368 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. con trỏ độ mới ký riêng của sản phẩm có hiệu lực đến { $valid_until }. bản ghi và chữ ký đã xác minh khi dựng trang này.

m74727573742e70726f647563742e76657273696f6e73756d6d617279696e76616c6964 = mục này cho { $product } { $version } không xác minh được khi dựng trang này. xem phần xác minh bên dưới để biết lý do.

m74727573742e70726f647563742e76657273696f6e73756d6d617279756e617661696c61626c65 = không kiểm tra được mục này cho { $product } { $version } khi dựng trang này. xem phần xác minh bên dưới để biết lý do.

m74727573742e736f6674776172652e6a6f75726e616c706c6174666f726d73 = bản ghi mới nhất của nhật ký, { $version }, liệt kê tệp cho { $platforms }.

m74727573742e7665726966792e6163636570746564 = { "ACCEPTED" }

m74727573742e7665726966792e616363657074656472656c656173657265636f726470726f6475637476657273696f6e = { "accepted release record:" } { $product } { $version }

m74727573742e7665726966792e61647669736f72696573626f6479_v6e6f6e65 = { "  " }advisories     none

m74727573742e7665726966792e61647669736f72696573626f6479_v6c697374 = { "  " }advisories     { $body }

m74727573742e7665726966792e64657461696c6c696e65 = { "  " }detail: { $detail }

m74727573742e7665726966792e6576616c75617465646174 = { "  " }evaluated at   { $when }

m74727573742e7665726966792e66657463686564636f756e746f626a65637473 = { $i18nCategory ->
   *[other] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s)
}

m74727573742e7665726966792e66657463686564636f756e746f626a656374736265666f726572656a656374696e67 = { $i18nCategory ->
   *[other] { "  " }fetched { NUMBER($count, useGrouping: 0) } object(s) before rejecting
}

m74727573742e7665726966792e66696e6765727072696e746c696e65 = { "  " }fingerprint    { $fingerprint }

m74727573742e7665726966792e72656a65637465646c696e6b726561736f6e = { "rejected:" } { $link }/{ $reason }

m74727573742e7665726966792e72656a6563746564726561736f6e = { "REJECTED:" } { $reason }

m74727573742e7665726966792e726f6c656661696c6564726561736f6e = { "    " }{ $role } failed ({ $reason })

m74727573742e7665726966792e726f6c657374617465 = { "    " }{ $role } { $state }

m74727573742e7665726966792e726f6c6573746174657676657273696f6e = { "    " }{ $role } { $state } (v{ $version })

m74727573742e766f6361622e6166696c656469646e6f746d617463686974737369676e65646465736372697074696f6e = một tệp không khớp với mô tả đã ký

m74727573742e766f6361622e6166696c656469646e6f747061727365 = một tệp không phân tích cú pháp được

m74727573742e766f6361622e616e6f6c64657276657273696f6e7761737365727665647468616e6f6e65616c72656164797365656e = nhận được phiên bản cũ hơn phiên bản đã thấy trước đó

m74727573742e766f6361622e617369676e61747572656469646e6f74636865636b6f7574 = một chữ ký không khớp

m74727573742e766f6361622e6173736572746564756e74696c = khẳng định hiệu lực đến

m74727573742e766f6361622e6176316f626a6563746469646e6f746d617463687468656d616e6966657374 = một đối tượng v1 không khớp với tệp kê khai

m74727573742e766f6361622e636f756c646e6f746265636865636b6564 = không kiểm tra được

m74727573742e766f6361622e6469646e6f74766572696679 = không xác minh được

m74727573742e766f6361622e65766964656e636566726573686e657373 = độ mới của bằng chứng

m74727573742e766f6361622e65787069726564 = đã hết hạn

m74727573742e766f6361622e66726f6d616e7972656c656173657372617765766964656e63657461626c65646f776e6c6f61646c6564676572 = từ bảng bằng chứng thô của bất kỳ bản phát hành nào, hãy tải ledger-entry.json, ledger-entry.json.minisig và tệp khóa đã ghim nêu tại /keys/. rồi chạy:

m74727573742e766f6361622e6974737369676e696e676b657969736d61726b6564636f6d70726f6d69736564696e746865706f6c696379 = khóa ký của bản ghi bị đánh dấu là đã lộ trong chính sách

m74727573742e766f6361622e6d6574686f64316176317265636f7264776974686d696e697369676e = cách 1: bản ghi v1, dùng minisign

m74727573742e766f6361622e6d6574686f643274686576327265676973746572776974687665726966797632 = cách 2: sổ v2, dùng verify-v2

m74727573742e766f6361622e6d6574686f64336f6e6576327265636f72647769746876657269667972656c65617365 = cách 3: một bản ghi v2, dùng verify-release

m74727573742e766f6361622e6d696e697369676e766d6c6564676572656e7472796a736f6e7066696c656e616d65786c6564676572656e = { "minisign -Vm ledger-entry.json -p " }{ $filename }{ " -x ledger-entry.json.minisig" }

m74727573742e766f6361622e6e6f7265636f7264796574 = chưa có bản ghi

m74727573742e766f6361622e6e6f74617474656d70746564 = chưa chạy

m74727573742e766f6361622e6e6f7474696d65626f756e64 = không giới hạn thời gian

m74727573742e766f6361622e6f6e656f666974737369676e656476616c696469747977696e646f7773686164706173736564 = một trong các thời hạn hiệu lực được ký đã kết thúc

m74727573742e766f6361622e706172746f667468657265676973746572636f756c646e6f746265666574636865646f72636865636b6564 = không tải hoặc kiểm tra được một phần của sổ

m74727573742e766f6361622e706175736564 = đã tạm dừng

m74727573742e766f6361622e7075626c69636174696f6e = công bố

m74727573742e766f6361622e72656275696c64 = dựng lại

m74727573742e766f6361622e7265676973746572 = ▤ sổ

m74727573742e766f6361622e72656c6561736574696d656c696e65 = dòng thời gian phát hành

m74727573742e766f6361622e73617665746865726177726f6f7466696c656c696e6b65646f6e6b6579736173747566726f6f746a73 = lưu tệp gốc thô liên kết tại /keys/ thành tuf-root.json, giữ nguyên từng byte; bản sao đã lưu đó là bản ghim của bạn. trước khi dùng, hãy đối chiếu với log nhân chứng: tìm dòng sha256 nêu signed.version của bản sao và so mã băm trong dòng đó với sha256 của toàn bộ byte trong bản sao; đối chiếu các mã khóa (key id) của vai trò gốc trong bản sao với dòng key id gần nhất phía trên; rồi xác nhận không có dòng phiên bản nào cao hơn, vì log giữ mọi dòng phiên bản cũ trong khi bản ghim chỉ giữ một. rồi chạy:

m74727573742e766f6361622e7369676e61747572656469646e6f74766572696679 = chữ ký không xác minh được

m74727573742e766f6361622e7369676e6564 = ✓ đã ký

m74727573742e766f6361622e7369676e696e676b657973 = khóa ký

m74727573742e766f6361622e736f6c70626373617973 = ◆ sol pbc cho biết

m74727573742e766f6361622e736f6c73746f6e65666f726c696e7578 = solstone cho linux

m74727573742e766f6361622e736f6c73746f6e65666f726d61636f73 = solstone cho macos

m74727573742e766f6361622e736f6c73746f6e65666f72746d7578 = solstone cho tmux

m74727573742e766f6361622e736f6c73746f6e65666f7277696e646f7773 = solstone cho windows

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a31 = { "solstone-transparency verify-release --root tuf-root.json --product PRODUCT --version VERSION --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e637976657269667972656c65617365726f6f74747566726f6f746a32 = { "solstone-transparency verify-release --root tuf-root.json --product " }{ $product }{ " --version " }{ $version }{ " --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e736f6c73746f6e657472616e73706172656e63797665726966797632726f6f74747566726f6f746a736f6e6d = { "solstone-transparency verify-v2 --root tuf-root.json --metadata-base " }{ $metadata }{ " --targets-base " }{ $targets }

m74727573742e766f6361622e746865636865636b6572736f776e736176656473746174656469646e6f74726561646261636b = không đọc lại được trạng thái đã lưu của chính trình kiểm tra

m74727573742e766f6361622e746865636865636b7265706f72746564726561736f6e = bước kiểm tra báo "{ $reason }"

m74727573742e766f6361622e7468656a6f75726e616c = nhật ký

m74727573742e766f6361622e7468657265636f7264646f65736e6f746e616d657768617469747761737075626c69736865646173 = bản ghi không nêu tên đã dùng khi công bố

m74727573742e766f6361622e746865726f6f7473726f6c6573657475706469646e6f74636865636b6f7574 = thiết lập vai trò của tệp gốc không khớp

m74727573742e766f6361622e7468657369676e696e676b65797761736e6f74617574686f72697a6564666f72746869737265636f7264 = khóa ký không được phép dùng cho bản ghi này

m74727573742e766f6361622e74686576317369676e696e676b6579 = khóa ký v1

m74727573742e766f6361622e74686576327369676e696e67726f6f74 = gốc ký v2

m74727573742e766f6361622e7468657769746e6573736c6f676c696e6573666f7274686973726f6f74 = các dòng log nhân chứng cho gốc này

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736831 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. đây không phải mục cuối trong chuỗi v1 nên không mang thời hạn hiệu lực riêng; chỉ mục cuối cùng của chuỗi mới có. chữ ký vẫn nguyên vẹn như đã công bố và vẫn xác minh được hôm nay.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736832 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. các mục đã bị thay thế như mục này không có thời hạn hiệu lực riêng; chỉ đỉnh hiện tại của chuỗi mới mang khẳng định độ mới ký riêng. chữ ký riêng của mục này vẫn nguyên vẹn như đã công bố và hôm nay vẫn xác minh độc lập được.

m74727573742e766f6361622e7468697369737468657369676e65647265636f72646f6670726f6475637476657273696f6e7075626c69736833 = đây là bản ghi đã ký của { $product } { $version }, công bố { $published_utc }. đây là đỉnh hiện tại của chuỗi, nhưng không kiểm tra được con trỏ độ mới ký riêng của mục ({ $reason }); đây là thông tin về bước kiểm tra này, không phải về chữ ký riêng của mục, vốn vẫn nguyên vẹn như đã công bố và hôm nay vẫn xác minh độc lập được.

m74727573742e766f6361622e746869737061676573686f77736f6e65666163747261746865727468616e666f7572736570617261746561 = trang này hiển thị một thông tin thay vì bốn trục tách biệt: khi chưa có bản ghi nào thì không có thời hạn hiệu lực, không có gì để xác minh và không có gì để dựng lại.

m74727573742e766f6361622e74686973706f7274616c6973666f72616c6c6f66736f6c73746f6e656e6f746f6e6c797468656a6f7572 = trang này dành cho toàn bộ solstone, không chỉ riêng nhật ký. sản phẩm được liệt kê ở đây khi sol pbc công bố bản ghi phát hành cho sản phẩm đó, và sản phẩm đã liệt kê mà chưa có bản ghi sẽ ghi rõ.

m74727573742e766f6361622e76317265636f7264 = bản ghi v1

m74727573742e766f6361622e763172656c6561736574696d656c696e65636c6f736564636861696e = dòng thời gian phát hành v1 (chuỗi đã đóng)

m74727573742e766f6361622e76327265636f7264 = bản ghi v2

m74727573742e766f6361622e763272656769737465726e6f74636865636b6564 = chưa kiểm tra sổ v2

m74727573742e766f6361622e763272656c656173657265636f726473 = bản ghi phát hành v2

m74727573742e766f6361622e766572696669636174696f6e = việc xác minh

m74727573742e766f6361622e7665726966696572 = ⟳ trình xác minh

m74727573742e766f6361622e776861747468657265636f726473617973697470726f766573 = điều bản ghi nêu là chứng minh được

m74727573742e766f6361622e7768617474686576317265636f726473646f6e6f7470726f7665 = điều các bản ghi v1 không chứng minh

m74727573742e766f6361622e7768617474686576317265636f72647370726f7665 = điều các bản ghi v1 chứng minh

m74727573742e766f6361622e7769746874686573616d6570696e6e6564747566726f6f746a736f6e6e616d657468657265636f726462 = với cùng tệp tuf-root.json đã ghim, hãy gọi tên bản ghi theo mã sản phẩm và phiên bản như trong đường dẫn software/PRODUCT/VERSION, không theo tên hiển thị, rồi chạy:

m74727573742e77686974657061706572732e636f6c756d6e646573637269626573 = mô tả dịch vụ vào ngày

m74727573742e77686974657061706572732e636f6c756d6e7075626c6973686564 = đã công bố

m74727573742e77686974657061706572732e636f6c756d6e736861323536 = SHA-256

m74727573742e77686974657061706572732e636f6c756d6e76657273696f6e = phiên bản

m74727573742e77686974657061706572732e63757272656e7476657273696f6e = { $version } (hiện tại)

m74727573742e77686974657061706572732e666f6f746e6f7465 = phiên bản { $version } là phiên bản công khai đầu tiên. để kiểm tra một bản sao, so sánh mã SHA-256 của bản sao với mã ở đây.

m74727573742e77686974657061706572732e68656164696e67 = bài nghiên cứu

m74727573742e77686974657061706572732e686f6d656c696e6b = mọi phiên bản công khai của bài viết này

m74727573742e77686974657061706572732e6c656164 = chúng tôi cập nhật bài viết này khi dịch vụ thay đổi. các phiên bản cũ vẫn giữ nguyên ở đây như lúc công bố để bạn vẫn đọc được phiên bản mà một trích dẫn nêu. mỗi bản mô tả dịch vụ tại thời điểm đó, và một số điều trong đó không còn đúng nữa.

m74727573742e77686974657061706572732e70617065727469746c65 = confidential processing in solstone: how your journal checks the service before it sends

m74727573742e77686974657061706572732e7265616463757272656e74 = đọc phiên bản hiện tại (phiên bản { $version }, PDF)

m74727573742e77686974657061706572732e7469746c65 = bài nghiên cứu · trust.solstone.app

