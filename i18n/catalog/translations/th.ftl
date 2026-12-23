trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = ยืนยันไว้ถึง { $when }

trust.axis.detail = รายละเอียด

trust.axis.freshuntilwhen = ข้อมูลเป็นปัจจุบันถึง { $when }

trust.axis.howthiswaschecked = วิธีตรวจสอบ

trust.axis.item = รายการ

trust.axis.key = คีย์

trust.axis.notesha256digestbyteslength = { $length ->
    *[other] { $note } { $tok } { $digest } { $length } ไบต์
}

trust.axis.raw = ข้อมูลดิบ

trust.axis.signed = ลงลายเซ็นแล้ว

trust.axis.signedwhen = ลงลายเซ็นเมื่อ { $when }

trust.axis.stamp = หมดอายุเมื่อ { $when }

trust.axis.verified = ตรวจสอบแล้ว

trust.axis.verifiedwhen = ตรวจสอบเมื่อ { $when }

trust.chrome.backto = กลับไปที่ { $product }

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = ตรวจสอบแมนิเฟสต์ที่ผูกรายการข้อมูลการเผยแพร่ v1 เข้ากับราก v2 ไม่ผ่านตอนสร้างหน้านี้ ({ $reason }) การตรวจสอบหยุดตรงนั้น ผลนี้ไม่ได้ตัดสินรายการ v1 ใด ๆ ผลตรวจสอบของแต่ละรายการอยู่ที่หน้าของรายการนั้น

trust.copy.arecordofproductversionwasexpectedbasisandi = ควรมีรายการข้อมูลของ { $product } { $version } ({ $basis }) แต่ไม่พบในทะเบียนนี้ นี่คือช่องว่างในทะเบียน และใช้เป็นหลักฐานเกี่ยวกับการเผยแพร่รุ่นนั้นไม่ได้

trust.copy.asignedvaliditywindowonthisregisterhadpassed = ช่วงเวลาที่ลงลายเซ็นรับรองทะเบียนนี้หมดลงเมื่อ { $date } และยังไม่มีการตรวจรายการซ้ำหลังวันนั้น ข้อความนี้บอกเพียงว่าการยืนยันของ sol pbc เก่าแค่ไหน ไม่ได้บอกผลการตรวจลายเซ็นของรายการใด

trust.copy.eachproductbelowshowswhetherithasasignedrec = ผลิตภัณฑ์ด้านล่างแต่ละรายการแสดงว่ามีรายการข้อมูลที่ลงลายเซ็นในทะเบียนนี้แบบ v1 หรือ v2 หรือไม่ แต่ละรายการระบุไฟล์ที่ครอบคลุมไว้ แอปที่เผยแพร่ผ่านร้านแอป (ios, android) ไม่มี URL ของไฟล์จาก sol pbc และไม่มีรายการข้อมูลที่นี่ ข้อมูลนี้บอกวิธีเผยแพร่บิลด์เหล่านั้นเท่านั้น ถ้าไม่มีชื่อผลิตภัณฑ์หรือไม่มีรายการข้อมูลของเวอร์ชันหนึ่ง แปลว่าทะเบียนนี้ไม่มีข้อมูลของเวอร์ชันนั้น จึงใช้สรุปว่าไม่ได้เผยแพร่ไม่ได้

trust.copy.everyrecordonthissiteissignedandyoucanchec = ทุกรายการในเว็บไซต์นี้มีลายเซ็น คุณตรวจสอบเองได้ด้วยคีย์สาธารณะที่เราเผยแพร่ไว้คู่กัน ลายเซ็นที่ผ่านการตรวจสอบยืนยันว่ารายการไม่ได้ถูกแก้ไขหลังเราลงลายเซ็น และไม่ได้บอกว่าซอฟต์แวร์ปลอดภัยหรือทำงานตามที่ระบุไว้

trust.copy.newestrecordedreleaseversionsigneddate = รุ่นล่าสุดในทะเบียน { $version } (ลงลายเซ็นเมื่อ { $date })

trust.copy.nonepublishedyet = ยังไม่ได้เผยแพร่

trust.copy.publicationtothisregisterispausedrightnowby = เราพักการเผยแพร่ลงทะเบียนนี้ตามที่ตัดสินใจไว้ โดยไม่มีเหตุขัดข้องหรือระบบล่ม sol pbc พักรายการใหม่ที่ลงลายเซ็นไว้จนกว่าจะเผยแพร่รุ่นพร้อมกันในทุกช่องทางของ solstone แล้วจึงพิจารณาเรื่องการเผยแพร่ลงทะเบียนอีกครั้ง รายการที่เผยแพร่แล้วทุกฉบับจะอยู่ที่เดิมโดยไม่แก้ไขและยังตรวจสอบได้ตามเดิม

trust.copy.publishingrecords = การเผยแพร่รายการข้อมูล

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc สร้างรากการลงลายเซ็น v2 และผูกรายการข้อมูลการเผยแพร่ v1 เข้าไว้แล้ว ยังไม่มีการเผยแพร่รายการข้อมูลรุ่นใดใต้รากนี้ รายการ v1 ทุกฉบับยังเผยแพร่อยู่ตามเดิมโดยไม่แก้ไข และยังตรวจสอบได้ด้วยคีย์ v1

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc สร้างรากการลงลายเซ็น v2 และผูกรายการข้อมูลการเผยแพร่ v1 ของ { $products } เข้าไว้แล้ว ส่วนรายการ v1 ที่เหลือยังไม่ได้ผูก ยังไม่มีรายการรุ่นที่เผยแพร่ใต้รากนี้ รายการ v1 ทุกฉบับยังเผยแพร่อยู่ตามเดิมโดยไม่แก้ไข และยังตรวจสอบได้ด้วยคีย์ v1

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc สร้างรากการลงลายเซ็น v2 แล้ว รายการ v1 ทุกฉบับยังเผยแพร่อยู่ตามเดิมโดยไม่แก้ไข และยังตรวจสอบได้ด้วยคีย์ v1

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc สร้างรากการลงลายเซ็น v2 แล้ว ยังไม่มีการเผยแพร่รายการข้อมูลการเผยแพร่ใต้รากนี้ รายการ v1 ทุกฉบับยังเผยแพร่อยู่ตามเดิมโดยไม่แก้ไข และยังตรวจสอบได้ด้วยคีย์ v1

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc เผยแพร่รายการข้อมูลที่ลงลายเซ็นสำหรับซอฟต์แวร์บางรายการ อาจไม่ครบทั้งหมด

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc เผยแพร่รายการข้อมูลการเผยแพร่ภายใต้รากการลงลายเซ็น v2 รายการแรกคือ { $product } { $version } หน้าซอฟต์แวร์ระบุว่าผลิตภัณฑ์ใดมีรายการในทะเบียนนี้

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = solstone สำหรับ linux และ solstone สำหรับ windows แยกจาก journal ข้อมูลของทั้งสองในทะเบียนนี้หมายถึงแอปเหล่านั้นเท่านั้น

