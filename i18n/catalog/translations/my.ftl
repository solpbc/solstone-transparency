trust.about.body = sol pbc release transparency — { $url }{ $nl }{ $nl }what this surface attests:{ $nl }- what sol pbc released: for each product release, a signed ledger entry{ $nl }  naming the exact artifacts, their sizes, and their SHA-256 digests, plus{ $nl }  the companion release manifests and install/smoke proof receipts.{ $nl }- that it is immutable: release entries and keys live under create-only,{ $nl }  indefinitely retained object paths; nothing under releases/{ $tok }/v/{ $nl }  or releases/keys/ is ever overwritten or deleted.{ $nl }- that history is publicly reconstructible: entries are hash-chained,{ $nl }  signed with the key below, and independently witnessed; anyone can{ $nl }  re-derive and verify the full chain from this surface alone.{ $nl }{ $nl }what this surface does NOT claim:{ $nl }- it does not claim the released binaries provably match their source (no{ $nl }  reproducible-build claim). the guarantee is that any later rewrite of{ $nl }  history is detectable, not that the original attestation is infallible.{ $nl }{ $nl }signing key: releases/keys/solpbc-transparency-1.pub (minisign). rotation{ $nl }publishes a successor key cross-signed by its predecessor in the same{ $nl }directory.{ $nl }{ $nl }delivery surfaces (where the attested bytes are actually served):{ $nl }- solstone-journal: { $url2 } (with the{ $nl }  solstone, solstone-core, solstone-journal-cuda, and{ $nl }  solstone-journal-models packages on the same index){ $nl }- solstone-windows: { $url3 }{ $nl }- solstone-linux: { $url4 }{ $nl }{ $nl }note: "schema" URLs inside ledger entries are version identifiers, not{ $nl }dereferenceable documents.

trust.axis.asserteduntilwhen = { $when } အထိ အတည်ပြုဖော်ပြထားသည်

trust.axis.detail = အသေးစိတ်

trust.axis.freshuntilwhen = { $when } အထိ လတ်ဆတ်သည်

trust.axis.howthiswaschecked = စစ်ဆေးခဲ့ပုံ

trust.axis.item = အရာ

trust.axis.key = ကီး

trust.axis.notesha256digestbyteslength = { $length ->
    *[other] { $note } { $tok } { $digest } { $length } ဘိုက်
}

trust.axis.raw = မူရင်း

trust.axis.signed = လက်မှတ်ထိုးထားသည်

trust.axis.signedwhen = { $when } တွင် လက်မှတ်ထိုးထားသည်

trust.axis.stamp = { $when } တွင် သက်တမ်းကုန်ခဲ့သည်

trust.axis.verified = စစ်ဆေးအတည်ပြုပြီး

trust.axis.verifiedwhen = { $when } တွင် စစ်ဆေးအတည်ပြုခဲ့သည်

trust.chrome.backto = { $product } သို့ ပြန်သွား

trust.claims.doesnotprove = { $claim }

trust.claims.doesprove = { $claim }

trust.copy.amanifestbindingthev1releaserecordsintothev = ဤစာမျက်နှာကို တည်ဆောက်ချိန်တွင် v1 ထုတ်ဝေမှု မှတ်တမ်းများကို v2 အခြေခံအထောက်အထားနှင့် တွဲချိတ်ပေးသည့် ဖိုင်စာရင်းကို စစ်ဆေးအတည်ပြုမရခဲ့ပါ ({ $reason })။ စစ်ဆေးမှု ထိုနေရာတွင် ရပ်သွားပြီး v1 မှတ်တမ်းတစ်ခုခုအပေါ် အဆုံးအဖြတ် မဟုတ်ပါ။ v1 မှတ်တမ်းတစ်ခုချင်းစီ၏ ကိုယ်ပိုင်စစ်ဆေးချက်ကို သက်ဆိုင်ရာ စာမျက်နှာတွင် ကြည့်ပါ။

trust.copy.arecordofproductversionwasexpectedbasisandi = { $product } { $version } အတွက် မှတ်တမ်းရှိမည်ဟု မျှော်လင့်ထားသော်လည်း ({ $basis }) ဤမှတ်ပုံတင်စာရင်းတွင် မရှိပါ။ စာရင်းတွင် ကွက်လပ် ရှိသည်ကိုသာ ဖော်ပြပြီး ထုတ်ဝေမှုအကြောင်း သက်သေမပြပါ။

trust.copy.asignedvaliditywindowonthisregisterhadpassed = ဤမှတ်ပုံတင်စာရင်းအတွက် လက်မှတ်ထိုးထားသည့် အကျုံးဝင်ကာလက { $date } တွင် ကျော်လွန်ခဲ့ပါပြီ။ ထိုရက်နောက်ပိုင်း မှတ်တမ်းများကို ပြန်မစစ်ရသေးပါ။ ယင်းက sol pbc ၏ အတည်ပြုချက် မည်မျှကြာပြီဖြစ်သည်ကို ဖော်ပြပြီး မှတ်တမ်းတစ်ခုချင်း၏ လက်မှတ်အကြောင်း မဖော်ပြပါ။

trust.copy.eachproductbelowshowswhetherithasasignedrec = အောက်ရှိ ထုတ်ကုန်တစ်ခုစီတွင် ဤမှတ်ပုံတင်စာရင်းထဲ၌ v1 သို့မဟုတ် v2 လက်မှတ်ထိုးမှတ်တမ်း ရှိမရှိကို ပြထားသည်။ မှတ်တမ်းတစ်ခုစီတွင် အကျုံးဝင်သည့် ဖိုင်အတိအကျကို စာရင်းပြုထားသည်။ အက်ပ်စတိုးများမှ ထုတ်ဝေသည့် အက်ပ်များ (ios၊ android) အတွက် sol pbc ဖြန့်ချိဖိုင် url မရှိသလို ဤနေရာတွင်လည်း မှတ်တမ်းမရှိပါ။ ထိုအချက်သည် ဘီလ်ဒ်များကို မည်သို့ ဖြန့်ချိသည်ကိုသာ ဖော်ပြခြင်းဖြစ်ပြီး ထိုအက်ပ်များအကြောင်း ပြောဆိုခြင်း မဟုတ်ပါ။ ထုတ်ကုန် စာရင်းမပါခြင်း သို့မဟုတ် ဗားရှင်းအတွက် မှတ်တမ်းမရှိခြင်းသည် မထုတ်ဝေခဲ့ကြောင်း သက်သေမဟုတ်ပါ။ ဤစာရင်းတွင် မှတ်တမ်း မရှိသည်ကိုသာ ဆိုလိုသည်။

trust.copy.everyrecordonthissiteissignedandyoucanchec = ဤဆိုက်ရှိ မှတ်တမ်းတိုင်းတွင် လက်မှတ်ပါသည်။ မှတ်တမ်းနှင့်အတူ ထုတ်ပြန်ထားသည့် အများသုံးကီးဖြင့် ထိုလက်မှတ်ကို ကိုယ်တိုင် စစ်ဆေးနိုင်သည်။ လက်မှတ်မှန်ကန်လျှင် လက်မှတ်ထိုးပြီးနောက် မှတ်တမ်း မပြောင်းလဲခဲ့ကြောင်း သိနိုင်သည်။ ဆော့ဖ်ဝဲကိုယ်တိုင် လုံခြုံခြင်း ရှိမရှိ သို့မဟုတ် ဖော်ပြထားသည့်အတိုင်း လုပ်ဆောင်ခြင်း ရှိမရှိကိုမူ လက်မှတ်က မပြောနိုင်ပါ။

trust.copy.newestrecordedreleaseversionsigneddate = မှတ်တမ်းထဲရှိ နောက်ဆုံးထုတ်ဝေမှု { $version } ({ $date } တွင် လက်မှတ်ထိုး)

trust.copy.nonepublishedyet = မထုတ်ပြန်ရသေးပါ

trust.copy.publicationtothisregisterispausedrightnowby = ဤမှတ်ပုံတင်စာရင်းသို့ ထုတ်ပြန်ခြင်းကို လောလောဆယ် ဆုံးဖြတ်ချက်ဖြင့် ရပ်ထားသည်။ ဖြစ်ရပ်တစ်ခု သို့မဟုတ် စနစ်ရပ်တန့်မှုကြောင့် မဟုတ်ပါ။ solstone မျက်နှာပြင်အားလုံးကို တစ်ပြိုင်တည်း ထုတ်ဝေမချင်း sol pbc က လက်မှတ်ထိုးထားသော မှတ်တမ်းအသစ်များကို ဆိုင်းထားပြီး ထိုအချိန်တွင် ထုတ်ပြန်မှုကို ပြန်သုံးသပ်ပါမည်။ ဤနေရာတွင် ထုတ်ပြန်ပြီးသား မှတ်တမ်းတိုင်း မပြောင်းလဲဘဲ ဆက်ရှိနေပြီး မူလအတိုင်း စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.copy.publishingrecords = မှတ်တမ်းများ ထုတ်ပြန်ခြင်း

trust.copy.solpbchascreateditsv2signingrootandboundth1 = sol pbc က v2 လက်မှတ်ထိုး အခြေခံအထောက်အထားကို ဖန်တီးပြီး v1 ထုတ်ဝေမှု မှတ်တမ်းများကို ထိုအထဲ တွဲချိတ်ထားသည်။ ထိုအောက်တွင် ထုတ်ဝေမှု မှတ်တမ်း မထုတ်ပြန်ရသေးပါ။ v1 မှတ်တမ်းတိုင်း မပြောင်းလဲဘဲ ဆက်ရှိနေပြီး v1 ကီးနှင့် မူလအတိုင်း စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.copy.solpbchascreateditsv2signingrootandboundth2 = sol pbc က v2 လက်မှတ်ထိုး အခြေခံအထောက်အထားကို ဖန်တီးပြီး { $products } ဆိုင်ရာ v1 ထုတ်ဝေမှု မှတ်တမ်းများကို ထိုအထဲ တွဲချိတ်ထားသည်။ ကျန် v1 ထုတ်ဝေမှု မှတ်တမ်းများကို မတွဲချိတ်ရသေးပါ။ ထိုအောက်တွင် ထုတ်ဝေမှု မှတ်တမ်း မထုတ်ပြန်ရသေးပါ။ v1 မှတ်တမ်းတိုင်း မပြောင်းလဲဘဲ ဆက်ရှိနေပြီး v1 ကီးနှင့် မူလအတိုင်း စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.copy.solpbchascreateditsv2signingrooteveryv1rec = sol pbc က v2 လက်မှတ်ထိုး အခြေခံအထောက်အထားကို ဖန်တီးထားသည်။ v1 မှတ်တမ်းတိုင်း မပြောင်းလဲဘဲ ဆက်ရှိနေပြီး v1 ကီးနှင့် မူလအတိုင်း စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.copy.solpbchascreateditsv2signingrootnoreleaser = sol pbc က v2 လက်မှတ်ထိုး အခြေခံအထောက်အထားကို ဖန်တီးထားသည်။ ထိုအောက်တွင် ထုတ်ဝေမှု မှတ်တမ်း မထုတ်ပြန်ရသေးပါ။ v1 မှတ်တမ်းတိုင်း မပြောင်းလဲဘဲ ဆက်ရှိနေပြီး v1 ကီးနှင့် မူလအတိုင်း စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.copy.solpbchaspublishedsignedrecordsforsomeofits = sol pbc က ဆော့ဖ်ဝဲတချို့အတွက် လက်မှတ်ထိုးထားသည့် မှတ်တမ်းများ ထုတ်ပြန်ထားသည်။ ဆော့ဖ်ဝဲအားလုံး ပါဝင်ချင်မှ ပါဝင်မည်။

