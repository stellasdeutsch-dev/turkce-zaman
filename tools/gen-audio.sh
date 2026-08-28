#!/bin/bash
# ---------------------------------------------------------------
#  Озвучка для сайта «Два настоящих: -iyor против -ar/-er»
#
#  Турецкий  — голос Yelda (tr_TR)
#  Русский   — голос Milena (ru_RU)
#
#  Запуск:  bash tools/gen-audio.sh
#
#  Хочешь свой голос вместо системного — запиши mp3 с тем же
#  именем файла и положи в ту же папку. Код сайта сначала ищет
#  файл и только потом включает синтез речи браузера.
# ---------------------------------------------------------------
set -e
cd "$(dirname "$0")/.."
mkdir -p audio/tr audio/ru
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT

mk () {   # mk <папка> <голос> <slug> <текст>
  say -v "$2" -o "$TMP/x.aiff" "$4"
  ffmpeg -y -loglevel error -i "$TMP/x.aiff" -codec:a libmp3lame -b:a 64k -ac 1 "audio/$1/$3.mp3"
  printf '  %-22s %s\n' "$3" "$4"
}
tr_ () { mk tr Yelda "$1" "$2"; }
ru_ () { mk ru Milena "$1" "$2"; }

echo "▸ Слайдер: сейчас ⇄ вообще"
tr_ now-ic     "içiyorum";    tr_ wide-ic     "içerim"
tr_ now-yaz    "yazıyorum";   tr_ wide-yaz    "yazarım"
tr_ now-gel    "geliyorum";   tr_ wide-gel    "gelirim"
tr_ now-calis  "çalışıyorum"; tr_ wide-calis  "çalışırım"
tr_ now-uyu    "uyuyorum";    tr_ wide-uyu    "uyurum"
tr_ now-sev    "seviyorum";   tr_ wide-sev    "severim"

echo "▸ Машина аориста"
tr_ ao-yaz     "yazar";      tr_ ao-ic      "içer"
tr_ ao-bak     "bakar";      tr_ ao-kos     "koşar"
tr_ ao-ac      "açar";       tr_ ao-gec     "geçer"
tr_ ao-bekle   "bekler";     tr_ ao-anla    "anlar"
tr_ ao-uyu     "uyur";       tr_ ao-de      "der"
tr_ ao-calis   "çalışır";    tr_ ao-konus   "konuşur"
tr_ ao-otur    "oturur";     tr_ ao-ogren   "öğrenir"
tr_ ao-getir   "getirir";    tr_ ao-dusun   "düşünür"

echo "▸ Тринадцать предателей"
tr_ ex-al  "alır";  tr_ ex-bil "bilir"; tr_ ex-bul "bulur"
tr_ ex-dur "durur"; tr_ ex-gel "gelir"; tr_ ex-gor "görür"
tr_ ex-kal "kalır"; tr_ ex-ol  "olur";  tr_ ex-olmek "ölür"
tr_ ex-san "sanır"; tr_ ex-var "varır"; tr_ ex-ver "verir"
tr_ ex-vur "vurur"

echo "▸ Спряжение: içmek"
tr_ c-w-1s "içerim";      tr_ c-w-2s "içersin";    tr_ c-w-3s "içer"
tr_ c-w-1p "içeriz";      tr_ c-w-2p "içersiniz";  tr_ c-w-3p "içerler"
tr_ c-n-1s "içiyorum";    tr_ c-n-2s "içiyorsun";  tr_ c-n-3s "içiyor"
tr_ c-n-1p "içiyoruz";    tr_ c-n-2p "içiyorsunuz";tr_ c-n-3p "içiyorlar"

echo "▸ Отрицание аориста"
tr_ neg-1s "içmem";       tr_ neg-2s "içmezsin";   tr_ neg-3s "içmez"
tr_ neg-1p "içmeyiz";     tr_ neg-2p "içmezsiniz"; tr_ neg-3p "içmezler"
tr_ neg-gel-1s "gelmem";  tr_ neg-gel-3s "gelmez"
tr_ negnow-1s "içmiyorum";tr_ negnow-3s "içmiyor"