trust.copy.solstoneisatrademarkofsolpbc = solstone เป็นเครื่องหมายการค้าของ sol pbc

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = ขณะนี้ทะเบียนของเราไม่มีรายการข้อมูลการเผยแพร่สำหรับ windows ที่ลงลายเซ็นไว้

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = sol pbc ลงลายเซ็นในรายการที่ระบุไฟล์เหล่านี้ ค่าแฮช และวันที่เผยแพร่ และแต่ละรายการเชื่อมกับรายการก่อนหน้าในสายโซ่อย่างถูกต้อง

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = sol pbc ลงลายเซ็นในรายการที่ระบุไฟล์ ค่าแฮช และวันที่เผยแพร่ของรุ่นนี้โดยตรง

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = คีย์ลงลายเซ็นของ sol pbc รับรองไฟล์เหล่านี้ตามชื่อ ขนาด และค่าแฮชที่ระบุในรายการ ณ เวลาที่แสดง และรายการนี้เชื่อมกับรายการก่อนหน้าในสายโซ่อย่างถูกต้อง

trust.copy.thatsolstonehasneverbeenreleasedforwindows = solstone ไม่เคยออกบน windows

trust.copy.thattheseareallthejournalversionsweverelease = รุ่นของ journal ที่แสดงเป็นทุกรุ่นที่เราเผยแพร่ หรือรุ่นที่ระบุเป็นรุ่นที่คุณใช้อยู่

trust.copy.thatthesourcecodewepointtoproducedtheseexac = ซอร์สโค้ดที่เราอ้างถึงสร้างไฟล์ที่ตรงกันทุกไบต์ (เราไม่ได้อ้างว่าสร้างซ้ำแล้วได้ไฟล์เดิม) หรือรุ่นนี้คือรุ่นที่ติดตั้งอยู่หรือดาวน์โหลดได้ในขณะนี้

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = รุ่นนี้เป็นรุ่นเดียวที่เราเคยเผยแพร่สำหรับ linux หรือเป็นรุ่นที่คุณใช้อยู่

trust.copy.thecommandexited2becauseitcouldntreaditsinp = คำสั่งจบด้วยรหัส 2 เพราะอ่านข้อมูลนำเข้าไม่ได้ ส่วนใหญ่มักเป็นไฟล์รากที่ตรึงไว้ จึงยังไม่ได้ตรวจสอบ ต่างจากการตรวจสอบไม่ผ่าน และใช้เป็นหลักฐานเกี่ยวกับรายการข้อมูลนี้ไม่ได้

trust.copy.thecommandexited2becausethepinnedrootcouldnt = คำสั่งจบด้วยรหัส 2 เพราะอ่านรากที่ตรึงไว้ไม่ได้ จึงยังไม่ได้ตรวจสอบ ต่างจากการตรวจสอบไม่ผ่าน และใช้เป็นหลักฐานเกี่ยวกับทะเบียนไม่ได้

trust.copy.thecommandprintedacceptedandexited0theregist = คำสั่งแสดง { $tok } และจบด้วยรหัส 0: ทะเบียนที่คุณดึงมาตรงกับฉบับที่ลงลายเซ็นด้วยคีย์ซึ่งรากที่ตรึงไว้อนุญาต ไบต์ของทุกรายการตรงกับรายละเอียดที่ลงลายเซ็นไว้ และไม่มีช่วงเวลาที่ลงลายเซ็นรับรองใดสิ้นสุดลงขณะที่คุณรันคำสั่ง

trust.copy.thecommandprintedacceptedreleaserecordandexit = คำสั่งแสดง { $tok } และจบด้วยรหัส 0: รายการตรวจสอบผ่านรากที่คุณตรึงไว้ ลายเซ็นผ่านการตรวจสอบกับคีย์ที่ได้รับอนุญาต และทุกไฟล์ที่รายการระบุดึงมาได้ครบพร้อมขนาดและ { $tok2 } ตรงตามที่บันทึกไว้

trust.copy.thecommandprintedrejectedwithareasonandexite1 = คำสั่งแสดง { $tok } พร้อมเหตุผลและจบด้วยรหัส 1 ให้อ่านเหตุผลที่แสดง "{ $tok2 }" หมายความว่าช่วงเวลาหนึ่งที่ sol pbc ลงลายเซ็นรับรองได้สิ้นสุดลงแล้ว (เป็นข้อเท็จจริงเกี่ยวกับคำยืนยันของ sol pbc ไม่ใช่เรื่องลายเซ็นของรายการใด) "{ $tok3 }" หรือ "{ $tok4 }" หมายความว่าดึงออบเจ็กต์ไม่ได้และการตรวจสอบจึงยังไม่เสร็จสมบูรณ์ "{ $tok5 }" ชี้ไปที่ไฟล์บนเครื่องของคุณ ไม่ใช่ที่ทะเบียน ส่วน "{ $tok6 }" หมายความว่าอ่านหรือแยกวิเคราะห์ไฟล์ไม่ได้ โดยบรรทัด detail จะระบุชื่อฟิลด์ ไม่ได้ระบุชื่อไฟล์เสมอไป ดังนั้นในการรันครั้งแรกให้ตรวจไฟล์รากที่คุณบันทึกไว้ก่อน ส่วนเหตุผลอื่นใดหมายความว่าข้อมูลที่ { $tok7 } ส่งให้ไม่ผ่านการตรวจสอบ

trust.copy.thecommandprintedrejectedwithareasonandexite2 = คำสั่งแสดง { $tok } พร้อมเหตุผลและจบด้วยรหัส 1 ให้อ่านเหตุผลที่แสดง { $tok2 } หมายความว่ารหัสผลิตภัณฑ์หรือเวอร์ชันที่คุณพิมพ์ไม่ใช่ชื่อที่ถูกต้อง { $tok3 } หมายความว่าไม่มีรายการข้อมูลภายใต้รหัสผลิตภัณฑ์และเวอร์ชันนั้น ซึ่งเป็นช่องว่างในทะเบียน ไม่ใช่หลักฐานเกี่ยวกับการเผยแพร่รุ่น เหตุผลด้าน trust-store ชี้ไปที่ไฟล์บนเครื่องของคุณ เหตุผลเกี่ยวกับการดึงข้อมูลหมายความว่าดึงไฟล์ไม่ได้และการตรวจสอบจึงยังไม่เสร็จสมบูรณ์ { $tok4 } มีความหมายเดียวกับในวิธีที่ 2 ส่วนเหตุผลอื่นใดเมื่อใช้คำสั่งตามที่แสดงไว้ที่นี่ หมายความว่าทะเบียน รายการข้อมูล หรือไฟล์ที่รายการระบุไม่ผ่านการตรวจสอบตามที่ส่งมาถึงคุณ