trust.copy.solpbcpublishesreleaserecordsunderitsv2signi = sol pbc သည် v2 လက်မှတ်ထိုး အခြေခံအထောက်အထားအောက်တွင် ထုတ်ဝေမှု မှတ်တမ်းများ ထုတ်ပြန်သည်။ ပထမဆုံးမှာ { $product } { $version } ဖြစ်သည်။ ဤနေရာတွင် မည်သည့်ထုတ်ကုန်များ မှတ်တမ်းရှိသည်ကို ဆော့ဖ်ဝဲ စာမျက်နှာတွင် စာရင်းပြထားသည်။

trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa = linux အတွက် solstone နှင့် windows အတွက် solstone က ဂျာနယ်နှင့် သီးခြား ဖြစ်သည်။ ဤမှတ်ပုံတင်စာရင်းတွင် ဖော်ပြထားသည်က ထိုအက်ပ်များနှင့်သာ သက်ဆိုင်သည်။

trust.copy.solstoneisatrademarkofsolpbc = solstone သည် sol pbc ၏ ကုန်အမှတ်တံဆိပ် ဖြစ်သည်။

trust.copy.thatourregistercurrentlyhasnosignedrecordfor = windows ထုတ်ဝေမှုအတွက် လက်မှတ်ထိုးထားသည့် မှတ်တမ်း ဤစာရင်းတွင် လောလောဆယ် မရှိကြောင်း။

trust.copy.thatsolpbcsignedarecordnamingtheseexactarti = sol pbc က ဤဖြန့်ချိဖိုင်အတိအကျ၊ ၎င်းတို့၏ ဟက်ရှ်တန်ဖိုးများနှင့် ထုတ်ဝေရက်စွဲကို ဖော်ပြထားသည့် မှတ်တမ်းကို လက်မှတ်ထိုးခဲ့ကြောင်း၊ မှတ်တမ်းတစ်ခုစီကို ကွင်းဆက်ထဲရှိ ရှေ့တစ်ခုနှင့် မှန်ကန်စွာ ချိတ်ဆက်ထားကြောင်း။

trust.copy.thatsolpbcsignedarecordnamingthisreleasesex = sol pbc က ဤထုတ်ဝေမှု၏ ဖြန့်ချိဖိုင်အတိအကျ၊ ဟက်ရှ်တန်ဖိုးများနှင့် ထုတ်ဝေရက်စွဲကို ဖော်ပြထားသည့် မှတ်တမ်းကို လက်မှတ်ထိုးခဲ့ကြောင်း။

trust.copy.thatsolpbcssigningkeyattestedtheseexactartif = sol pbc ၏ လက်မှတ်ထိုးကီးက ဖော်ပြထားသည့် အချိန်တွင် ဤဖြန့်ချိဖိုင်အတိအကျကို အတည်ပြုခဲ့ကြောင်း။ မှတ်တမ်းထဲတွင် ဖိုင်အမည်၊ အရွယ်အစားနှင့် ဟက်ရှ်တန်ဖိုးများ ပါပြီး ဤမှတ်တမ်းက ကွင်းဆက်ထဲတွင် ရှေ့တစ်ခုနှင့် မှန်ကန်စွာ ချိတ်ဆက်နေကြောင်း။

trust.copy.thatsolstonehasneverbeenreleasedforwindows = windows အတွက် solstone ကို တစ်ခါမှ မထုတ်ဝေခဲ့ကြောင်း။

trust.copy.thattheseareallthejournalversionsweverelease = ယင်းတို့သည် ထုတ်ဝေခဲ့သမျှ ဂျာနယ်ဗားရှင်း အားလုံးဖြစ်ကြောင်း၊ သို့မဟုတ် မှတ်တမ်းထဲရှိ ဗားရှင်းသည် လက်ရှိ သုံးနေသည့်ဗားရှင်း ဖြစ်ကြောင်း။

trust.copy.thatthesourcecodewepointtoproducedtheseexac = ညွှန်းထားသည့် အရင်းကုဒ်က ဤဘိုက်အတိအကျကို ထုတ်ပေးခဲ့ကြောင်း (ဘီလ်ဒ်ကို တစ်ထပ်တည်း ပြန်တည်ဆောက်နိုင်ကြောင်း အာမမခံပါ)၊ သို့မဟုတ် ယင်းက လက်ရှိ ထည့်သွင်းထားသည့် သို့မဟုတ် ဒေါင်းလုဒ်လုပ်နိုင်သည့် ဗားရှင်းဖြစ်ကြောင်း။

trust.copy.thatthisistheonlylinuxreleasewevemadeortha = ယင်းက ထုတ်ဝေခဲ့သမျှ linux ဗားရှင်း တစ်ခုတည်းဖြစ်ကြောင်း၊ သို့မဟုတ် ယခုသုံးနေသည့် ဗားရှင်း ဖြစ်ကြောင်း။

trust.copy.thecommandexited2becauseitcouldntreaditsinp = အဝင်ဒေတာကို ဖတ်မရသဖြင့် ကွန်မန်းက ကုဒ် 2 ဖြင့် ထွက်သွားသည်။ အများအားဖြင့် တွယ်ထားသည့် အခြေခံအထောက်အထားဖိုင်ကို ဖတ်မရခြင်း ဖြစ်သည်။ စစ်ဆေးမှု မလုပ်ဖြစ်ခဲ့ပါ။ စစ်ဆေးမှု မအောင်မြင်ခြင်းနှင့် သီးခြားဖြစ်ပြီး မှတ်တမ်းအကြောင်း သက်သေ မပြပါ။

trust.copy.thecommandexited2becausethepinnedrootcouldnt = တွယ်ထားသည့် အခြေခံအထောက်အထားကို ဖတ်မရသဖြင့် ကွန်မန်းက ကုဒ် 2 ဖြင့် ထွက်သွားသည်။ စစ်ဆေးမှု မလုပ်ဖြစ်ခဲ့ပါ။ စစ်ဆေးမှု မအောင်မြင်ခြင်းနှင့် သီးခြားဖြစ်ပြီး မှတ်ပုံတင်စာရင်းအကြောင်း သက်သေ မပြပါ။

trust.copy.thecommandprintedacceptedandexited0theregist = ကွန်မန်းက { $tok } ကို ထုတ်ပြပြီး ထွက်ကုဒ် 0 ဖြင့် ပြီးဆုံးခဲ့သည်။ သင် ရယူခဲ့သည့် မှတ်ပုံတင်စာရင်းသည် တွယ်ထားသည့် အခြေခံအထောက်အထားက ခွင့်ပြုထားသော ကီးများဖြင့် လက်မှတ်ထိုးထားသည့်အတိုင်း ကိုက်ညီပြီး၊ မှတ်တမ်းတိုင်း၏ ဘိုက်များသည် လက်မှတ်ထိုးထားသည့် ဖော်ပြချက်နှင့် ကိုက်ညီကာ၊ သင် စစ်ဆေးချိန်တွင် လက်မှတ်ထိုးထားသည့် အကျုံးဝင်ကာလ တစ်ခုမျှ မကျော်လွန်သေးပါ။

trust.copy.thecommandprintedacceptedreleaserecordandexit = ကွန်မန်းက { $tok } ကို ထုတ်ပြပြီး ထွက်ကုဒ် 0 ဖြင့် ပြီးဆုံးခဲ့သည်။ မှတ်တမ်းကို သင်၏ တွယ်ထားသည့် အခြေခံအထောက်အထားမှတစ်ဆင့် စစ်ဆေးအတည်ပြုပြီး၊ လက်မှတ်ကို ခွင့်ပြုထားသော ကီးနှင့် တိုက်ဆိုင်စစ်ဆေးကာ၊ ဖော်ပြထားသည့် ဖိုင်တိုင်းကို ရယူ၍ မှတ်တမ်းတင်ထားသည့် အလျားနှင့် { $tok2 } တို့ ကိုက်ညီမှု ရှိခဲ့သည်။

trust.copy.thecommandprintedrejectedwithareasonandexite1 = ကွန်မန်းက { $tok } ကို အကြောင်းရင်းနှင့်တကွ ထုတ်ပြပြီး ထွက်ကုဒ် 1 ဖြင့် ပြီးဆုံးခဲ့သည်၊ အကြောင်းရင်းကို ဖတ်ပါ။ "{ $tok2 }" သည် sol pbc ၏ လက်မှတ်ထိုးထားသည့် အကျုံးဝင်ကာလတစ်ခု ကျော်လွန်သွားကြောင်း ဆိုလိုသည် (မည်သည့် မှတ်တမ်း၏ လက်မှတ်အကြောင်းမျှ မဟုတ်ဘဲ sol pbc ၏ အတည်ပြုချက်ဆိုင်ရာ အချက်သာ ဖြစ်သည်)။ "{ $tok3 }" သို့မဟုတ် "{ $tok4 }" သည် အရာတစ်ခုကို ရယူ၍ မရခဲ့သဖြင့် စစ်ဆေးမှု မပြီးမြောက်ကြောင်း ဆိုလိုသည်။ "{ $tok5 }" သည် မှတ်ပုံတင်စာရင်းကို မဟုတ်ဘဲ သင့်စက်ပေါ်ရှိ ဖိုင်တစ်ခုကို ညွှန်ပြသည်၊ "{ $tok6 }" သည် ဖိုင်တစ်ခုကို ဖတ်၍ မရကြောင်း သို့မဟုတ် ခွဲခြမ်းဖတ်ရှုမရကြောင်း ဆိုလိုသည်၊ အသေးစိတ် စာကြောင်းသည် အကွက်ကို အမည်ဖော်ပြပြီး ဖိုင်ကိုမူ အမြဲ အမည်ဖော်ပြသည် မဟုတ်သဖြင့် ပထမအကြိမ် လုပ်ဆောင်သည့်အခါ သင် သိမ်းဆည်းထားသည့် အခြေခံအထောက်အထားဖိုင်ကို အရင်စစ်ဆေးပါ။ အခြား မည်သည့် အကြောင်းရင်းမဆို { $tok7 } က ပေးပို့ထားသည်က စစ်ဆေးမအောင်မြင်ခဲ့ကြောင်း ဆိုလိုသည်။