echo "▸ Фразы"
tr_ ph-ne-icersiniz  "Ne içersiniz?"
tr_ ph-su-iciyorum   "Su içiyorum."
tr_ ph-cay-alir      "Bir çay alır mısınız?"
tr_ ph-yardim        "Yardım eder misin?"
tr_ ph-yarin         "Yarın gelirim."
tr_ ph-kaynar        "Su yüz derecede kaynar."
tr_ ph-doner         "Dünya Güneş'in etrafında döner."
tr_ ph-seviyorum     "Seni seviyorum."
tr_ ph-severim       "Seni severim."
tr_ ph-anliyorum     "Anlıyorum."
tr_ ph-anlarim       "Anlarım."
tr_ ph-cay-iciyorum  "Ben çay içiyorum."
tr_ ph-cay-icerim    "Ben çay içerim."
tr_ ph-sigara        "Sigara içmem."
tr_ ph-et-yemem      "Et yemem."
tr_ ph-kapaniyor     "Dükkân saat sekizde kapanır."
tr_ ph-simdi         "Şimdi ne yapıyorsun?"
tr_ ph-genelde       "Genelde ne yaparsın?"
tr_ ph-final         "Bir an var. Bir de hayat."

echo "▸ Русский (Milena)"

ru_ n-intro "Кафе в Анталье. Официант подходит и спрашивает: не ичерсиниз. Я слышу знакомый корень ич. Пить. Радуюсь как ребёнок и отвечаю: су ичиёрум. Я пью воду. Официант смотрит на стол. На столе ничего нет. Он вежливо переспрашивает. Потому что он не спрашивал, что я пью прямо сейчас. Он спрашивал, что я вообще буду пить. Это два разных вопроса и два разных времени."

ru_ n-kamera "Первое время это камера. Ыёр. Она снимает то, что происходит в кадре прямо сейчас. Бен чай ичиёрум. Я пью чай. У меня в руке стакан, из него идёт пар. Камера не умеет снимать привычки. Она снимает момент. Одну секунду из жизни."

ru_ n-pasport "Второе время называется гениш заман. Дословно широкое время. И название честное: оно шире, чем время. Бен чай ичерим это не я сейчас пью. Это я чайный человек. Я вообще пью чай, пил и буду пить. Это не про момент. Это про то, кто ты."

ru_ n-mashina "Теперь как выбрать окончание. Корень кончается на гласную, лепишь просто эр. Бекле становится беклер. Корень односложный и на согласную, берёшь широкую: яз становится язар, ич становится ичер. Корень длинный, из двух слогов и больше, берёшь узкую: чалыш становится чалышыр. Всё. Три ветки."

ru_ n-predateli "И есть тринадцать глаголов, которые односложные, но ведут себя как длинные. Алыр, билир, булур, дурур, гелир, гёрюр, калыр, олур, ёлюр, саныр, варыр, верир, вурур. Это единственный список в теме, который надо выучить наизусть. Тринадцать штук. Один вечер."

ru_ n-otricanie "А теперь злая ловушка. Отрицание широкого времени. Ты ждёшь мез во всех лицах. Ичмезсин, ичмез, ичмезсиниз, ичмезлер. Но в первом лице з пропадает. Не ичмезим, а ичмем. Не ичмезиз, а ичмейиз. Я и мы теряют з. Больше никто."

ru_ n-gde "Широкое время живёт не только в привычках. Оно живёт в вежливости. Бир чай алыр мысыныз. Не хотите ли чаю. Оно живёт в обещаниях. Ярын гелирим. Завтра приду. И оно живёт в фактах, которые не меняются. Су юз дереджеде кайнар. Вода кипит при ста градусах."

ru_ n-lovushka "И последнее. Сени севиёрум это я тебя люблю, прямо сейчас, всерьёз. Сени северим это я к тебе хорошо отношусь. Ты мне в принципе нравишься. Слова почти одинаковые. Одно окончание. А разница между признанием и вежливостью."

ru_ n-final "Ыёр это кадр. Что происходит сейчас. Ар и эр это паспорт. Кто ты вообще. Гласная корня, длина корня, тринадцать предателей. И в отрицании первое лицо теряет з. Всё."

echo "✔ Готово: $(ls audio/tr | wc -l | tr -d ' ') турецких, $(ls audio/ru | wc -l | tr -d ' ') русских"