trust.copy.thedistributedfilesthemselvesarenthostedonthi = เว็บไซต์หลักฐานนี้ไม่ได้โฮสต์ไฟล์ที่แจกจ่าย รายการที่ลงลายเซ็นด้านบนระบุชื่อและค่าแฮชของไฟล์ไว้แล้ว ตรวจสอบโดยคำนวณค่าแฮชของไฟล์ที่คุณมีแล้วเทียบกับค่าที่นี่ โดยไม่ต้องเปิดลิงก์

trust.copy.theproductsbelowaretheoneswevepublishedatle = ผลิตภัณฑ์ด้านล่างมีรายการข้อมูลที่เราลงลายเซ็นและเผยแพร่อย่างน้อย 1 รายการ ถ้าไม่มีชื่อผลิตภัณฑ์หรือมีช่องว่างระหว่างเวอร์ชันในทะเบียน ก็ใช้สรุปว่าไม่ได้เผยแพร่ไม่ได้ ทะเบียนของเราเพียงไม่มีรายการข้อมูลนั้น

trust.copy.therearethreewaystocheckwhatisherev1record = ตรวจสอบข้อมูลที่นี่ได้ 3 วิธี ใช้ minisign กับคีย์ v1 เพื่อตรวจรายการ v1 ใช้ verify-v2 กับราก v2 ที่ตรึงไว้เพื่อตรวจทะเบียน v2 ทั้งหมด หรือใช้ verify-release เพื่อตรวจรายการ v2 ฉบับเดียว ซึ่งจะตรวจลายเซ็นของรายการเองและดึงไฟล์ที่รายการระบุ หน้าของแต่ละรายการบอกว่าอยู่ในสายโซ่ใด

trust.copy.therecordforversiondidnotverifyreasonsonoth = ตรวจสอบรายการของ { $version } ไม่ผ่าน ({ $reason }) หน้านี้จึงไม่แสดงสิ่งที่รายการนั้นอ้าง

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = รายการระบุว่ายืนยันอะไรได้และยืนยันอะไรไม่ได้ รายการทั้งสองด้านล่างแสดงข้อความตรงตามรายการข้อมูลที่ลงลายเซ็นทุกคำ

trust.copy.theregistermovesfromthev1tipprevtothefirst = ทะเบียนต่อจากรายการสุดท้ายของ v1 คือ { $prev } ไปยังรายการแรกของ v2 คือ { $next } เวอร์ชันระหว่างสองรายการนี้ไม่มีบันทึกที่นี่ ข้อมูลนี้บอกเพียงสิ่งที่มีในทะเบียน

trust.copy.theresnorecordhereforthatversionthatisntevi = ไม่มีรายการของเวอร์ชันนี้ที่นี่ จึงสรุปไม่ได้ว่าไม่ได้เผยแพร่ ทะเบียนของเราเพียงไม่มีรายการที่ลงลายเซ็นสำหรับเวอร์ชันนี้

trust.copy.theresnorecordhereforversionthechainrunsfro = ไม่มีรายการของ { $version } ที่นี่ สายโซ่ต่อจาก { $prev } ไปยัง { $next } ช่องว่างในทะเบียนนี้ใช้ยืนยันไม่ได้ว่า { $version } ไม่เคยเผยแพร่

trust.copy.theresnothingatthisaddressheadbacktothetrus = ไม่มีข้อมูลที่ที่อยู่นี้ กลับไปหน้าหลักของหน้าความน่าเชื่อถือ หรือตรวจทะเบียนซอฟต์แวร์เพื่อหาผลิตภัณฑ์ที่ต้องการ

trust.copy.theselinesarepublishedatmorethanonelocation = บรรทัดเหล่านี้เผยแพร่ในหลายตำแหน่งที่ sol pbc ควบคุมตามรายการด้านล่าง ใช้ตรวจเทียบรากที่คุณตรึงไว้แล้ว บรรทัดเหล่านี้เองใช้เป็นรากความเชื่อถือไม่ได้ ในบันทึกระบบของพยาน รากแต่ละเวอร์ชันเพิ่มบรรทัด sha256 หนึ่งบรรทัด บรรทัดรหัสคีย์ครอบคลุมทุกบรรทัด sha256 ถัดลงไปและจะปรากฏอีกครั้งเมื่อชุดคีย์เปลี่ยนเท่านั้น

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = ลายเซ็นผ่านการตรวจสอบ รายการนี้ตรงกับฉบับที่เราลงลายเซ็นและไม่ได้ถูกแก้ไข

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = ลายเซ็นไม่ผ่านการตรวจสอบ อย่าเชื่อถือสำเนานี้ และแจ้งให้เราทราบว่าคุณได้มาจากที่ใด

trust.copy.thev1chainofproductclosedatversionitishist = สายโซ่ v1 ของ { $product } สิ้นสุดที่ { $version } เป็นข้อมูลย้อนหลังที่ยังมีลายเซ็นและตรวจสอบได้ด้วยคีย์ v1 ทุกรายการยังอยู่ที่เดิมและไม่มีการลงลายเซ็นซ้ำ

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = สายโซ่ v1 ไม่มีรายการของ solstone สำหรับ windows และปิดแล้ว จึงจะไม่มีวันลงรายการนี้ หากมีรายการของ solstone สำหรับ windows จะอยู่ใต้ราก v2 และแสดงที่หน้านี้

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    *[other] รายการข้อมูลการเผยแพร่ v1 ({ $count } ออบเจ็กต์) ผูกกับราก v2 ด้วยแมนิเฟสต์ที่ลงลายเซ็น และทุกฉบับผ่านการตรวจสอบตอนสร้างหน้านี้
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    *[other] รายการข้อมูลการเผยแพร่ v1 ของ { $products } ({ $count } ออบเจ็กต์) ผูกกับราก v2 ด้วยแมนิเฟสต์ที่ลงลายเซ็นและผ่านการตรวจสอบตอนสร้างหน้านี้ รายการ v1 ที่เหลือยังไม่ได้ผูก
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = ตรวจสอบทะเบียน v2 ไม่ผ่านตอนสร้างหน้านี้ ({ $reason }) จึงไม่แสดงข้อมูลจากทะเบียนนั้น ข้อความนี้บอกผลการตรวจครั้งนี้เท่านั้น โดยไม่ได้ตัดสินรายการใด

trust.copy.thisfiledescribesthev1chaininthev1chainsow = ไฟล์นี้อธิบายสายโซ่ v1 ด้วยข้อความจากสายโซ่นั้น และแสดงตรงตามที่เผยแพร่