trust.copy.thecommandprintedrejectedwithareasonandexite2 = ကွန်မန်းက { $tok } ကို အကြောင်းရင်းနှင့်တကွ ထုတ်ပြပြီး ထွက်ကုဒ် 1 ဖြင့် ပြီးဆုံးခဲ့သည်၊ အကြောင်းရင်းကို ဖတ်ပါ။ { $tok2 } သည် သင် ရိုက်ထည့်လိုက်သည့် ထုတ်ကုန် id သို့မဟုတ် ဗားရှင်းသည် မှန်ကန်သော အမည်မဟုတ်ကြောင်း ဆိုလိုသည်၊ { $tok3 } သည် ထိုထုတ်ကုန် id နှင့် ဗားရှင်းအောက်တွင် မှတ်တမ်းမရှိကြောင်း ဆိုလိုပြီး စာရင်းတွင် ကွက်လပ်ရှိသည်ကိုသာ ဖော်ပြ၍ ထုတ်ဝေမှုအကြောင်း သက်သေမဟုတ်ပါ။ trust-store ဆိုင်ရာ အကြောင်းရင်းသည် သင့်စက်ပေါ်ရှိ ဖိုင်တစ်ခုကို ညွှန်ပြသည်။ ဖိုင်ရယူမှုနှင့် ဆိုင်သည့် အကြောင်းရင်းသည် ဖိုင်တစ်ခုကို ရယူ၍ မရခဲ့သဖြင့် စစ်ဆေးမှု မပြီးမြောက်ကြောင်း ဆိုလိုသည်။ { $tok4 } သည် နည်းလမ်း 2 တွင် ဖော်ပြထားသည့် အတိုင်းပင် ဖြစ်သည်။ ဤနေရာတွင် ဖော်ပြထားသည့် ကွန်မန်းဖြင့် စစ်ဆေးရာ၌ အခြား မည်သည့် အကြောင်းရင်းမဆို သင့်ထံ ပေးပို့လာသည့် မှတ်ပုံတင်စာရင်း၊ မှတ်တမ်း သို့မဟုတ် ယင်းတွင် ဖော်ပြထားသည့် ဖိုင်တစ်ခုခု စစ်ဆေးမအောင်မြင်ခဲ့ကြောင်း ဆိုလိုသည်။

trust.copy.thedistributedfilesthemselvesarenthostedonthi = ဖြန့်ချိသည့် ဖိုင်များကို ဤအထောက်အထားဆိုက်တွင် မထားပါ။ ဖိုင်အမည်နှင့် ဟက်ရှ်တန်ဖိုးများကို အပေါ်ရှိ လက်မှတ်ထိုးမှတ်တမ်းတွင် ဖော်ပြထားသည်။ စစ်ဆေးရန် လင့်ခ်ဖွင့်မည့်အစား ရှိပြီးသား ဖိုင်၏ ဟက်ရှ်ကို တွက်ပြီး ဤနေရာတွင် ဖော်ပြထားသည့် တန်ဖိုးနှင့် တိုက်စစ်ပါ။

trust.copy.theproductsbelowaretheoneswevepublishedatle = အောက်တွင် ဖော်ပြထားသည့် ထုတ်ကုန်များအတွက် လက်မှတ်ထိုးထားသည့် မှတ်တမ်း အနည်းဆုံး တစ်ခုစီ ထုတ်ပြန်ထားသည်။ ထုတ်ကုန်တစ်ခု စာရင်းတွင် မပါခြင်း၊ သို့မဟုတ် စာရင်းပါသည့် ထုတ်ကုန်၏ မှတ်တမ်းဝင် ဗားရှင်းနှစ်ခုကြား ကွက်လပ်ရှိခြင်းသည် မည်သည့်အရာမျှ မထုတ်ဝေခဲ့ကြောင်း သက်သေမဟုတ်ပါ။ မှတ်ပုံတင်စာရင်းတွင် ထိုထုတ်ဝေမှုအတွက် မှတ်တမ်းမရှိသည်ကိုသာ ဆိုလိုပြီး ထိုအချက်သည် မှတ်ပုံတင်စာရင်းအကြောင်း ဖြစ်ကာ ထုတ်ဝေခဲ့သည်များအကြောင်း မဟုတ်ပါ။

trust.copy.therearethreewaystocheckwhatisherev1record = ဤနေရာတွင် ရှိသည်များကို စစ်ဆေးနိုင်သည့် နည်းလမ်း သုံးခု ရှိသည်။ v1 မှတ်တမ်းများကို minisign နှင့် v1 ကီးသုံး၍ စစ်ဆေးသည်။ v2 မှတ်ပုံတင်စာရင်း တစ်ခုလုံးကို တွယ်ထားသည့် v2 အခြေခံအထောက်အထားနှင့် verify-v2 သုံး၍ တိုက်စစ်သည်။ v2 မှတ်တမ်း တစ်ခုကို verify-release ဖြင့် စစ်ဆေးပြီး မှတ်တမ်း၏ ကိုယ်ပိုင်လက်မှတ်ကိုလည်း စစ်ကာ အမည်ဖော်ပြထားသည့် ဖိုင်များကို ရယူသည်။ မှတ်တမ်းတစ်ခုစီ မည်သည့်ကွင်းဆက်တွင် ပါဝင်သည်ကို သက်ဆိုင်ရာ စာမျက်နှာတွင် ဖော်ပြထားသည်။

trust.copy.therecordforversiondidnotverifyreasonsonoth = { $version } အတွက် မှတ်တမ်းကို အတည်ပြုမရခဲ့ပါ ({ $reason })။ ထို့ကြောင့် ၎င်းက အတည်ပြုဖော်ပြထားသည်များကို ဤနေရာတွင် မပြပါ။

trust.copy.therecordstateswhatitdoesanddoesnotprovebo = မှတ်တမ်းတွင် မည်သည်တို့ကို သက်သေပြပြီး မည်သည်တို့ကို သက်သေမပြကြောင်း ဖော်ပြထားသည်။ အောက်ရှိ စာရင်းနှစ်ခုလုံးကို လက်မှတ်ထိုးထားသည့် မှတ်တမ်းမှ စကားလုံးမပြောင်းဘဲ ဖော်ပြထားသည်။

trust.copy.theregistermovesfromthev1tipprevtothefirst = မှတ်ပုံတင်စာရင်းက v1 ကွင်းဆက် အဆုံး { $prev } မှ ပထမ v2 မှတ်တမ်း { $next } သို့ ဆက်သွားသည်။ နှစ်ခုကြားက ဗားရှင်းများအတွက် ဤနေရာတွင် မှတ်တမ်းမရှိပါ။ ဤအချက်က မှတ်ပုံတင်စာရင်းနှင့်သာ သက်ဆိုင်သည်။

trust.copy.theresnorecordhereforthatversionthatisntevi = ထိုဗားရှင်းအတွက် ဤနေရာတွင် မှတ်တမ်းမရှိပါ။ မထုတ်ဝေခဲ့ကြောင်း သက်သေမဟုတ်ပါ။ ဤမှတ်ပုံတင်စာရင်းတွင် လက်မှတ်ထိုးထားသည့် မှတ်တမ်း မရှိသည်ကိုသာ ဆိုလိုသည်။

trust.copy.theresnorecordhereforversionthechainrunsfro = { $version } အတွက် ဤနေရာတွင် မှတ်တမ်းမရှိပါ။ ကွင်းဆက်က { $prev } မှ { $next } သို့ ထိုဗားရှင်း မပါဘဲ ဆက်သွားသည်။ ဤမှတ်ပုံတင်စာရင်းတွင် ကွက်လပ်ရှိခြင်းက { $version } ကို တစ်ခါမှ မထုတ်ဝေခဲ့ကြောင်း သက်သေမဟုတ်ပါ။

trust.copy.theresnothingatthisaddressheadbacktothetrus = ဤလိပ်စာတွင် မည်သည့်အရာမျှ မရှိပါ။ ယုံကြည်မှုစာမျက်နှာ ပင်မသို့ ပြန်သွားပါ၊ သို့မဟုတ် သတ်မှတ်ထုတ်ကုန်တစ်ခုအတွက် ဆော့ဖ်ဝဲ မှတ်ပုံတင်စာရင်းတွင် စစ်ဆေးကြည့်ပါ။

trust.copy.theselinesarepublishedatmorethanonelocation = ဤစာကြောင်းများကို sol pbc ထိန်းချုပ်သည့် နေရာ တစ်ခုထက်ပိုပြီး ထုတ်ပြန်ထားသည်။ နေရာများကို အောက်တွင် ဖော်ပြထားသည်။ တွယ်ထားပြီးသား အခြေခံအထောက်အထားကို တိုက်စစ်ရန် သုံးနိုင်သည်။ စာကြောင်းများ ကိုယ်တိုင်က ယုံကြည်မှု အခြေခံအထောက်အထား မဟုတ်ပါ။ သက်သေမှတ်တမ်းတွင် အခြေခံအထောက်အထား ဗားရှင်းတစ်ခုစီအတွက် sha256 စာကြောင်း တစ်ကြောင်း ထပ်တိုးသည်။ ကီး ID စာကြောင်းက ၎င်းအောက်ရှိ sha256 စာကြောင်းအားလုံးနှင့် သက်ဆိုင်ပြီး ကီးအစု ပြောင်းမှသာ ထပ်ပေါ်သည်။

trust.copy.thesignaturechecksoutthisexactrecordmatchesw = လက်မှတ် စစ်ဆေးအောင်မြင်သည်။ ဤမှတ်တမ်းက လက်မှတ်ထိုးထားသည့် မူရင်းနှင့် အတိအကျတူပြီး ပြောင်းလဲထားခြင်း မရှိပါ။

trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy = လက်မှတ် စစ်ဆေးမအောင်မြင်ပါ။ ဤမိတ္တူကို မယုံပါနှင့်။ မည်သို့ ရရှိခဲ့သည်ကို အသိပေးပါ။

trust.copy.thev1chainofproductclosedatversionitishist = { $product } ဆိုင်ရာ v1 ကွင်းဆက်ကို { $version } တွင် ပိတ်ခဲ့သည်။ သမိုင်းမှတ်တမ်းအဖြစ် ရှိနေပြီး လက်မှတ်လည်း ရှိဆဲ၊ v1 ကီးနှင့်လည်း စစ်ဆေးအတည်ပြုနိုင်ဆဲ ဖြစ်သည်။ ကွင်းဆက်ထဲရှိ မည်သည့်အရာကိုမျှ လက်မှတ်ထပ်မထိုးခဲ့သလို နေရာမရွှေ့ခဲ့ပါ။

trust.copy.thev1chainrecordednoreleaseofsolstoneforwin = v1 ကွင်းဆက်တွင် windows အတွက် solstone ထုတ်ဝေမှု မမှတ်တမ်းတင်ခဲ့ပါ။ ကွင်းဆက် ပိတ်ပြီးပြီဖြစ်သဖြင့် နောက်လည်း မှတ်တမ်းတင်မည် မဟုတ်ပါ။ windows အတွက် solstone မှတ်တမ်း ရှိလာလျှင် v2 အခြေခံအထောက်အထားအောက်တွင် ရှိပြီး ဤစာမျက်နှာတွင် ပြပါမည်။

trust.copy.thev1releaserecordscountobjectsareboundinto = { $count ->
    *[other] လက်မှတ်ထိုးထားသည့် ဖိုင်စာရင်းများက v1 ထုတ်ဝေမှု မှတ်တမ်းများ ({ $count } ခု) ကို v2 အခြေခံအထောက်အထားနှင့် တွဲချိတ်ပေးထားသည်။ ဤစာမျက်နှာ တည်ဆောက်ချိန်တွင် အားလုံး စစ်ဆေးအောင်မြင်ခဲ့သည်။
}

trust.copy.thev1releaserecordsofproductscountobjectsare = { $count ->
    *[other] ဤစာမျက်နှာ တည်ဆောက်ချိန်တွင် စစ်ဆေးအောင်မြင်ခဲ့သည့် လက်မှတ်ထိုး ဖိုင်စာရင်းများက { $products } ဆိုင်ရာ v1 ထုတ်ဝေမှု မှတ်တမ်းများ ({ $count } ခု) ကို v2 အခြေခံအထောက်အထားနှင့် တွဲချိတ်ပေးထားသည်။ ကျန် v1 ထုတ်ဝေမှု မှတ်တမ်းများကို မတွဲချိတ်ရသေးပါ။
}

trust.copy.thev2registerdidnotverifywhenthispagewasbu = ဤစာမျက်နှာ တည်ဆောက်ချိန်တွင် v2 မှတ်ပုံတင်စာရင်းကို စစ်ဆေးအတည်ပြုမရခဲ့သဖြင့် ({ $reason }) စာရင်းမှ မည်သည့်အရာကိုမျှ ဤနေရာတွင် မပြပါ။ ဤအချက်က စစ်ဆေးမှုနှင့်သာ သက်ဆိုင်သည်။

trust.copy.thisfiledescribesthev1chaininthev1chainsow = ဤဖိုင်က v1 ကွင်းဆက်ကို ၎င်း၏ မူရင်းစကားလုံးများနှင့် ရှင်းပြထားသည်။ ထုတ်ပြန်ခဲ့သည့်အတိုင်း ပြထားသည်။

trust.copy.thisisthesignedrecordofproductversionpublish1 = { $published_utc } တွင် ထုတ်ပြန်ခဲ့သည့် { $product } { $version } ၏ လက်မှတ်ထိုးမှတ်တမ်း ဖြစ်သည်။ ထုတ်ကုန်၏ သီးခြား လက်မှတ်ထိုးထားသည့် လတ်ဆတ်မှု ညွှန်းချက်က { $valid_until } အထိ အကျုံးဝင်ခဲ့သည်။ ထိုကာလက ကျော်လွန်ပြီး မှတ်တမ်းပါဝင်သည့် v1 ကွင်းဆက်ကိုလည်း ပိတ်ထားသဖြင့် ပိုမိုသစ်လွင်သည့် v1 ညွှန်းချက်နှင့် သက်တမ်းမတိုးတော့ပါ။ မှတ်တမ်းနှင့် လက်မှတ်က ထုတ်ပြန်ခဲ့သည့်အတိုင်း ရှိနေပြီး ယနေ့လည်း စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.copy.thisisthesignedrecordofproductversionpublish2 = { $published_utc } တွင် ထုတ်ပြန်ခဲ့သည့် { $product } { $version } ၏ လက်မှတ်ထိုးမှတ်တမ်း ဖြစ်သည်။ ထုတ်ကုန်၏ သီးခြား လက်မှတ်ထိုးထားသည့် လတ်ဆတ်မှု ညွှန်းချက်က { $valid_until } အထိ အကျုံးဝင်ခဲ့သည်။ ထိုကာလက ကျော်လွန်ပြီးပြီ။ ထုတ်ပြန်မှု ခဏရပ်ထားခြင်းကြောင့် ဖြစ်ပြီး မှတ်တမ်းကိုယ်တိုင်တွင် ပြဿနာရှိသောကြောင့် မဟုတ်ပါ။ မှတ်တမ်းနှင့် လက်မှတ်က ထုတ်ပြန်ခဲ့သည့်အတိုင်း ရှိနေပြီး ယနေ့လည်း စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.copy.thisisthev2releaserecordofproductversionsig = { $issued_at } တွင် လက်မှတ်ထိုးခဲ့သည့် { $product } { $version } ဆိုင်ရာ v2 ထုတ်ဝေမှု မှတ်တမ်း ဖြစ်သည်။ ဤထုတ်ဝေမှုအဖြစ် sol pbc မှတ်တမ်းတင်ထားသည့် နောက်ဆုံးဘိုက် အတိအကျကို ဖော်ပြသည်။ ဖိုင်တစ်ခုစီ၏ url၊ အလျားနှင့် { $tok } ပါဝင်သည်။ မှတ်ပုံတင်စာရင်းသည် { $asserted_until } အထိ လတ်ဆတ်ကြောင်း အတည်ပြုဖော်ပြထားသည်။

trust.copy.thiskeyverifieseverysignedrecordpublishedint = ဤကီးနှင့် ဤမှတ်ပုံတင်စာရင်းတွင် ထုတ်ပြန်ထားသည့် လက်မှတ်ပါ မှတ်တမ်းတိုင်းကို စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing = ဤကီးနှင့် v1 ကွင်းဆက်ကိုသာ စစ်ဆေးအတည်ပြုနိုင်သည်။ အသစ် မည်သည့်အရာကိုမျှ လက်မှတ်မထိုးပါ။

trust.copy.thispageisaboutproductthesolstoneappthejour = ဤစာမျက်နှာက solstone အက်ပ်ဖြစ်သည့် { $product } အကြောင်းပါ။ ဂျာနယ်က သီးခြားထုတ်ကုန် ဖြစ်ပြီး သူ့အတွက် မှတ်တမ်းများ သီးခြားရှိသည်။

trust.copy.thisregisteralsoholdsrecordsforproductsthisp = ဤမှတ်ပုံတင်စာရင်းတွင် { $products } အတွက် မှတ်တမ်းများလည်း ရှိသည်။ ဤဆိုက်တွင် ၎င်းတို့အတွက် စာမျက်နှာ မရှိသေးသဖြင့် မူရင်းမှတ်တမ်းများသို့ လင့်ခ်ပေးထားသည်။

trust.copy.thisregisterhasnosignedrecordsforawindowsre = windows ထုတ်ဝေမှုအတွက် လက်မှတ်ထိုးထားသည့် မှတ်တမ်း ဤစာရင်းတွင် မရှိပါ။ ယင်းက ဤစာရင်းတွင် ထုတ်ပြန်ထားသည်နှင့်သာ သက်ဆိုင်ပြီး windows တွင် solstone သုံး၍ ရမရကို မဖော်ပြပါ။ မှတ်တမ်း သုညဟူသည် မှတ်တမ်းတင်စရာ မရှိဟု မဆိုလိုပါ။ မှတ်တမ်း မတင်ရသေးဟု ဆိုလိုသည်။

trust.copy.thisregisterholdsav2releaserecordofproductv1 = ဤစာရင်းတွင် { $issued_at } တွင် လက်မှတ်ထိုးခဲ့သည့် { $product } { $version } ဆိုင်ရာ v2 ထုတ်ဝေမှု မှတ်တမ်း ရှိသည်။

trust.copy.thisregisterholdsav2releaserecordofproductv2 = ဤစာရင်းတွင် { $issued_at } တွင် လက်မှတ်ထိုးခဲ့သည့် { $product } { $version } ဆိုင်ရာ v2 ထုတ်ဝေမှု မှတ်တမ်း ရှိသည်။ { $product } ဆိုင်ရာ v1 သမိုင်းမှတ်တမ်းက အောက်တွင် မူလအတိုင်း ရှိနေပြီး v1 ကီးနှင့် စစ်ဆေးအတည်ပြုနိုင်ဆဲ ဖြစ်သည်။

trust.copy.thisregisterholdscountsignedrecordforsolstone = { $count ->
    *[other] ဤစာရင်းတွင် solstone ဆိုင်ရာ linux ထုတ်ဝေမှုများအတွက် လက်မှတ်ထိုးထားသည့် မှတ်တမ်း { $count } ခု ရှိပြီး နောက်ဆုံးမှာ ဗားရှင်း { $version } ({ $date } တွင် ထုတ်ပြန်) ဖြစ်သည်။
}

trust.copy.thisregisterholdsnosignedrecordsforsolstones = ဤစာရင်းတွင် solstone ဆိုင်ရာ windows ထုတ်ဝေမှုအတွက် လက်မှတ်ထိုးထားသည့် မှတ်တမ်း မရှိပါ။

trust.copy.trustsolstoneappiswheresolpbcexplainsinplai = trust.solstone.app တွင် sol pbc သည် မိမိ၏ ဆော့ဖ်ဝဲအကြောင်း ထုတ်ပြန်ထားသည်များကို ရိုးရှင်းသောစကားဖြင့် ရှင်းပြထားသည်။ အမှန်တကယ် လက်မှတ်ထိုးထားသည့် မှတ်တမ်းများသည် transparency.solstone.app တွင် ရှိသည်။ ဤဆိုက်တွင် ထိုမှတ်တမ်းများကို ရှင်းပြပြီး မူရင်းသို့ လင့်ခ်ပေးထားသည်။ ဤနေရာတွင် ဖော်ပြထားသည့် တစ်စုံတစ်ခုသည် transparency.solstone.app ရှိ မှတ်တမ်းနှင့် ကွဲလွဲလျှင် ထိုမှတ်တမ်းကို အတည်ယူပါ။

trust.copy.v1chainclosedatversionnov2recordinthisregi = v1 ကွင်းဆက် { $version } တွင် ပိတ်ပြီး · ဤစာရင်းတွင် v2 မှတ်တမ်း မရှိ