trust.copy.thisisthesignedrecordofproductversionpublish1 = นี่คือรายการที่ลงลายเซ็นของ { $product } { $version } เผยแพร่เมื่อ { $published_utc } ตัวชี้ความเป็นปัจจุบันที่ลงลายเซ็นแยกของผลิตภัณฑ์ใช้ได้ถึง { $valid_until } ช่วงเวลานั้นสิ้นสุดแล้ว และสายโซ่ v1 ที่รายการนี้อยู่ก็ปิดแล้ว จึงไม่มีตัวชี้ v1 ใหม่กว่านี้มาต่ออายุ รายการกับลายเซ็นยังคงตรงตามที่เผยแพร่และตรวจสอบได้ในวันนี้

trust.copy.thisisthesignedrecordofproductversionpublish2 = นี่คือรายการที่ลงลายเซ็นของ { $product } { $version } เผยแพร่เมื่อ { $published_utc } ตัวชี้ความเป็นปัจจุบันที่ลงลายเซ็นแยกของผลิตภัณฑ์ใช้ได้ถึง { $valid_until } ช่วงเวลานั้นสิ้นสุดแล้วเพราะเราพักการเผยแพร่ รายการเองไม่ได้มีปัญหา รายการกับลายเซ็นยังคงตรงตามที่เผยแพร่และตรวจสอบได้ในวันนี้

trust.copy.thisisthev2releaserecordofproductversionsig = นี่คือรายการข้อมูลการเผยแพร่ v2 ของ { $product } { $version } ลงลายเซ็นเมื่อ { $issued_at } ระบุไบต์ฉบับสุดท้ายที่ sol pbc บันทึกเป็นรุ่นนี้ โดยระบุ url ความยาว และ { $tok } ของแต่ละไฟล์ การยืนยันว่าทะเบียนเป็นปัจจุบันมีผลถึง { $asserted_until }

trust.copy.thiskeyverifieseverysignedrecordpublishedint = คีย์นี้ตรวจสอบลายเซ็นของทุกรายการที่เผยแพร่ในทะเบียนนี้ได้

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = คีย์นี้ใช้ตรวจสอบสายโซ่ v1 เท่านั้น และจะไม่ใช้ลงลายเซ็นรายการใหม่

trust.copy.thispageisaboutproductthesolstoneappthejour = หน้านี้เกี่ยวกับ { $product } ซึ่งเป็นแอป solstone ส่วน journal เป็นผลิตภัณฑ์แยกต่างหากและมีรายการข้อมูลของตัวเอง

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = ทะเบียนนี้มีรายการของ { $products } ด้วย เว็บไซต์นี้ยังไม่มีหน้าสำหรับผลิตภัณฑ์เหล่านั้น จึงลิงก์ไปยังรายการข้อมูลดิบ

trust.copy.thisregisterhasnosignedrecordsforawindowsre = ทะเบียนนี้ไม่มีรายการข้อมูลการเผยแพร่สำหรับ windows ที่ลงลายเซ็น นี่คือข้อเท็จจริงเกี่ยวกับสิ่งที่เราเผยแพร่ลงทะเบียน และไม่ได้อ้างว่า solstone ทำงานบน windows ได้หรือไม่ การไม่มีรายการที่นี่หมายความว่าเรายังไม่ได้ลงรายการ ไม่ใช่ว่าไม่มีรุ่นให้ลงรายการ

trust.copy.thisregisterholdsav2releaserecordofproductv1 = ทะเบียนนี้มีรายการข้อมูลการเผยแพร่ v2 ของ { $product } { $version } ลงลายเซ็นเมื่อ { $issued_at }

trust.copy.thisregisterholdsav2releaserecordofproductv2 = ทะเบียนนี้มีรายการข้อมูลการเผยแพร่ v2 ของ { $product } { $version } ลงลายเซ็นเมื่อ { $issued_at } ประวัติ v1 ของ { $product } ยังอยู่ด้านล่างตามเดิม และตรวจสอบได้ด้วยคีย์ v1

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    *[other] ทะเบียนนี้มีรายการที่ลงลายเซ็น { $count } รายการสำหรับการเผยแพร่ solstone บน linux ล่าสุดคือเวอร์ชัน { $version } เผยแพร่เมื่อ { $date }
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = ทะเบียนนี้ไม่มีรายการที่ลงลายเซ็นสำหรับการเผยแพร่ solstone บน windows

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app คือที่ที่ sol pbc อธิบายด้วยภาษาที่เข้าใจง่ายว่าเราเผยแพร่อะไรเกี่ยวกับซอฟต์แวร์ของเรา รายการจริงที่ลงลายเซ็นอยู่ที่ transparency.solstone.app เว็บไซต์นี้อธิบายรายการเหล่านั้นและลิงก์ตรงไปยังต้นฉบับ หากข้อมูลที่นี่ขัดกับรายการที่ transparency.solstone.app ให้ยึดรายการต้นฉบับ

trust.copy.v1chainclosedatversionnov2recordinthisregi = สายโซ่ v1 สิ้นสุดที่ { $version } · ทะเบียนนี้ไม่มีรายการ v2

trust.copy.v1chainclosedatversionv2registernotchecked = สายโซ่ v1 สิ้นสุดที่ { $version } · ยังไม่ได้ตรวจทะเบียน v2

trust.copy.v1onlynonewsignatures = เฉพาะ v1 ไม่มีลายเซ็นใหม่

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = verify-v2 ตรวจทะเบียน v2 ทั้งหมดเทียบกับสำเนารากการลงลายเซ็น v2 ของ sol pbc ที่คุณตรึงไว้ ผลผ่านยืนยันว่าทะเบียนที่ดึงมาตรงกับฉบับที่ลงลายเซ็นด้วยคีย์ที่รากนั้นอนุญาต ไบต์ของทุกรายการตรงกับรายละเอียดที่ลงลายเซ็นไว้ และช่วงเวลาที่ sol pbc ลงลายเซ็นรับรองยังไม่สิ้นสุดตอนตรวจ คำสั่งนี้ไม่ได้ตรวจลายเซ็นของแต่ละรายการ ให้ใช้วิธีที่ 3 ด้านล่าง และไม่ได้บอกว่ารากที่คุณตรึงไว้เป็นรากที่ถูกต้อง ให้เทียบเองกับบรรทัดบันทึกระบบของพยานในหน้าคีย์ ผลนี้บอกข้อมูลเกี่ยวกับทะเบียนเท่านั้น ไม่ได้บอกอะไรเกี่ยวกับซอฟต์แวร์ที่รายการระบุ

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release ตรวจรายการ v2 หนึ่งรายการ คำสั่งไล่จากรากที่คุณตรึงไว้ผ่านทะเบียนไปยังรายการ ตรวจลายเซ็นของรายการเทียบกับคีย์ลงลายเซ็นที่ทะเบียนอนุญาต จากนั้นดึงทุกไฟล์ที่รายการระบุจาก url ที่บันทึกไว้ แล้วเทียบไบต์ที่ได้รับกับความยาวและ sha256 ในรายการ ผลผ่านบอกว่าไฟล์ที่ส่งถึงคุณตอนนั้นมีไบต์ตรงกับที่ sol pbc บันทึกสำหรับรุ่นนี้ ผลนี้ไม่ได้บอกว่าซอฟต์แวร์ปลอดภัยหรือว่าบิลด์ที่คุณมีมีไบต์ตรงกัน ให้เทียบ sha256 ของสำเนาคุณกับค่าในรายการเอง