trust.copy.v1chainclosedatversionv2registernotchecked = v1 ကွင်းဆက် { $version } တွင် ပိတ်ပြီး · v2 စာရင်းကို မစစ်ရသေး

trust.copy.v1onlynonewsignatures = v1 သာရှိ၊ လက်မှတ်အသစ် မရှိ

trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe = v2 မှတ်တမ်းများကို verify-v2 ဖြင့် စစ်ဆေးနိုင်ပြီး ၎င်းသည် မှတ်ပုံတင်စာရင်း တစ်ခုလုံးကို sol pbc ဆိုင်ရာ v2 လက်မှတ်ထိုး အခြေခံအထောက်အထားမှ တွယ်ထားသည့် မိတ္တူနှင့် တိုက်စစ်သည်။ စစ်ဆေးမှု အောင်မြင်လျှင် သင် ရယူခဲ့သည့် စာရင်းသည် တွယ်ထားသည့် အခြေခံအထောက်အထားက ခွင့်ပြုသော ကီးများဖြင့် လက်မှတ်ထိုးထားသည်နှင့် ကိုက်ညီကြောင်း၊ မှတ်တမ်းတစ်ခုစီ၏ ဘိုက်များသည် လက်မှတ်ထိုးထားသည့် ဖော်ပြချက်နှင့် ကိုက်ညီကြောင်းနှင့် စစ်ဆေးချိန်တွင် sol pbc ၏ လက်မှတ်ထိုး အကျုံးဝင်ကာလများ မကျော်လွန်သေးကြောင်း သိနိုင်သည်။ မှတ်တမ်းတစ်ခုချင်းစီ၏ ကိုယ်ပိုင်လက်မှတ်ကိုမူ မဖွင့်စစ်ပါ။ ထိုအပိုင်းသည် အောက်ရှိ နည်းလမ်း 3 ဖြစ်သည်။ သင် တွယ်ထားသည့် အခြေခံအထောက်အထားသည် မှန်ကန်သော မိတ္တူ ဟုတ်မဟုတ်ကိုလည်း မဖော်ပြပါ။ ယင်းကို ကီးများ စာမျက်နှာတွင် စာရင်းပြထားသည့် သက်သေမှတ်တမ်း စာကြောင်းများနှင့် ကိုယ်တိုင် တိုက်ဆိုင်စစ်ဆေးပါ။ ထို့ပြင် ဤစစ်ဆေးမှုသည် မှတ်ပုံတင်စာရင်းနှင့်သာ သက်ဆိုင်ပြီး မှတ်တမ်းများတွင် အမည်ဖော်ပြထားသည့် ဆော့ဖ်ဝဲနှင့် မသက်ဆိုင်ပါ။

trust.copy.verifyreleasechecksonev2recorditwalksfromyo = verify-release သည် v2 မှတ်တမ်း တစ်ခုကို စစ်ဆေးသည်။ တွယ်ထားသည့် အခြေခံအထောက်အထားမှ မှတ်ပုံတင်စာရင်းကို ဖြတ်၍ မှတ်တမ်းသို့ ရောက်အောင် ဆက်စပ်စစ်ဆေးသည်။ စာရင်းက ခွင့်ပြုထားသည့် လက်မှတ်ထိုးကီးများနှင့် ထိုမှတ်တမ်း၏ ကိုယ်ပိုင်လက်မှတ်ကို စစ်သည်။ ထို့နောက် မှတ်တမ်းတွင် ဖော်ပြထားသည့် ဖိုင်တိုင်းကို မှတ်တမ်းပါ url မှ ရယူပြီး ရရှိသည့် ဘိုက်များကို မှတ်တမ်းတင်ထားသည့် အလျားနှင့် sha256 တို့နှင့် တိုက်စစ်သည်။ စစ်ဆေးအောင်မြင်လျှင် ထိုအချိန်က ရရှိသည့် ဖိုင်များသည် ထိုထုတ်ဝေမှုအဖြစ် sol pbc မှတ်တမ်းတင်ထားသည့် ဘိုက်များ ဖြစ်ကြောင်း သိနိုင်သည်။ ဆော့ဖ်ဝဲ လုံခြုံခြင်း ရှိမရှိ၊ ရှိပြီးသား ဘီလ်ဒ်နှင့် ဤဘိုက်များ တူညီခြင်း ရှိမရှိကိုမူ မဖော်ပြပါ။ မိမိ၏ မိတ္တူ sha256 ကို မှတ်တမ်းပါ တန်ဖိုးနှင့် ကိုယ်တိုင် တိုက်စစ်ပါ။

trust.copy.wecouldntcompletethecheckusuallyanetworkora = စစ်ဆေးမှု မပြီးမြောက်ခဲ့ပါ။ အများအားဖြင့် ကွန်ရက် သို့မဟုတ် ဤဘက်က ဝန်ဆောင်မှုရရှိနိုင်မှု ပြဿနာကြောင့် ဖြစ်သည်။ စစ်ဆေးမှု မအောင်မြင်ခြင်းနှင့် သီးခြားဖြစ်ပြီး မှတ်တမ်း မှားနေကြောင်း သက်သေမဟုတ်ပါ။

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

trust.diag.operatordecision2026081218 = လည်ပတ်သူ၏ ဆုံးဖြတ်ချက်၊ 2026-08-12/18

trust.diag.operatordecision2026081218publicationisdelib = လည်ပတ်သူ၏ ဆုံးဖြတ်ချက်၊ 2026-08-12/18: ထုတ်ပြန်မှုကို ရည်ရွယ်ချက်ရှိရှိ ရပ်ထားသည်။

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
    *[other] အောက်တွင် အတိအကျ ညွှန်းထားသည့် လင့်ခ် { $count } ခု
}

trust.home.registerrow = { $state ->
    *[empty] ထုတ်ပြန်မှု ရပ်ထားသည် · ဤစာရင်းတွင် မှတ်တမ်းမရှိ
    [hasrecord] ထုတ်ပြန်မှု ရပ်ထားသည် · မှတ်တမ်းထဲရှိ နောက်ဆုံးထုတ်ဝေမှု { $version } ({ $date } တွင် ထုတ်ပြန်)
}

trust.home.verifylead = { $lead ->
    *[v1] မှတ်တမ်းတစ်ခုကို ကိုယ်တိုင် စစ်ဆေးပုံ
    [v2] ဤနေရာတွင် ရှိသည့်အရာများကို ကိုယ်တိုင် စစ်ဆေးပုံ
}

trust.keys.linklabel = { $label ->
    *[v1] အများသုံးကီး
    [v2] လက်မှတ်ထိုးကီးများ
}

trust.keys.namedasexpectedatbuildtime = ဘီလ်ဒ် တည်ဆောက်ချိန်က မျှော်လင့်စာရင်းတွင် ပါဝင်သည်

trust.keys.rootintro = { $key_count ->
    *[other] sol pbc ဆိုင်ရာ v2 လက်မှတ်ထိုး အခြေခံအထောက်အထား ဗားရှင်း { $root_version } ဖြစ်သည်။ ကီး ID { $key_count } ခုအနက် { $threshold } ခုက လက်မှတ်ထိုးရမည်။ နှစ်စဉ် သက်တမ်းတိုးပြီး ယခင်သက်သေမှတ်တမ်း စာကြောင်းတိုင်းကို ဆက်ဖော်ပြထားသည်။
}

trust.keys.thepinnedrootinthepublicverifierrepository = အများကြည့်နိုင်သည့် စစ်ဆေးကိရိယာ ကုဒ်သိုလှောင်ရာတွင် တွယ်ထားသည့် အခြေခံအထောက်အထား

trust.keys.thewitnesslogonsolpbcorg = solpbc.org ရှိ သက်သေမှတ်တမ်း

trust.page.aboutthisregister = ဤမှတ်ပုံတင်စာရင်းအကြောင်း

trust.page.aboutthisregistertrustsolstoneapp = ဤမှတ်ပုံတင်စာရင်းအကြောင်း — trust.solstone.app

trust.page.acceptedexit0 = { $tok }၊ ထွက်ကုဒ် 0

trust.page.acceptedreleaserecordexit0 = { $tok }၊ ထွက်ကုဒ် 0

trust.page.active = အသုံးပြုနေသည်

trust.page.algorithm = တွက်ချက်နည်း

trust.page.authorizationpolicy = လုပ်ပိုင်ခွင့် မူဝါဒ

trust.page.backtothesoftwareregister = ဆော့ဖ်ဝဲ မှတ်ပုံတင်စာရင်းသို့ ပြန်သွား

trust.page.breadcrumb = စာမျက်နှာလမ်းကြောင်း

trust.page.buildandverificationreportid = ဘီလ်ဒ်နှင့် စစ်ဆေးအတည်ပြုမှု အစီရင်ခံစာ၊ { $id }

trust.page.chainledgerderived = ကွင်းဆက် စာရင်းမှတ်တမ်း (ဆင့်ပွား)

trust.page.chainposition = ကွင်းဆက်အတွင်း နေရာ

trust.page.confidentialprocessingappliance = လျှို့ဝှက် စီမံလုပ်ဆောင်မှု စနစ်

trust.page.confidentialprocessingappliancerecord1630bf4pub = လျှို့ဝှက် စီမံလုပ်ဆောင်မှု စနစ် မှတ်တမ်း၊ 1630bf4 ထုတ်ပြန်ပြီး

trust.page.confidentialprocessingappliancerecord8bd8173pub = လျှို့ဝှက် စီမံလုပ်ဆောင်မှု စနစ် မှတ်တမ်း၊ 8bd8173 ထုတ်ပြန်ပြီး

trust.page.confidentialprocessingappliancerecord8e4291dpub = လျှို့ဝှက် စီမံလုပ်ဆောင်မှု စနစ် မှတ်တမ်း၊ 8e4291d ထုတ်ပြန်ပြီး

trust.page.confidentialprocessingappliancerecord9968c21pub = လျှို့ဝှက် စီမံလုပ်ဆောင်မှု စနစ် မှတ်တမ်း၊ 9968c21 ထုတ်ပြန်ပြီး

trust.page.confidentialprocessingwhitepaper = confidential processing in solstone: how your journal checks the service before it sends (လုံခြုံရေး နည်းပညာစာတမ်း၊ PDF)

trust.page.couldnotrunexit2 = မလုပ်ဆောင်နိုင်ပါ၊ ထွက်ကုဒ် 2

trust.page.curlorfetchfails = curl သို့မဟုတ် ဖိုင်ရယူမှု မအောင်မြင်ပါ

trust.page.degraded = ကန့်သတ်ထားသည်

trust.page.ed25519 = ed25519

trust.page.entrysha256 = ထည့်သွင်းချက်၏ sha256

trust.page.entrysignature = ထည့်သွင်းချက်၏ လက်မှတ်

trust.page.expectedrecordmissing = မျှော်လင့်ထားသော မှတ်တမ်း မရှိပါ

trust.page.fingerprint = ကီးလက်ဗွေ

trust.page.footer = စာမျက်နှာအောက်ခြေ

trust.page.freshnessassertion = လတ်ဆတ်မှု အတည်ပြုချက်

trust.page.fullpublickeytext = အများသုံးကီး စာသားအပြည့်

trust.page.godeeper = အသေးစိတ် လေ့လာရန်

trust.page.home = ပင်မ

trust.page.immutableentry = ပြောင်းလဲမရသည့် ထည့်သွင်းချက်

trust.page.issuedat = ထုတ်ပေးချိန်

trust.page.issuetime = ထုတ်ပေးသည့် အချိန်

trust.page.keys = ကီးများ

trust.page.keystrustsolstoneapp = ကီးများ — trust.solstone.app

trust.page.labelcount = { $label } (×{ $count })

trust.page.latestrecorded = မှတ်တမ်းထဲရှိ နောက်ဆုံး

trust.page.latestrecordedrelease = မှတ်တမ်းထဲရှိ နောက်ဆုံးထုတ်ဝေမှု

trust.page.linux = linux

trust.page.mac = mac

trust.page.mainnavigation = ပင်မ လမ်းညွှန်

trust.page.minisignsignatureovertheentry = ထည့်သွင်းချက်အတွက် minisign လက်မှတ်

trust.page.minisignsignatureoverthepointer = ညွှန်းချက်အတွက် minisign လက်မှတ်

trust.page.missingsubject = စစ်ဆေးသည့်အရာ မရှိပါ

trust.page.mutablelatestpointer = ပြောင်းလဲနိုင်သည့် နောက်ဆုံး ညွှန်းချက်

trust.page.namesand = { $items }

trust.page.namesitem = { $head }၊ { $tail }

trust.page.namespair = { $first } နှင့် { $last }

trust.page.nativeproofreceipts = စက်စနစ်သုံး စစ်ဆေးအထောက်အထားများ

trust.page.noevidenceobjectatname = { $name } တွင် အထောက်အထားအရာ မရှိပါ

trust.page.nopublishdate = ထုတ်ပြန်ရက် မရှိ

trust.page.norecord = မှတ်တမ်း မရှိ

trust.page.norecordatthisversion = ဤဗားရှင်းအတွက် မှတ်တမ်းမရှိ

trust.page.norecordatthisversiontrustsolstoneapp = ဤဗားရှင်းအတွက် မှတ်တမ်းမရှိ — trust.solstone.app

trust.page.norecordsinthisregister = ဤမှတ်ပုံတင်စာရင်းတွင် မှတ်တမ်းမရှိ

trust.page.norecordwasconstructedforthisproduct = ဤထုတ်ကုန်အတွက် မှတ်တမ်း မတည်ဆောက်ခဲ့ပါ

trust.page.notarawlink = မူရင်းလင့်ခ် မဟုတ်ပါ

trust.page.notcheckedbecausethetipentryitselfcouldnotb = နောက်ဆုံးထည့်သွင်းချက် ကိုယ်တိုင်ကိုပင် မတည်ဆောက်နိုင်ခဲ့သဖြင့် မစစ်ဆေးခဲ့ပါ

trust.page.notfoundtrustsolstoneapp = ရှာမတွေ့ပါ — trust.solstone.app

trust.page.outcome = ရလဒ်

trust.page.pinnedroot = တွယ်ထားသည့် အခြေခံအထောက်အထား

trust.page.pointersignature = ညွှန်းချက် လက်မှတ်

trust.page.policysha256 = မူဝါဒ၏ sha256

trust.page.product = ထုတ်ကုန်

trust.page.products = ထုတ်ကုန်များ

trust.page.producttrustsolstoneapp = { $product } — { $tok }

trust.page.productversiontrustsolstoneapp = { $product } { $version } — { $tok }

trust.page.rawevidence = မူရင်း အထောက်အထား

trust.page.rawkeyfile = မူရင်း ကီးဖိုင်

trust.page.rawrootfile = မူရင်း အခြေခံအထောက်အထားဖိုင်

trust.page.readingtheresult = ရလဒ် ဖတ်ပုံ

trust.page.record = မှတ်တမ်း

trust.page.recordedbytes = မှတ်တမ်းတင်ထားသည့် ဘိုက်များ

trust.page.recordproduct = မှတ်တမ်းပါ ထုတ်ကုန်

trust.page.rejectedexit11 = { $tok }၊ ထွက်ကုဒ် 1

trust.page.rejectedexit12 = { $tok }၊ ထွက်ကုဒ် 1

trust.page.releasemanifests = ထုတ်ဝေမှု ဖိုင်စာရင်းများ

trust.page.releaserecord = ထုတ်ဝေမှု မှတ်တမ်း

trust.page.retired = ရပ်နားထားသည်

trust.page.rootfilesha256 = အခြေခံအထောက်အထားဖိုင်၏ sha256

trust.page.rootkeyids = အခြေခံအထောက်အထား၏ ကီး ID များ

trust.page.rootversion = အခြေခံအထောက်အထား ဗားရှင်း

trust.page.seqseqgenesis = { $tok } { $seq } ကွင်းဆက်အစ

trust.page.seqseqpreviousversion = { $tok } { $seq } ရှေ့ဗားရှင်း { $version }

trust.page.sha256digestlengthbytes = { $length ->
    *[other] { $tok } { $digest } · { $length } ဘိုက်
}

trust.page.signaturefailstoverify = လက်မှတ် စစ်ဆေးမအောင်မြင်ပါ

trust.page.signatureverifies = လက်မှတ် စစ်ဆေးအောင်မြင်သည်

trust.page.signedledgerentry = လက်မှတ်ထိုး စာရင်းမှတ်တမ်း ထည့်သွင်းချက်

trust.page.signedpointer = လက်မှတ်ထိုး ညွှန်းချက်

trust.page.signedrecorddsseenvelopeinside = လက်မှတ်ထိုး မှတ်တမ်း (အတွင်းတွင် DSSE အိတ် ပါသည်)

trust.page.signerkeyids = လက်မှတ်ထိုးသူ ကီး ID များ

trust.page.signingkey = လက်မှတ်ထိုးကီး

trust.page.signingkeyset = လက်မှတ်ထိုးကီး အစု

trust.page.signingthreshold = လက်မှတ် အနည်းဆုံးလိုအပ်ချက်

trust.page.skiptocontent = အကြောင်းအရာသို့ သွားရန်

trust.page.software = ဆော့ဖ်ဝဲ

trust.page.softwarepublicationregistersummary = ဆော့ဖ်ဝဲ ထုတ်ပြန်မှု မှတ်ပုံတင်စာရင်း အနှစ်ချုပ်

trust.page.softwareregister = ဆော့ဖ်ဝဲ မှတ်ပုံတင်စာရင်း

trust.page.softwaretrustsolstoneapp = ဆော့ဖ်ဝဲ — trust.solstone.app

trust.page.state = { $state }

trust.page.status = အခြေအနေ

trust.page.subject = စစ်ဆေးသည့်အရာ

trust.page.targetpath = ပစ်မှတ်လမ်းကြောင်း

trust.page.targetsha256 = ပစ်မှတ်၏ sha256

trust.page.technicalfields = နည်းပညာဆိုင်ရာ အကွက်များ

trust.page.thecommand = ကွန်မန်း

trust.page.thederivedchainledger = ဆင့်ပွား ကွင်းဆက် စာရင်းမှတ်တမ်း

trust.page.thejournalsrecords = ဂျာနယ်၏ မှတ်တမ်းများ

trust.page.theregisterataglance = မှတ်ပုံတင်စာရင်း အကျဉ်းချုပ်

trust.page.thesoftwareregister = ဆော့ဖ်ဝဲ မှတ်ပုံတင်စာရင်း

trust.page.thisisnotastatementaboutanyrecordtherawevi = ဤအချက်က မှတ်တမ်းတစ်ခုခုအကြောင်း မဖော်ပြပါ။ မူရင်းအထောက်အထားက transparency.solstone.app တွင် ရှိဆဲ ဖြစ်သည်။

trust.page.thisportalcannotpresentcollidingrecords = တန်ဖိုးထပ်နေသည့် မှတ်တမ်းများကို ဤဆိုက်တွင် မပြနိုင်ပါ

trust.page.thisportalcannotpresentcollidingrecordstrusts = တန်ဖိုးထပ်နေသည့် မှတ်တမ်းများကို ဤဆိုက်တွင် မပြနိုင်ပါ — trust.solstone.app

trust.page.thisportalcannotpresenttheregisterrightnow = ဤဆိုက်တွင် မှတ်ပုံတင်စာရင်းကို ယခု မပြနိုင်ပါ

trust.page.thisrecordcouldnotbeconstructednofieldsfrom = ဤမှတ်တမ်းကို မတည်ဆောက်နိုင်ခဲ့ပါ။ မအောင်မြင်ခဲ့သည့် အဓိကဒေတာမှ အကွက်များကို မပြပါ။

trust.page.thresholdofkeycount = { $key_count } ခုအနက် { $threshold } ခု

trust.page.timestamprole = ရက်စွဲနှင့် အချိန် အခန်းကဏ္ဍ

trust.page.trustportalhome = ယုံကြည်မှုစာမျက်နှာ ပင်မ

trust.page.trustsolstoneapp = trust.solstone.app

trust.page.tworecordsresolvedtothesamerouteleftleftver = { $left } { $left_version } နှင့် { $right } { $right_version } မှတ်တမ်းနှစ်ခုက တူညီသည့် လမ်းကြောင်းကို ညွှန်းနေသည်။ နှစ်ခုစလုံးကို မပြပါ။

trust.page.unavailable = မရနိုင်ပါ

trust.page.unavailablereason = မရနိုင်ပါ { $reason }

trust.page.unavailabletrustsolstoneapp = မရနိုင်ပါ — trust.solstone.app

trust.page.v1tiptofirstv2record = v1 ကွင်းဆက်အဆုံးမှ ပထမဆုံး v2 မှတ်တမ်းသို့

trust.page.valid = အကျုံးဝင်သည်

trust.page.verify = စစ်ဆေးအတည်ပြု

trust.page.verifyarecordyourself = မှတ်တမ်းတစ်ခုကို ကိုယ်တိုင် စစ်ဆေးအတည်ပြုပါ

trust.page.verifythisrecordyourself = ဤမှတ်တမ်းကို ကိုယ်တိုင် စစ်ဆေးအတည်ပြုပါ

trust.page.verifytrustsolstoneapp = စစ်ဆေးအတည်ပြု — trust.solstone.app