trust.copy.wecouldntcompletethecheckusuallyanetworkora = เราตรวจสอบให้เสร็จไม่ได้ ส่วนใหญ่มาจากปัญหาเครือข่ายหรือความพร้อมใช้งานฝั่งเรา กรณีนี้ต่างจากการตรวจสอบไม่ผ่าน และใช้เป็นหลักฐานว่ารายการผิดไม่ได้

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

trust.diag.operatordecision2026081218 = ผู้ดำเนินการตัดสินใจเมื่อ 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = ผู้ดำเนินการตัดสินใจเมื่อ 2026-08-12/18 ให้พักการเผยแพร่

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
    *[other] ลิงก์ตรงด้านล่าง { $count } ลิงก์
}

trust.home.registerrow = { $state ->
    *[empty] พักการเผยแพร่ · ไม่มีรายการในทะเบียนนี้
    [hasrecord] พักการเผยแพร่ · รุ่นล่าสุดในทะเบียน { $version } (เผยแพร่เมื่อ { $date })
}

trust.home.verifylead = { $lead ->
    *[v1] วิธีตรวจสอบรายการด้วยตัวเอง
    [v2] วิธีตรวจสอบข้อมูลที่นี่ด้วยตัวเอง
}

trust.keys.linklabel = { $label ->
    *[v1] คีย์สาธารณะ
    [v2] คีย์ลงลายเซ็น
}

trust.keys.namedasexpectedatbuildtime = ชื่อเป็นไปตามที่คาดไว้ตอนสร้างหน้า

trust.keys.rootintro = { $key_count ->
    *[other] นี่คือรากการลงลายเซ็น v2 ของ sol pbc เวอร์ชัน { $root_version } มีรหัสคีย์ { $key_count } รหัส และต้องใช้ { $threshold } คีย์ในการลงลายเซ็น รากนี้ต่ออายุทุกปี และบรรทัดบันทึกระบบของพยานที่เผยแพร่ก่อนหน้านั้นยังอยู่ครบ
}

trust.keys.thepinnedrootinthepublicverifierrepository = รากที่ตรึงไว้ในที่เก็บโค้ดสาธารณะของตัวตรวจสอบ

trust.keys.thewitnesslogonsolpbcorg = บันทึกระบบของพยานที่ solpbc.org

trust.page.aboutthisregister = เกี่ยวกับทะเบียนนี้

trust.page.aboutthisregistertrustsolstoneapp = เกี่ยวกับทะเบียนนี้ — trust.solstone.app

trust.page.acceptedexit0 = { $tok }, รหัสออก 0

trust.page.acceptedreleaserecordexit0 = { $tok }, รหัสออก 0

trust.page.active = ใช้งานอยู่

trust.page.algorithm = อัลกอริทึม

trust.page.authorizationpolicy = นโยบายการให้สิทธิ์

trust.page.backtothesoftwareregister = กลับไปที่ทะเบียนซอฟต์แวร์

trust.page.breadcrumb = เส้นทางการนำทาง

trust.page.buildandverificationreportid = รายงานการสร้างและตรวจสอบ { $id }

trust.page.chainledgerderived = บัญชีบันทึกของสายโซ่ (คำนวณจากข้อมูล)

trust.page.chainposition = ตำแหน่งในสายโซ่

trust.page.confidentialprocessingappliance = อุปกรณ์ confidential processing

trust.page.confidentialprocessingappliancerecord1630bf4pub = รายการข้อมูลอุปกรณ์ confidential processing, 1630bf4: เผยแพร่แล้ว

trust.page.confidentialprocessingappliancerecord8bd8173pub = รายการข้อมูลอุปกรณ์ confidential processing, 8bd8173: เผยแพร่แล้ว

trust.page.confidentialprocessingappliancerecord8e4291dpub = รายการข้อมูลอุปกรณ์ confidential processing, 8e4291d: เผยแพร่แล้ว

trust.page.confidentialprocessingappliancerecord9968c21pub = รายการข้อมูลอุปกรณ์ confidential processing, 9968c21: เผยแพร่แล้ว

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (เอกสารความปลอดภัย, PDF)

trust.page.couldnotrunexit2 = เรียกใช้ไม่ได้ รหัสออก 2

trust.page.curlorfetchfails = curl หรือ fetch ล้มเหลว

trust.page.degraded = ใช้งานได้จำกัด

trust.page.ed25519 = ed25519

trust.page.entrysha256 = sha256 ของรายการ

trust.page.entrysignature = ลายเซ็นของรายการ

trust.page.expectedrecordmissing = ไม่พบรายการที่ควรมี

trust.page.fingerprint = ลายนิ้วมือดิจิทัล

trust.page.footer = ส่วนท้าย

trust.page.freshnessassertion = การยืนยันว่าข้อมูลเป็นปัจจุบัน

trust.page.fullpublickeytext = ข้อความคีย์สาธารณะฉบับเต็ม

trust.page.godeeper = ดูรายละเอียด

trust.page.home = หน้าหลัก

trust.page.immutableentry = รายการที่แก้ไขไม่ได้

trust.page.issuedat = ออกเมื่อ

trust.page.issuetime = เวลาที่ออก

trust.page.keys = คีย์

trust.page.keystrustsolstoneapp = คีย์ — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = ล่าสุดในทะเบียน

trust.page.latestrecordedrelease = รุ่นล่าสุดในทะเบียน

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = การนำทางหลัก

trust.page.minisignsignatureovertheentry = ลายเซ็น minisign ของรายการ

trust.page.minisignsignatureoverthepointer = ลายเซ็น minisign ของตัวชี้

trust.page.missingsubject = ไม่ระบุเรื่อง

trust.page.mutablelatestpointer = ตัวชี้รุ่นล่าสุดที่แก้ไขได้

trust.page.namesand = { $items }

trust.page.namesitem = { $head }, { $tail }

trust.page.namespair = { $first } และ { $last }

trust.page.nativeproofreceipts = หลักฐานการทดสอบแบบเนทีฟ

trust.page.noevidenceobjectatname = ไม่มีออบเจ็กต์หลักฐานที่ { $name }

trust.page.nopublishdate = ไม่มีวันที่เผยแพร่

trust.page.norecord = ไม่มีรายการข้อมูล

trust.page.norecordatthisversion = ไม่มีรายการของเวอร์ชันนี้

trust.page.norecordatthisversiontrustsolstoneapp = ไม่มีรายการของเวอร์ชันนี้ — trust.solstone.app