trust.page.verifywhatishereyourself = ဤနေရာတွင် ရှိသည့်အရာများကို ကိုယ်တိုင် စစ်ဆေးအတည်ပြုပါ

trust.page.versionversion = ဗားရှင်း { $version }

trust.page.viewproduct = { $product } ကို ကြည့်

trust.page.wedonthaveapageatthataddress = ထိုလိပ်စာတွင် စာမျက်နှာ မရှိပါ။

trust.page.whatitmeans = မည်သည့်အရာကို ဆိုလိုသနည်း

trust.page.whatthisdoesnotprove = သက်သေမပြသည့် အချက်များ

trust.page.whatthisproves = သက်သေပြသည့် အချက်များ

trust.page.whycoverageisstatednotimplied = အကျုံးဝင်သည့် အပိုင်းကို တိတိကျကျ ဖော်ပြရသည့် အကြောင်း

trust.page.windows = windows

trust.picker.browser = ဘရောက်ဇာ ဘာသာစကား

trust.picker.current = ဘာသာစကား: { $language }

trust.picker.label = ဘာသာစကား

trust.product.recordunavailable = { $version } အတွက် မှတ်တမ်းကို စစ်ဆေး၍ မရခဲ့ပါ ({ $reason })။ ထို့ကြောင့် ၎င်းက ဖော်ပြထားသည်များကို ဤနေရာတွင် မပြပါ။

trust.product.summaryempty = ဤစာရင်းတွင် { $product } အတွက် လက်မှတ်ထိုးထားသည့် မှတ်တမ်း မရှိပါ။

trust.product.summaryfailed = ဤစာရင်းမှ { $product } အတွက် မှတ်တမ်း မတည်ဆောက်နိုင်ခဲ့ပါ။

trust.product.summaryjournalcount = { $count ->
    *[other] ဤစာရင်းတွင် solstone ဂျာနယ် ထုတ်ဝေမှုများအတွက် လက်မှတ်ထိုးထားသည့် မှတ်တမ်း { $count } ခု ရှိပြီး နောက်ဆုံးမှာ ဗားရှင်း { $version } ({ $date } တွင် ထုတ်ပြန်) ဖြစ်သည်။
}

trust.product.summarynov1v2unchecked = { $product } အတွက် v1 မှတ်တမ်း မဖော်ပြထားပါ။ v2 မှတ်ပုံတင်စာရင်းကို စစ်ဆေး၍ မရခဲ့ပါ။

trust.product.summarynovalidv2 = { $product } အတွက် v1 မှတ်တမ်း မဖော်ပြထားပါ။ အောက်ပါ v2 ထည့်သွင်းချက်များကို ကြည့်ပါ။

trust.product.summarytipfailed = ဤစာရင်းမှ { $product } အတွက် နောက်ဆုံးမှတ်တမ်းကို မတည်ဆောက်နိုင်ခဲ့ပါ။

trust.product.summarytipinvalid = ဤစာမျက်နှာ တည်ဆောက်ချိန်တွင် { $product } ({ $version }) အတွက် မှတ်တမ်းသည် စစ်ဆေးအတည်ပြုမှု မအောင်မြင်ခဲ့ပါ။ အကြောင်းရင်းကို အောက်ပါ စစ်ဆေးအတည်ပြုမှုတွင် ကြည့်ပါ။

trust.product.summarytipunavailable = ဤစာမျက်နှာ တည်ဆောက်ချိန်တွင် { $product } ({ $version }) အတွက် မှတ်တမ်းကို စစ်ဆေး၍ မရခဲ့ပါ။ အကြောင်းရင်းကို အောက်ပါ စစ်ဆေးအတည်ပြုမှုတွင် ကြည့်ပါ။

trust.product.summaryv1failed = ဤစာရင်းမှ { $product } အတွက် v1 မှတ်တမ်းတစ်ခု မတည်ဆောက်နိုင်ခဲ့ပါ။

trust.product.versionsummaryfresh = { $published_utc } တွင် ထုတ်ပြန်ခဲ့သည့် { $product } { $version } ၏ လက်မှတ်ထိုးမှတ်တမ်း ဖြစ်သည်။ ထုတ်ကုန်၏ သီးခြား လက်မှတ်ထိုးထားသည့် လတ်ဆတ်မှု ညွှန်းချက်က { $valid_until } အထိ အကျုံးဝင်သည်။ ဤစာမျက်နှာ တည်ဆောက်ချိန်တွင် မှတ်တမ်းနှင့် ၎င်း၏ လက်မှတ်ကို စစ်ဆေးအတည်ပြုပြီး ဖြစ်သည်။

trust.product.versionsummaryinvalid = ဤစာမျက်နှာ တည်ဆောက်ချိန်တွင် { $product } { $version } အတွက် ဤထည့်သွင်းချက်သည် စစ်ဆေးအတည်ပြုမှု မအောင်မြင်ခဲ့ပါ။ အကြောင်းရင်းကို အောက်ပါ စစ်ဆေးအတည်ပြုမှုတွင် ကြည့်ပါ။

trust.product.versionsummaryunavailable = ဤစာမျက်နှာ တည်ဆောက်ချိန်တွင် { $product } { $version } အတွက် ဤထည့်သွင်းချက်ကို စစ်ဆေး၍ မရခဲ့ပါ။ အကြောင်းရင်းကို အောက်ပါ စစ်ဆေးအတည်ပြုမှုတွင် ကြည့်ပါ။

trust.software.journalplatforms = ဂျာနယ်၏ နောက်ဆုံးမှတ်တမ်း { $version } က { $platforms } အတွက် ဖိုင်အမည်များကို ဖော်ပြသည်။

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

trust.vocab.afiledidnotmatchitssigneddescription = ဖိုင်တစ်ခုက လက်မှတ်ထိုးထားသည့် ဖော်ပြချက်နှင့် မကိုက်ညီပါ။

trust.vocab.afiledidnotparse = ဖိုင်တစ်ခုကို ခွဲခြမ်းဖတ်ရှုမရပါ။

trust.vocab.anolderversionwasservedthanonealreadyseen = မြင်ပြီးသား ဗားရှင်းထက် ပိုဟောင်းသည့် ဗားရှင်းကို ပေးပို့ခဲ့သည်။

trust.vocab.asignaturedidnotcheckout = လက်မှတ်တစ်ခု စစ်ဆေးမအောင်မြင်ပါ။

trust.vocab.asserteduntil = အတည်ပြုထားသည့် နောက်ဆုံးအချိန်

trust.vocab.av1objectdidnotmatchthemanifest = v1 အရာတစ်ခုက ဖိုင်စာရင်းနှင့် မကိုက်ညီပါ။

trust.vocab.couldnotbechecked = စစ်ဆေး၍ မရခဲ့ပါ

trust.vocab.didnotverify = စစ်ဆေးအတည်ပြုမှု မအောင်မြင်ပါ

trust.vocab.evidencefreshness = အထောက်အထား လတ်ဆတ်မှု

trust.vocab.expired = သက်တမ်းကုန်ပြီ

trust.vocab.fromanyreleasesrawevidencetabledownloadledger = ထုတ်ဝေမှုတစ်ခု၏ မူရင်းအထောက်အထား ဇယားမှ ledger-entry.json၊ ledger-entry.json.minisig နှင့် /keys/ တွင် အမည်ဖော်ပြထားသည့် တွယ်ထားသော ကီးဖိုင်ကို ဒေါင်းလုဒ်လုပ်ပါ။ ထို့နောက် အောက်ပါကွန်မန်းကို လုပ်ဆောင်ပါ:

trust.vocab.itssigningkeyismarkedcompromisedinthepolicy = ၎င်း၏ လက်မှတ်ထိုးကီးကို မလုံခြုံတော့ကြောင်း မူဝါဒတွင် မှတ်သားထားသည်။

trust.vocab.method1av1recordwithminisign = နည်းလမ်း 1၊ v1 မှတ်တမ်းကို minisign နှင့် စစ်ဆေးခြင်း

trust.vocab.method2thev2registerwithverifyv2 = နည်းလမ်း 2၊ v2 မှတ်ပုံတင်စာရင်းကို verify-v2 နှင့် စစ်ဆေးခြင်း

trust.vocab.method3onev2recordwithverifyrelease = နည်းလမ်း 3၊ v2 မှတ်တမ်းတစ်ခုကို verify-release နှင့် စစ်ဆေးခြင်း

trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren = { $cmd }{ $filename }{ $cmd2 }

trust.vocab.norecordyet = မှတ်တမ်း မရှိသေးပါ

trust.vocab.notattempted = မစမ်းရသေးပါ

trust.vocab.nottimebound = အချိန် အကန့်အသတ်မရှိ

trust.vocab.oneofitssignedvaliditywindowshadpassed = လက်မှတ်ထိုးထားသည့် အကျုံးဝင်ကာလတစ်ခု ကျော်လွန်ခဲ့သည်။

trust.vocab.partoftheregistercouldnotbefetchedorchecked = မှတ်ပုံတင်စာရင်း၏ တစ်စိတ်တစ်ပိုင်းကို ရယူ၍ သို့မဟုတ် စစ်ဆေး၍ မရခဲ့ပါ။

trust.vocab.paused = ခဏရပ်ထားသည်

trust.vocab.publication = ထုတ်ပြန်မှု

trust.vocab.rebuild = ပြန်တည်ဆောက်

trust.vocab.register = ▤ မှတ်ပုံတင်စာရင်း

trust.vocab.releasetimeline = ထုတ်ဝေမှု အချိန်စဉ်

trust.vocab.savetherawrootfilelinkedonkeysastufrootjs = /keys/ တွင် လင့်ခ်ပေးထားသည့် မူရင်း အခြေခံအထောက်အထားဖိုင်ကို tuf-root.json အဖြစ် ဘိုက်တစ်လုံးမျှ မပြောင်းဘဲ သိမ်းဆည်းပါ။ ထိုမိတ္တူသည် တွယ်ထားမည့် ဖိုင် ဖြစ်သည်။ အသုံးမပြုမီ သက်သေမှတ်တမ်းနှင့် တိုက်စစ်ပါ။ မိတ္တူ၏ signed.version နှင့် ကိုက်ညီသည့် sha256 စာကြောင်းကို ရှာပြီး ၎င်း၏ ဟက်ရှ်တန်ဖိုးကို မိတ္တူထဲရှိ ဘိုက်များ၏ sha256 နှင့် တိုက်စစ်ပါ။ မိတ္တူက root အခန်းကဏ္ဍအတွက် ဖော်ပြထားသည့် ကီး ID များကို ထိုစာကြောင်းအပေါ်ရှိ အနီးဆုံး ကီး ID စာကြောင်းနှင့် တိုက်စစ်ပါ။ ဗားရှင်း ပိုမြင့်သည့် စာကြောင်း မရှိကြောင်းလည်း စစ်ဆေးပါ။ သက်သေမှတ်တမ်းတွင် ယခင် ဗားရှင်းတိုင်း၏ စာကြောင်း ရှိပြီး တွယ်ထားသည့်ဖိုင်တွင် ဗားရှင်းတစ်ခုသာ ပါဝင်သည်။ ထို့နောက် အောက်ပါကွန်မန်းကို လုပ်ဆောင်ပါ:

trust.vocab.signaturedidnotverify = လက်မှတ် စစ်ဆေးမအောင်မြင်ပါ

trust.vocab.signed = ✓ လက်မှတ်ထိုးထားသည်

trust.vocab.signingkeys = လက်မှတ်ထိုးကီးများ

trust.vocab.solpbcsays = ◆ sol pbc ဖော်ပြချက်

trust.vocab.solstoneforlinux = linux အတွက် solstone

trust.vocab.solstoneformacos = macos အတွက် solstone

trust.vocab.solstonefortmux = tmux အတွက် solstone

trust.vocab.solstoneforwindows = windows အတွက် solstone

trust.vocab.solstonetransparencyverifyreleaseroottufrootj1 = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.solstonetransparencyverifyreleaseroottufrootj2 = { $cmd }{ $product }{ $cmd2 }{ $version }{ $cmd3 }{ $metadata }{ $cmd4 }{ $targets }

trust.vocab.solstonetransparencyverifyv2roottufrootjsonm = { $cmd }{ $metadata }{ $cmd2 }{ $targets }

trust.vocab.thecheckersownsavedstatedidnotreadback = စစ်ဆေးကိရိယာက သူသိမ်းထားသည့် အခြေအနေကို ပြန်ဖတ်မရပါ။

trust.vocab.thecheckreportedreason = စစ်ဆေးချက်က "{ $reason }" ဟု ဖော်ပြခဲ့သည်

trust.vocab.thejournal = ဂျာနယ်

trust.vocab.therecorddoesnotnamewhatitwaspublishedas = မည်သည့်အမည်ဖြင့် ထုတ်ပြန်ခဲ့ကြောင်း မှတ်တမ်းတွင် မဖော်ပြပါ။

trust.vocab.therootsrolesetupdidnotcheckout = အခြေခံအထောက်အထား၏ အခန်းကဏ္ဍ သတ်မှတ်ပုံကို စစ်ဆေး အတည်ပြုမရပါ။

trust.vocab.thesigningkeywasnotauthorizedforthisrecord = ဤမှတ်တမ်းအတွက် လက်မှတ်ထိုးကီးကို ခွင့်ပြုမထားပါ။

trust.vocab.thev1signingkey = v1 လက်မှတ်ထိုးကီး

trust.vocab.thev2signingroot = v2 လက်မှတ်ထိုး အခြေခံအထောက်အထား

trust.vocab.thewitnessloglinesforthisroot = ဤအခြေခံအထောက်အထားအတွက် သက်သေမှတ်တမ်း စာကြောင်းများ

trust.vocab.thisisthesignedrecordofproductversionpublish1 = { $published_utc } တွင် ထုတ်ပြန်ခဲ့သည့် { $product } { $version } ၏ လက်မှတ်ထိုးမှတ်တမ်း ဖြစ်သည်။ v1 ကွင်းဆက်၏ နောက်ဆုံးထည့်သွင်းချက် မဟုတ်သဖြင့် သီးခြား လတ်ဆတ်မှုကာလ မပါပါ။ ကွင်းဆက်၏ နောက်ဆုံးထည့်သွင်းချက်တွင်သာ ပါသည်။ လက်မှတ်က ထုတ်ပြန်ခဲ့သည့်အတိုင်း ရှိနေပြီး ယနေ့လည်း စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.vocab.thisisthesignedrecordofproductversionpublish2 = { $published_utc } တွင် ထုတ်ပြန်ခဲ့သည့် { $product } { $version } ၏ လက်မှတ်ထိုးမှတ်တမ်း ဖြစ်သည်။ အသစ်တစ်ခုနှင့် အစားထိုးခံထားရသည့် ဤကဲ့သို့ ထည့်သွင်းချက်များတွင် သီးခြား လတ်ဆတ်မှုကာလ မသတ်မှတ်ပါ။ ကွင်းဆက်၏ လက်ရှိအဆုံးတွင်သာ သီးခြား လက်မှတ်ထိုးထားသည့် လတ်ဆတ်မှု အတည်ပြုချက် ပါသည်။ ဤထည့်သွင်းချက်၏ လက်မှတ်သည် ထုတ်ပြန်ခဲ့သည့်အတိုင်း ရှိနေပြီး ယနေ့တိုင် သီးခြား စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.vocab.thisisthesignedrecordofproductversionpublish3 = { $published_utc } တွင် ထုတ်ပြန်ခဲ့သည့် { $product } { $version } ၏ လက်မှတ်ထိုးမှတ်တမ်း ဖြစ်သည်။ ယင်းက ကွင်းဆက်၏ လက်ရှိအဆုံး ဖြစ်သော်လည်း သီးခြား လက်မှတ်ထိုးထားသည့် လတ်ဆတ်မှု ညွှန်းချက်ကို စစ်ဆေးမရပါ ({ $reason })။ ဤရလဒ်က ထိုစစ်ဆေးမှုကိုသာ ဖော်ပြသည်။ ထည့်သွင်းချက်၏ လက်မှတ်က ထုတ်ပြန်ခဲ့သည့်အတိုင်း ရှိနေပြီး ယနေ့လည်း သီးခြား စစ်ဆေးအတည်ပြုနိုင်သည်။

trust.vocab.thispageshowsonefactratherthanfourseparatea = ဤစာမျက်နှာက သီးခြားရှုထောင့် လေးခုအစား အချက်တစ်ခုကို ပြထားသည်။ မှတ်တမ်း မရှိသဖြင့် လတ်ဆတ်မှုကာလ မရှိသလို စစ်ဆေးရန် သို့မဟုတ် ပြန်တည်ဆောက်ရန်လည်း မရှိပါ။

trust.vocab.thisportalisforallofsolstonenotonlythejour = ဤဆိုက်က solstone တစ်ခုလုံးအတွက် ဖြစ်သည်။ ဂျာနယ်အတွက်သာ မဟုတ်ပါ။ ထုတ်ကုန်အတွက် sol pbc က ထုတ်ဝေမှုမှတ်တမ်း ထုတ်ပြန်သည့်အခါ ဤနေရာတွင် စာရင်းပြသည်။ စာရင်းဝင် ထုတ်ကုန်တစ်ခုအတွက် မှတ်တမ်းမရှိရင်လည်း ထိုအချက်ကို ပြသည်။

trust.vocab.v1record = v1 မှတ်တမ်း

trust.vocab.v1releasetimelineclosedchain = v1 ထုတ်ဝေမှု အချိန်စဉ် (ပိတ်ပြီး ကွင်းဆက်)

trust.vocab.v2record = v2 မှတ်တမ်း

trust.vocab.v2registernotchecked = v2 မှတ်ပုံတင်စာရင်းကို မစစ်ရသေး

trust.vocab.v2releaserecords = v2 ထုတ်ဝေမှု မှတ်တမ်းများ

trust.vocab.verification = စစ်ဆေးအတည်ပြုမှု

trust.vocab.verifier = ⟳ စစ်ဆေးကိရိယာ

trust.vocab.whattherecordsaysitproves = မှတ်တမ်းအရ သက်သေပြသည့် အချက်များ

trust.vocab.whatthev1recordsdonotprove = v1 မှတ်တမ်းများက သက်သေမပြသည့် အချက်များ

trust.vocab.whatthev1recordsprove = v1 မှတ်တမ်းများက သက်သေပြသည့် အချက်များ

trust.vocab.withthesamepinnedtufrootjsonnametherecordb = တွယ်ထားသည့် tuf-root.json ဖိုင်ကိုပင် သုံးပါ။ ပြထားသည့် အမည်အစား မှတ်တမ်း၏ software/PRODUCT/VERSION လမ်းကြောင်းထဲတွင် ပါဝင်သည့် ထုတ်ကုန် ID နှင့် ဗားရှင်းကို သုံး၍ မှတ်တမ်းကို သတ်မှတ်ပါ။ ထို့နောက် အောက်ပါကွန်မန်းကို လုပ်ဆောင်ပါ:

trust.diag.pointerdoesnotmatchtipdetail = the pointer does not name this release: { $detail }

trust.whitepapers.title = နည်းပညာစာတမ်းများ — trust.solstone.app

trust.whitepapers.heading = နည်းပညာစာတမ်းများ

trust.whitepapers.papertitle = confidential processing in solstone: how your journal checks the service before it sends

trust.whitepapers.lead = ဝန်ဆောင်မှု ပြောင်းလဲသည့်အခါ ဤစာတမ်းကို အပ်ဒိတ်လုပ်သည်။ ဗားရှင်းဟောင်းများကို ထုတ်ပြန်ခဲ့သည့်အတိုင်း ဤနေရာတွင် ဆက်ထားသဖြင့် ကိုးကားချက်တွင် ဖော်ပြထားသည့် ဗားရှင်းကို ဆက်ဖတ်နိုင်သည်။ ဗားရှင်းဟောင်းတစ်ခုစီသည် ၎င်း၏ ရက်စွဲတွင် ရှိခဲ့သည့် ဝန်ဆောင်မှုကို ဖော်ပြထားပြီး ပါရှိသည့် အချက်အချို့မှာ ယခု မမှန်တော့ပါ။

trust.whitepapers.readcurrent = လက်ရှိဗားရှင်းကို ဖတ်ရန် (ဗားရှင်း { $version }၊ PDF)

trust.whitepapers.columnversion = ဗားရှင်း

trust.whitepapers.columndescribes = ဖော်ပြသည့် ဝန်ဆောင်မှုအခြေအနေ ရက်စွဲ

trust.whitepapers.columnpublished = ထုတ်ပြန်သည့် ရက်စွဲ

trust.whitepapers.columnsha256 = SHA-256

trust.whitepapers.currentversion = { $version } (လက်ရှိ)

trust.whitepapers.footnote = ဗားရှင်း { $version } သည် အများပြည်သူသို့ ပထမဆုံး ထုတ်ပြန်ခဲ့သည့် ဗားရှင်းဖြစ်သည်။ မိတ္တူတစ်ခုကို စစ်ဆေးရန် ၎င်း၏ SHA-256 ကို ဤနေရာရှိ SHA-256 နှင့် နှိုင်းယှဉ်ပါ။

trust.whitepapers.homelink = ဤစာတမ်း၏ အများပြည်သူသို့ ထုတ်ပြန်ထားသည့် ဗားရှင်းအားလုံး