trust.page.norecordsinthisregister = ไม่มีรายการในทะเบียนนี้

trust.page.norecordwasconstructedforthisproduct = ไม่ได้สร้างรายการข้อมูลสำหรับผลิตภัณฑ์นี้

trust.page.notarawlink = ไม่ใช่ลิงก์ข้อมูลดิบ

trust.page.notcheckedbecausethetipentryitselfcouldnotb = ไม่ได้ตรวจสอบ เพราะสร้างตัวรายการล่าสุดไม่ได้

trust.page.notfoundtrustsolstoneapp = ไม่พบ — trust.solstone.app

trust.page.outcome = ผลลัพธ์

trust.page.pinnedroot = รากที่ตรึงไว้

trust.page.pointersignature = ลายเซ็นของตัวชี้

trust.page.policysha256 = sha256 ของนโยบาย

trust.page.product = ผลิตภัณฑ์

trust.page.products = ผลิตภัณฑ์

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = หลักฐานดิบ

trust.page.rawkeyfile = ไฟล์คีย์ดิบ

trust.page.rawrootfile = ไฟล์รากดิบ

trust.page.readingtheresult = วิธีอ่านผล

trust.page.record = รายการข้อมูล

trust.page.recordedbytes = ไบต์ที่บันทึกไว้

trust.page.recordproduct = ผลิตภัณฑ์ในรายการ

trust.page.rejectedexit11 = { $tok }, รหัสออก 1

trust.page.rejectedexit12 = { $tok }, รหัสออก 1

trust.page.releasemanifests = แมนิเฟสต์รุ่น

trust.page.releaserecord = รายการข้อมูลการเผยแพร่

trust.page.retired = เลิกใช้งานแล้ว

trust.page.rootfilesha256 = sha256 ของไฟล์ราก

trust.page.rootkeyids = รหัสคีย์ของราก

trust.page.rootversion = เวอร์ชันของราก

trust.page.seqseqgenesis = { $tok } { $seq } รายการแรก

trust.page.seqseqpreviousversion = { $tok } { $seq } ก่อนหน้า { $version }

trust.page.sha256digestlengthbytes = { $length ->
    *[other] { $tok } { $digest } · { $length } ไบต์
}

trust.page.signaturefailstoverify = ตรวจลายเซ็นไม่ผ่าน

trust.page.signatureverifies = ลายเซ็นผ่านการตรวจสอบ

trust.page.signedledgerentry = รายการในบัญชีบันทึกที่ลงลายเซ็น

trust.page.signedpointer = ตัวชี้ที่ลงลายเซ็น

trust.page.signedrecorddsseenvelopeinside = รายการที่ลงลายเซ็น (มี DSSE envelope อยู่ภายใน)

trust.page.signerkeyids = รหัสคีย์ของผู้ลงลายเซ็น

trust.page.signingkey = คีย์ลงลายเซ็น

trust.page.signingkeyset = ชุดคีย์ลงลายเซ็น

trust.page.signingthreshold = จำนวนคีย์ขั้นต่ำที่ต้องลงลายเซ็น

trust.page.skiptocontent = ข้ามไปยังเนื้อหา

trust.page.software = ซอฟต์แวร์

trust.page.softwarepublicationregistersummary = สรุปทะเบียนการเผยแพร่ซอฟต์แวร์

trust.page.softwareregister = ทะเบียนซอฟต์แวร์

trust.page.softwaretrustsolstoneapp = ซอฟต์แวร์ — trust.solstone.app

trust.page.state = { $state }

trust.page.status = สถานะ

trust.page.subject = เรื่อง

trust.page.targetpath = พาธของเป้าหมาย

trust.page.targetsha256 = sha256 ของเป้าหมาย

trust.page.technicalfields = ฟิลด์ทางเทคนิค

trust.page.thecommand = คำสั่ง

trust.page.thederivedchainledger = บัญชีบันทึกของสายโซ่ที่คำนวณจากข้อมูล

trust.page.thejournalsrecords = รายการข้อมูลของ journal

trust.page.theregisterataglance = ภาพรวมทะเบียน

trust.page.thesoftwareregister = ทะเบียนซอฟต์แวร์

trust.page.thisisnotastatementaboutanyrecordtherawevi = ข้อความนี้ไม่ได้บอกผลเกี่ยวกับรายการใด หลักฐานดิบยังอยู่ที่ transparency.solstone.app

trust.page.thisportalcannotpresentcollidingrecords = เว็บไซต์นี้แสดงรายการข้อมูลที่ชนกันไม่ได้

trust.page.thisportalcannotpresentcollidingrecordstrusts = เว็บไซต์นี้แสดงรายการข้อมูลที่ชนกันไม่ได้ — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = เว็บไซต์นี้แสดงทะเบียนไม่ได้ในขณะนี้

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = สร้างรายการนี้ไม่ได้ จึงไม่แสดงฟิลด์จากเนื้อหารายการที่สร้างไม่สำเร็จ

trust.page.thresholdofkeycount = { $threshold } จาก { $key_count }

trust.page.timestamprole = บทบาทของตราประทับเวลา

trust.page.trustportalhome = หน้าหลักด้านความน่าเชื่อถือ

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = สองรายการอ้างถึงเส้นทางเดียวกัน คือ { $left } { $left_version } และ { $right } { $right_version } จึงไม่แสดงทั้งสองรายการ

trust.page.unavailable = ใช้งานไม่ได้

trust.page.unavailablereason = ไม่พร้อมใช้งาน { $reason }

trust.page.unavailabletrustsolstoneapp = ไม่พร้อมใช้งาน — trust.solstone.app

trust.page.v1tiptofirstv2record = จากรายการสุดท้าย v1 ถึงรายการแรก v2

trust.page.valid = ใช้ได้

trust.page.verify = ตรวจสอบ

trust.page.verifyarecordyourself = ตรวจสอบรายการด้วยตัวเอง

trust.page.verifythisrecordyourself = ตรวจสอบรายการนี้ด้วยตัวเอง

trust.page.verifytrustsolstoneapp = ตรวจสอบ — trust.solstone.app

trust.page.verifywhatishereyourself = ตรวจสอบข้อมูลที่นี่ด้วยตัวเอง

trust.page.versionversion = เวอร์ชัน { $version }

trust.page.viewproduct = ดู { $product }

trust.page.wedonthaveapageatthataddress = ไม่มีหน้าที่ที่อยู่นั้น

trust.page.whatitmeans = หมายความว่าอย่างไร

trust.page.whatthisdoesnotprove = สิ่งที่หลักฐานนี้ยืนยันไม่ได้

trust.page.whatthisproves = สิ่งที่หลักฐานนี้ยืนยันได้

trust.page.whycoverageisstatednotimplied = ทำไมต้องระบุสิ่งที่ทะเบียนครอบคลุมให้ชัด

trust.page.windows = windows

trust.picker.browser = ภาษาของเบราว์เซอร์

trust.picker.current = ภาษา: { $language }

trust.picker.label = ภาษา

trust.product.recordunavailable = ตรวจสอบรายการของ { $version } ไม่ได้ ({ $reason }) หน้านี้จึงไม่แสดงสิ่งที่รายการนั้นอ้าง

trust.product.summaryempty = ทะเบียนนี้ไม่มีรายการที่ลงลายเซ็นสำหรับ { $product }

trust.product.summaryfailed = สร้างรายการข้อมูลสำหรับ { $product } จากทะเบียนนี้ไม่ได้

trust.product.summaryjournalcount = { $count ->
    *[other] ทะเบียนนี้มีรายการที่ลงลายเซ็น { $count } รายการสำหรับการเผยแพร่ journal ของ solstone ล่าสุดคือเวอร์ชัน { $version } เผยแพร่เมื่อ { $date }
}

trust.product.summarynov1v2unchecked = ไม่มีรายการ v1 สำหรับ { $product } และตรวจสอบทะเบียน v2 ไม่ได้

trust.product.summarynovalidv2 = ไม่มีรายการ v1 สำหรับ { $product } ดูรายการ v2 ด้านล่าง

trust.product.summarytipfailed = สร้างรายการล่าสุดสำหรับ { $product } จากทะเบียนนี้ไม่ได้

trust.product.summarytipinvalid = รายการของ { $product } ({ $version }) ตรวจสอบไม่ผ่านตอนสร้างหน้านี้ ดูเหตุผลได้ในส่วนการตรวจสอบด้านล่าง

trust.product.summarytipunavailable = ตรวจสอบรายการของ { $product } ({ $version }) ไม่ได้ตอนสร้างหน้านี้ ดูเหตุผลได้ในส่วนการตรวจสอบด้านล่าง

trust.product.summaryv1failed = สร้างรายการ v1 สำหรับ { $product } จากทะเบียนนี้ไม่ได้

trust.product.versionsummaryfresh = นี่คือรายการที่ลงลายเซ็นของ { $product } { $version } เผยแพร่เมื่อ { $published_utc } ตัวชี้ความเป็นปัจจุบันที่ลงลายเซ็นแยกของผลิตภัณฑ์ใช้ได้ถึง { $valid_until } รายการและลายเซ็นผ่านการตรวจสอบตอนสร้างหน้านี้

trust.product.versionsummaryinvalid = รายการนี้ของ { $product } { $version } ตรวจสอบไม่ผ่านตอนสร้างหน้านี้ ดูเหตุผลได้ในส่วนการตรวจสอบด้านล่าง

trust.product.versionsummaryunavailable = ตรวจสอบรายการนี้ของ { $product } { $version } ไม่ได้ตอนสร้างหน้านี้ ดูเหตุผลได้ในส่วนการตรวจสอบด้านล่าง

trust.software.journalplatforms = รายการล่าสุดของ journal คือ { $version } ระบุไฟล์สำหรับ { $platforms }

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

trust.vocab.afiledidnotmatchitssigneddescription = ไฟล์ไม่ตรงกับรายละเอียดที่ลงลายเซ็นไว้

trust.vocab.afiledidnotparse = แยกวิเคราะห์ไฟล์ไม่ได้

trust.vocab.anolderversionwasservedthanonealreadyseen = ได้รับเวอร์ชันเก่ากว่าเวอร์ชันที่เคยได้รับแล้ว

trust.vocab.asignaturedidnotcheckout = ลายเซ็นไม่ผ่านการตรวจสอบ

trust.vocab.asserteduntil = ยืนยันไว้ถึง

trust.vocab.av1objectdidnotmatchthemanifest = ออบเจ็กต์ v1 ไม่ตรงกับแมนิเฟสต์

trust.vocab.couldnotbechecked = ตรวจสอบไม่ได้

trust.vocab.didnotverify = ตรวจสอบไม่ผ่าน

trust.vocab.evidencefreshness = ความเป็นปัจจุบันของหลักฐาน

trust.vocab.expired = หมดอายุ

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = จากตารางหลักฐานดิบของรุ่นใดก็ได้ ดาวน์โหลด ledger-entry.json, ledger-entry.json.minisig และไฟล์คีย์ที่ตรึงไว้ตามที่ระบุใน /keys/ แล้วรันคำสั่งนี้:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = นโยบายระบุว่าคีย์ลงลายเซ็นของรายการนี้ไม่ปลอดภัยแล้ว

trust.vocab.method1av1recordwithminisign = วิธีที่ 1: ตรวจรายการ v1 ด้วย minisign

trust.vocab.method2thev2registerwithverifyv2 = วิธีที่ 2: ตรวจทะเบียน v2 ด้วย verify-v2

trust.vocab.method3onev2recordwithverifyrelease = วิธีที่ 3: ตรวจรายการ v2 หนึ่งรายการด้วย verify-release

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = ยังไม่มีรายการ

trust.vocab.notattempted = ยังไม่ได้ลองตรวจ

trust.vocab.nottimebound = ไม่จำกัดเวลา

trust.vocab.oneofitssignedvaliditywindowshadpassed = ช่วงเวลาหนึ่งที่ลงลายเซ็นรับรองไว้สิ้นสุดแล้ว

trust.vocab.partoftheregistercouldnotbefetchedorchecked = ดึงหรือตรวจสอบบางส่วนของทะเบียนไม่ได้

trust.vocab.paused = พักอยู่

trust.vocab.publication = การเผยแพร่

trust.vocab.rebuild = สร้างใหม่

trust.vocab.register = ▤ ทะเบียน

trust.vocab.releasetimeline = ลำดับการเผยแพร่

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = บันทึกไฟล์รากดิบที่ลิงก์จาก /keys/ เป็น tuf-root.json โดยคงทุกไบต์ไว้ ใช้สำเนานี้เป็นรากที่ตรึงไว้ ก่อนใช้ ให้เทียบกับบันทึกระบบของพยาน ค้นหาบรรทัด sha256 ที่ระบุ signed.version ของสำเนา แล้วเทียบค่าแฮชกับ sha256 ที่คำนวณจากไบต์ในสำเนา เทียบรหัสคีย์ที่สำเนาระบุสำหรับบทบาทรากกับบรรทัดรหัสคีย์ที่อยู่เหนือบรรทัดนั้นและใกล้ที่สุด จากนั้นตรวจว่าไม่มีบรรทัดที่ระบุเวอร์ชันสูงกว่า เพราะบันทึกระบบเก็บทุกบรรทัดของเวอร์ชันก่อนหน้า แต่รากที่ตรึงไว้มีเพียงเวอร์ชันเดียว แล้วรันคำสั่งนี้:

trust.vocab.signaturedidnotverify = ลายเซ็นไม่ผ่านการตรวจสอบ

trust.vocab.signed = ✓ ลงลายเซ็นแล้ว

trust.vocab.signingkeys = คีย์ลงลายเซ็น

trust.vocab.solpbcsays = ◆ sol pbc ระบุว่า

trust.vocab.solstoneforlinux = solstone สำหรับ linux

trust.vocab.solstoneformacos = solstone สำหรับ macos

trust.vocab.solstonefortmux = solstone สำหรับ tmux

trust.vocab.solstoneforwindows = solstone สำหรับ windows

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = อ่านสถานะที่ตัวตรวจสอบบันทึกเองกลับมาไม่ได้

trust.vocab.thecheckreportedreason = การตรวจสอบรายงานว่า "{ $reason }"

trust.vocab.thejournal = journal

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = รายการไม่ได้ระบุชื่อที่ใช้เผยแพร่

trust.vocab.therootsrolesetupdidnotcheckout = การตั้งค่าบทบาทของรากไม่ผ่านการตรวจสอบ

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = คีย์ลงลายเซ็นไม่ได้รับอนุญาตสำหรับรายการนี้

trust.vocab.thev1signingkey = คีย์ลงลายเซ็น v1

trust.vocab.thev2signingroot = รากการลงลายเซ็น v2

trust.vocab.thewitnessloglinesforthisroot = บรรทัดบันทึกระบบของพยานสำหรับรากนี้

trust.vocab.thisisthesignedrecordofproductversionpublish1 = นี่คือรายการที่ลงลายเซ็นของ { $product } { $version } เผยแพร่เมื่อ { $published_utc } รายการนี้ไม่ได้อยู่ท้ายสายโซ่ v1 จึงไม่มีช่วงยืนยันความเป็นปัจจุบันของตัวเอง ช่วงนั้นมีเฉพาะรายการสุดท้าย ลายเซ็นยังตรงตามที่เผยแพร่และตรวจสอบได้ในวันนี้

trust.vocab.thisisthesignedrecordofproductversionpublish2 = นี่คือรายการที่ลงลายเซ็นของ { $product } { $version } เผยแพร่เมื่อ { $published_utc } รายการที่มีรายการใหม่มาแทนแล้วจะไม่มีช่วงยืนยันความเป็นปัจจุบันของตัวเอง มีเฉพาะรายการล่าสุดของสายโซ่ที่มีคำยืนยันความเป็นปัจจุบันพร้อมลายเซ็นแยก ลายเซ็นของรายการนี้ยังตรงตามที่เผยแพร่และตรวจสอบแยกได้ในวันนี้

trust.vocab.thisisthesignedrecordofproductversionpublish3 = นี่คือรายการที่ลงลายเซ็นของ { $product } { $version } เผยแพร่เมื่อ { $published_utc } รายการนี้อยู่ท้ายสายโซ่ในปัจจุบัน แต่ตรวจสอบตัวชี้ความเป็นปัจจุบันที่ลงลายเซ็นแยกไม่ได้ ({ $reason }) ข้อความนี้บอกผลของการตรวจครั้งนี้เท่านั้น ลายเซ็นของรายการยังตรงตามที่เผยแพร่และตรวจสอบแยกได้ในวันนี้

trust.vocab.thispageshowsonefactratherthanfourseparatea = หน้านี้แสดงข้อเท็จจริงข้อเดียวแทนการแยกเป็น 4 ด้าน เมื่อไม่มีรายการ ก็ไม่มีช่วงยืนยันความเป็นปัจจุบัน ไม่มีอะไรให้ตรวจสอบ และไม่มีอะไรให้สร้างใหม่

trust.vocab.thisportalisforallofsolstonenotonlythejour = เว็บไซต์นี้ครอบคลุม solstone ทั้งหมด ไม่ใช่แค่ journal เมื่อ sol pbc เผยแพร่รายการข้อมูลการเผยแพร่สำหรับผลิตภัณฑ์ใด จะแสดงที่นี่ หากผลิตภัณฑ์ที่แสดงยังไม่มีรายการ ก็จะระบุไว้

trust.vocab.v1record = รายการ v1

trust.vocab.v1releasetimelineclosedchain = ลำดับการเผยแพร่ v1 (สายโซ่ปิดแล้ว)

trust.vocab.v2record = รายการ v2

trust.vocab.v2registernotchecked = ยังไม่ได้ตรวจทะเบียน v2

trust.vocab.v2releaserecords = รายการข้อมูลการเผยแพร่ v2

trust.vocab.verification = การตรวจสอบ

trust.vocab.verifier = ⟳ ตัวตรวจสอบ

trust.vocab.whattherecordsaysitproves = สิ่งที่รายการระบุว่ายืนยันได้

trust.vocab.whatthev1recordsdonotprove = สิ่งที่รายการ v1 ยืนยันไม่ได้

trust.vocab.whatthev1recordsprove = สิ่งที่รายการ v1 ยืนยันได้

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = ใช้ tuf-root.json ที่ตรึงไว้ฉบับเดิม ระบุรายการด้วยรหัสผลิตภัณฑ์และเวอร์ชันตามพาธของรายการ software/PRODUCT/VERSION โดยไม่ใช้ชื่อที่แสดง แล้วรันคำสั่งนี้:

trust.diag.pointerdoesnotmatchtipdetail = the pointer does not name this release: { $detail }

trust.whitepapers.title = เอกสารไวท์เปเปอร์ — trust.solstone.app

trust.whitepapers.heading = เอกสารไวท์เปเปอร์

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.lead = เราอัปเดตเอกสารฉบับนี้เมื่อบริการเปลี่ยนไป เวอร์ชันเก่ายังอยู่ที่นี่ตามที่เราเผยแพร่ไว้ คุณจึงยังอ่านเวอร์ชันที่มีการอ้างอิงถึงได้ เวอร์ชันเก่าแต่ละเวอร์ชันอธิบายบริการ ณ วันที่ของเวอร์ชันนั้น และเนื้อหาบางส่วนไม่เป็นจริงแล้ว

trust.whitepapers.readcurrent = อ่านเวอร์ชันปัจจุบัน (เวอร์ชัน { $version }, PDF)

trust.whitepapers.columnversion = เวอร์ชัน

trust.whitepapers.columndescribes = อธิบายบริการ ณ วันที่

trust.whitepapers.columnpublished = เผยแพร่เมื่อ

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.currentversion = { $version } (ปัจจุบัน)

trust.whitepapers.footnote = เวอร์ชัน { $version } เป็นเวอร์ชันแรกที่เผยแพร่ต่อสาธารณะ หากต้องการตรวจสอบสำเนา ให้เทียบ SHA-256 ของสำเนากับค่าที่แสดงที่นี่

trust.whitepapers.homelink = ทุกเวอร์ชันของเอกสารนี้ที่เผยแพร่ต่อสาธารณะ
