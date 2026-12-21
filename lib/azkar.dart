import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;
import 'package:shared_preferences/shared_preferences.dart';

const Color azGreen = Color(0xFF064E3B);
const Color azGold = Color(0xFFEAC76A);
const Color azCream = Color(0xFFFFFBEE);

class Zikr {
  final String text;
  final int count;
  final String source;
  final int? surah;
  final int? verse;

  const Zikr(
    this.text,
    this.count,
    this.source, {
    this.surah,
    this.verse,
  });

  String get displayText {
    if (surah == null) return text;

    if (verse != null) {
      return '$text\n\n'
          '${quran.getVerse(
            surah!,
            verse!,
            verseEndSymbol: true,
          )}';
    }

    final verses = List.generate(
      quran.getVerseCount(surah!),
      (i) => quran.getVerse(
        surah!,
        i + 1,
        verseEndSymbol: true,
      ),
    ).join(' ');

    return '$text\n\n'
        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\n\n'
        '$verses';
  }
}

class AzkarGroup {
  final String name;
  final IconData icon;
  final List<Zikr> items;

  const AzkarGroup(
    this.name,
    this.icon,
    this.items,
  );
}

const Zikr ayatKursi = Zikr(
  'آية الكرسي',
  1,
  'سورة البقرة، الآية 255.',
  surah: 2,
  verse: 255,
);

const Zikr ikhlas = Zikr(
  'سورة الإخلاص',
  3,
  'رواه أبو داود والترمذي في أذكار الصباح والمساء.',
  surah: 112,
);

const Zikr falaq = Zikr(
  'سورة الفلق',
  3,
  'رواه أبو داود والترمذي في أذكار الصباح والمساء.',
  surah: 113,
);

const Zikr nas = Zikr(
  'سورة الناس',
  3,
  'رواه أبو داود والترمذي في أذكار الصباح والمساء.',
  surah: 114,
);

const Zikr masterIstighfar = Zikr(
  'اللهم أنت ربي لا إله إلا أنت، خلقتني وأنا '
  'عبدك، وأنا على عهدك ووعدك ما استطعت، أعوذ '
  'بك من شر ما صنعت، أبوء لك بنعمتك علي، '
  'وأبوء لك بذنبي، فاغفر لي، فإنه لا يغفر '
  'الذنوب إلا أنت.',
  1,
  'سيد الاستغفار، رواه البخاري 6306.',
);

const Zikr protection = Zikr(
  'بسم الله الذي لا يضر مع اسمه شيء '
  'في الأرض ولا في السماء وهو السميع العليم.',
  3,
  'رواه أبو داود والترمذي.',
);

const Zikr satisfaction = Zikr(
  'رضيت بالله ربًا، وبالإسلام دينًا، '
  'وبمحمد ﷺ نبيًا.',
  3,
  'رواه أبو داود وأحمد، وفي بعض طرقه اختلاف.',
);

const Zikr hundredTasbih = Zikr(
  'سبحان الله وبحمده.',
  100,
  'رواه مسلم 2692.',
);

const Zikr wellness = Zikr(
  'اللهم إني أسألك العفو والعافية في الدنيا '
  'والآخرة، اللهم إني أسألك العفو والعافية '
  'في ديني ودنياي وأهلي ومالي، اللهم استر '
  'عوراتي وآمن روعاتي، اللهم احفظني من بين '
  'يدي ومن خلفي وعن يميني وعن شمالي ومن '
  'فوقي، وأعوذ بعظمتك أن أغتال من تحتي.',
  1,
  'رواه أبو داود وابن ماجه.',
);

const Zikr refuge = Zikr(
  'اللهم عالم الغيب والشهادة، فاطر السماوات '
  'والأرض، رب كل شيء ومليكه، أشهد أن لا '
  'إله إلا أنت، أعوذ بك من شر نفسي ومن '
  'شر الشيطان وشركه.',
  1,
  'رواه أبو داود والترمذي.',
);

const Zikr health = Zikr(
  'اللهم عافني في بدني، اللهم عافني في سمعي، '
  'اللهم عافني في بصري، لا إله إلا أنت.\n\n'
  'اللهم إني أعوذ بك من الكفر والفقر، '
  'وأعوذ بك من عذاب القبر، لا إله إلا أنت.',
  3,
  'رواه أبو داود 5090.',
);

const List<AzkarGroup> azkarGroups = [

  AzkarGroup(
    'أذكار الصباح',
    Icons.wb_sunny,
    [
      Zikr(
        'أصبحنا وأصبح الملك لله، والحمد لله، '
        'لا إله إلا الله وحده لا شريك له، '
        'له الملك وله الحمد وهو على كل شيء قدير.\n\n'
        'رب أسألك خير ما في هذا اليوم وخير '
        'ما بعده، وأعوذ بك من شر ما في هذا '
        'اليوم وشر ما بعده.\n\n'
        'رب أعوذ بك من الكسل وسوء الكبر، '
        'رب أعوذ بك من عذاب في النار وعذاب في القبر.',
        1,
        'رواه مسلم 2723.',
      ),

      Zikr(
        'اللهم بك أصبحنا وبك أمسينا وبك نحيا '
        'وبك نموت وإليك النشور.',
        1,
        'رواه أبو داود والترمذي.',
      ),

      ayatKursi,
      ikhlas,
      falaq,
      nas,
      masterIstighfar,
      protection,
      satisfaction,
      wellness,
      refuge,
      health,

      Zikr(
        'سبحان الله وبحمده، عدد خلقه، ورضا '
        'نفسه، وزنة عرشه، ومداد كلماته.',
        3,
        'رواه مسلم 2726.',
      ),

      Zikr(
        'اللهم إني أسألك علمًا نافعًا، ورزقًا '
        'طيبًا، وعملًا متقبلًا.',
        1,
        'رواه ابن ماجه، ويقال بعد صلاة الصبح.',
      ),

      hundredTasbih,
    ],
  ),

  AzkarGroup(
    'أذكار المساء',
    Icons.nightlight_round,
    [
      Zikr(
        'أمسينا وأمسى الملك لله، والحمد لله، '
        'لا إله إلا الله وحده لا شريك له، '
        'له الملك وله الحمد وهو على كل شيء قدير.\n\n'
        'رب أسألك خير ما في هذه الليلة وخير '
        'ما بعدها، وأعوذ بك من شر ما في هذه '
        'الليلة وشر ما بعدها.\n\n'
        'رب أعوذ بك من الكسل وسوء الكبر، '
        'رب أعوذ بك من عذاب في النار وعذاب في القبر.',
        1,
        'رواه مسلم 2723.',
      ),

      Zikr(
        'اللهم بك أمسينا وبك أصبحنا وبك نحيا '
        'وبك نموت وإليك المصير.',
        1,
        'رواه أبو داود والترمذي.',
      ),

      ayatKursi,
      ikhlas,
      falaq,
      nas,
      masterIstighfar,
      protection,
      satisfaction,
      wellness,
      refuge,
      health,

      Zikr(
        'أعوذ بكلمات الله التامات من شر ما خلق.',
        3,
        'ورد التكرار ثلاثًا في المساء عند الترمذي،'
        ' وأصل الذكر في صحيح مسلم.',
      ),

      hundredTasbih,
    ],
  ),

  AzkarGroup(
    'أذكار النوم',
    Icons.bedtime,
    [
      Zikr(
        'باسمك اللهم أموت وأحيا.',
        1,
        'رواه البخاري.',
      ),

      Zikr(
        'باسمك ربي وضعت جنبي وبك أرفعه، '
        'إن أمسكت نفسي فارحمها، وإن أرسلتها '
        'فاحفظها بما تحفظ به عبادك الصالحين.',
        1,
        'متفق عليه.',
      ),

      ayatKursi,

      Zikr(
        'سبحان الله.',
        33,
        'متفق عليه في ذكر النوم.',
      ),

      Zikr(
        'الحمد لله.',
        33,
        'متفق عليه في ذكر النوم.',
      ),

      Zikr(
        'الله أكبر.',
        34,
        'متفق عليه في ذكر النوم.',
      ),

      Zikr(
        'اللهم قني عذابك يوم تبعث عبادك.',
        3,
        'رواه أبو داود.',
      ),

      Zikr(
        'الحمد لله الذي أطعمنا وسقانا وكفانا '
        'وآوانا، فكم ممن لا كافي له ولا مؤوي.',
        1,
        'رواه مسلم 2715.',
      ),

      Zikr(
        'اللهم أسلمت نفسي إليك، وفوضت أمري '
        'إليك، وألجأت ظهري إليك، رغبة ورهبة '
        'إليك، لا ملجأ ولا منجا منك إلا إليك، '
        'آمنت بكتابك الذي أنزلت، وبنبيك الذي أرسلت.',
        1,
        'متفق عليه، ويجعل آخر ما يقال عند النوم.',
      ),
    ],
  ),

  AzkarGroup(
    'أذكار الاستيقاظ',
    Icons.wb_twilight,
    [
      Zikr(
        'الحمد لله الذي أحيانا بعدما أماتنا '
        'وإليه النشور.',
        1,
        'رواه البخاري.',
      ),

      Zikr(
        'لا إله إلا الله وحده لا شريك له، '
        'له الملك وله الحمد، وهو على كل شيء قدير، '
        'الحمد لله، وسبحان الله، ولا إله إلا الله، '
        'والله أكبر، ولا حول ولا قوة إلا بالله.\n\n'
        'اللهم اغفر لي.',
        1,
        'رواه البخاري 1154، لمن استيقظ من الليل.',
      ),

      Zikr(
        'الحمد لله الذي عافاني في جسدي، '
        'ورد علي روحي، وأذن لي بذكره.',
        1,
        'رواه الترمذي.',
      ),
    ],
  ),

  AzkarGroup(
    'أذكار بعد الصلاة',
    Icons.mosque,
    [
      Zikr(
        'أستغفر الله.',
        3,
        'رواه مسلم 591.',
      ),

      Zikr(
        'اللهم أنت السلام ومنك السلام، '
        'تباركت يا ذا الجلال والإكرام.',
        1,
        'رواه مسلم 591.',
      ),

      Zikr(
        'لا إله إلا الله وحده لا شريك له، '
        'له الملك وله الحمد وهو على كل شيء قدير، '
        'اللهم لا مانع لما أعطيت ولا معطي لما '
        'منعت ولا ينفع ذا الجد منك الجد.',
        1,
        'متفق عليه.',
      ),

      Zikr(
        'لا إله إلا الله وحده لا شريك له، '
        'له الملك وله الحمد وهو على كل شيء قدير، '
        'لا حول ولا قوة إلا بالله، لا إله إلا الله، '
        'ولا نعبد إلا إياه، له النعمة وله الفضل '
        'وله الثناء الحسن، لا إله إلا الله '
        'مخلصين له الدين ولو كره الكافرون.',
        1,
        'رواه مسلم 594.',
      ),

      Zikr(
        'سبحان الله.',
        33,
        'رواه مسلم 597.',
      ),

      Zikr(
        'الحمد لله.',
        33,
        'رواه مسلم 597.',
      ),

      Zikr(
        'الله أكبر.',
        33,
        'رواه مسلم 597.',
      ),

      Zikr(
        'لا إله إلا الله وحده لا شريك له، '
        'له الملك وله الحمد وهو على كل شيء قدير.',
        1,
        'تمام المائة، رواه مسلم 597.',
      ),

      ayatKursi,

      Zikr(
        'اللهم أعني على ذكرك وشكرك وحسن عبادتك.',
        1,
        'رواه أبو داود والنسائي، في دبر الصلاة.',
      ),
    ],
  ),

  AzkarGroup(
    'أذكار الوضوء',
    Icons.water_drop,
    [
      Zikr(
        'بسم الله.',
        1,
        'عند بدء الوضوء، ورد في سنن أبي داود وغيره.',
      ),

      Zikr(
        'أشهد أن لا إله إلا الله وحده لا شريك له، '
        'وأشهد أن محمدًا عبده ورسوله.',
        1,
        'بعد الوضوء، رواه مسلم 234.',
      ),

      Zikr(
        'اللهم اجعلني من التوابين واجعلني '
        'من المتطهرين.',
        1,
        'وردت هذه الزيادة عند الترمذي.',
      ),
    ],
  ),

  AzkarGroup(
    'أذكار المسجد',
    Icons.account_balance,
    [
      Zikr(
        'اللهم افتح لي أبواب رحمتك.',
        1,
        'عند دخول المسجد، رواه مسلم 713.',
      ),

      Zikr(
        'أعوذ بالله العظيم، وبوجهه الكريم، '
        'وسلطانه القديم، من الشيطان الرجيم.',
        1,
        'عند دخول المسجد، رواه أبو داود.',
      ),

      Zikr(
        'اللهم إني أسألك من فضلك.',
        1,
        'عند الخروج من المسجد، رواه مسلم 713.',
      ),
    ],
  ),

  AzkarGroup(
    'أذكار المنزل',
    Icons.home,
    [
      Zikr(
        'بسم الله.',
        1,
        'ذكر الله عند دخول المنزل، أصل ذلك في صحيح مسلم 2018.',
      ),

      Zikr(
        'السلام عليكم ورحمة الله وبركاته.',
        1,
        'السلام عند الدخول، سورة النور: 61.',
      ),

      Zikr(
        'بسم الله، توكلت على الله، ولا حول '
        'ولا قوة إلا بالله.',
        1,
        'عند الخروج من المنزل، رواه أبو داود والترمذي.',
      ),

      Zikr(
        'اللهم إني أعوذ بك أن أضل أو أضل، '
        'أو أزل أو أزل، أو أظلم أو أظلم، '
        'أو أجهل أو يجهل علي.',
        1,
        'عند الخروج من المنزل، رواه أبو داود والترمذي.',
      ),
    ],
  ),

  AzkarGroup(
    'أذكار السفر',
    Icons.directions_car,
    [
      Zikr(
        'الله أكبر.',
        3,
        'في بداية دعاء السفر، رواه مسلم 1342.',
      ),

      Zikr(
        'سبحان الذي سخر لنا هذا وما كنا له '
        'مقرنين وإنا إلى ربنا لمنقلبون.\n\n'
        'اللهم إنا نسألك في سفرنا هذا البر '
        'والتقوى، ومن العمل ما ترضى.\n\n'
        'اللهم هون علينا سفرنا هذا واطو عنا بعده، '
        'اللهم أنت الصاحب في السفر والخليفة في الأهل، '
        'اللهم إني أعوذ بك من وعثاء السفر وكآبة '
        'المنظر وسوء المنقلب في المال والأهل.',
        1,
        'رواه مسلم 1342.',
      ),

      Zikr(
        'آيبون تائبون عابدون لربنا حامدون.',
        1,
        'تزاد عند الرجوع من السفر، رواه مسلم.',
      ),

      Zikr(
        'أعوذ بكلمات الله التامات من شر ما خلق.',
        1,
        'عند النزول في مكان، رواه مسلم 2708.',
      ),

      Zikr(
        'أستودع الله دينك وأمانتك وخواتيم عملك.',
        1,
        'يقال عند توديع المسافر، رواه أبو داود والترمذي.',
      ),
    ],
  ),

  AzkarGroup(
    'أذكار الطعام والشراب',
    Icons.restaurant,
    [
      Zikr(
        'بسم الله.',
        1,
        'قبل الطعام، متفق عليه.',
      ),

      Zikr(
        'بسم الله أوله وآخره.',
        1,
        'إذا نسي التسمية في أول الطعام، رواه أبو داود والترمذي.',
      ),

      Zikr(
        'الحمد لله الذي أطعمني هذا ورزقنيه '
        'من غير حول مني ولا قوة.',
        1,
        'بعد الطعام، رواه أبو داود والترمذي.',
      ),

      Zikr(
        'الحمد لله حمدًا كثيرًا طيبًا مباركًا '
        'فيه غير مكفي ولا مودع ولا مستغنى عنه ربنا.',
        1,
        'بعد الطعام، رواه البخاري.',
      ),

      Zikr(
        'اللهم بارك لهم فيما رزقتهم، واغفر '
        'لهم وارحمهم.',
        1,
        'دعاء لمن قدم الطعام، رواه مسلم.',
      ),

      Zikr(
        'اللهم أطعم من أطعمني واسق من سقاني.',
        1,
        'رواه مسلم.',
      ),
    ],
  ),

  AzkarGroup(
    'التسبيح والتهليل',
    Icons.touch_app,
    [
      Zikr(
        'سبحان الله وبحمده.',
        100,
        'رواه البخاري ومسلم في فضل الذكر مائة مرة في اليوم.',
      ),

      Zikr(
        'سبحان الله وبحمده، سبحان الله العظيم.',
        1,
        'متفق عليه، من غير تحديد عدد في هذا الحديث.',
      ),

      Zikr(
        'لا إله إلا الله وحده لا شريك له، '
        'له الملك وله الحمد وهو على كل شيء قدير.',
        100,
        'متفق عليه في فضل قولها مائة مرة في اليوم.',
      ),

      Zikr(
        'لا حول ولا قوة إلا بالله.',
        1,
        'كنز من كنوز الجنة، متفق عليه، دون عدد محدد.',
      ),

      Zikr(
        'سبحان الله، والحمد لله، ولا إله إلا الله، '
        'والله أكبر.',
        1,
        'رواه مسلم في فضل هذه الكلمات، دون عدد محدد.',
      ),
    ],
  ),

  AzkarGroup(
    'الاستغفار والتوبة',
    Icons.volunteer_activism,
    [
      masterIstighfar,

      Zikr(
        'أستغفر الله وأتوب إليه.',
        100,
        'ثبت الاستغفار والتوبة مائة مرة في اليوم في صحيح مسلم 2702.',
      ),

      Zikr(
        'رب اغفر لي وتب علي إنك أنت التواب الرحيم.',
        100,
        'رواه أبو داود والترمذي في ذكر المجلس.',
      ),

      Zikr(
        'ربنا ظلمنا أنفسنا وإن لم تغفر لنا '
        'وترحمنا لنكونن من الخاسرين.',
        1,
        'سورة الأعراف: 23، دون عدد محدد.',
      ),

      Zikr(
        'لا إله إلا أنت سبحانك إني كنت من الظالمين.',
        1,
        'سورة الأنبياء: 87، دون عدد محدد.',
      ),

      Zikr(
        'رب اغفر لي ولوالدي ولمن دخل بيتي '
        'مؤمنًا وللمؤمنين والمؤمنات.',
        1,
        'من سورة نوح: 28، دون عدد محدد.',
      ),
    ],
  ),

  AzkarGroup(
    'الصلاة على النبي ﷺ',
    Icons.favorite,
    [
      Zikr(
        'اللهم صل على محمد وعلى آل محمد، '
        'كما صليت على إبراهيم وعلى آل إبراهيم، '
        'إنك حميد مجيد.\n\n'
        'اللهم بارك على محمد وعلى آل محمد، '
        'كما باركت على إبراهيم وعلى آل إبراهيم، '
        'إنك حميد مجيد.',
        1,
        'الصلاة الإبراهيمية، أصلها في الصحيحين.',
      ),

      Zikr(
        'اللهم صل وسلم على نبينا محمد.',
        1,
        'صيغة مختصرة للصلاة والسلام على النبي ﷺ، دون عدد محدد.',
      ),

      Zikr(
        'اللهم صل على محمد وأزواجه وذريته '
        'كما صليت على آل إبراهيم، وبارك على '
        'محمد وأزواجه وذريته كما باركت على '
        'آل إبراهيم، إنك حميد مجيد.',
        1,
        'متفق عليه.',
      ),
    ],
  ),

];

class AzkarPage extends StatelessWidget {
  const AzkarPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: azCream,

      appBar: AppBar(
        backgroundColor: azGreen,
        foregroundColor: azGold,
        centerTitle: true,
        title: const Text('أذكار المسلم'),
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(14),

          children: [

            Container(
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    azGreen,
                    Color(0xFF087659),
                  ],
                ),

                borderRadius:
                    BorderRadius.circular(24),

                border: Border.all(
                  color: azGold,
                  width: 2,
                ),
              ),

              child: const Column(
                children: [

                  Icon(
                    Icons.mosque,
                    color: azGold,
                    size: 55,
                  ),

                  SizedBox(height: 12),

                  Text(
                    'أذكار المسلم',
                    style: TextStyle(
                      color: azGold,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    '﴿ فَاذْكُرُونِي أَذْكُرْكُمْ '
                    'وَاشْكُرُوا لِي وَلَا تَكْفُرُونِ ﴾',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      height: 1.8,
                    ),
                  ),

                  Text(
                    'البقرة: ١٥٢',

                    style: TextStyle(
                      color: azGold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            GridView.builder(
              shrinkWrap: true,

              physics:
                  const NeverScrollableScrollPhysics(),

              itemCount: azkarGroups.length,

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 160,
              ),

              itemBuilder: (context, index) {

                final group = azkarGroups[index];

                return Material(
                  color: azGreen,

                  borderRadius:
                      BorderRadius.circular(22),

                  child: InkWell(
                    borderRadius:
                        BorderRadius.circular(22),

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                              AzkarReader(
                            groupIndex: index,
                          ),
                        ),
                      );
                    },

                    child: Padding(
                      padding:
                          const EdgeInsets.all(10),

                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,

                        children: [

                          Icon(
                            group.icon,
                            color: azGold,
                            size: 36,
                          ),

                          const SizedBox(height: 10),

                          Flexible(
                            child: Text(
                              group.name,

                              textAlign:
                                  TextAlign.center,

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            '${group.items.length} أذكار',

                            style: const TextStyle(
                              color: azGold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 25),

            const Text(
              'إعداد وإشراف: أبو سلسبيل',

              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: azGreen,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class AzkarReader extends StatefulWidget {
  final int groupIndex;

  const AzkarReader({
    super.key,
    required this.groupIndex,
  });

  @override
  State<AzkarReader> createState() =>
      _AzkarReaderState();
}

class _AzkarReaderState extends State<AzkarReader>
    with WidgetsBindingObserver {

  double fontSize = 23;

  late List<int> counts;

  SharedPreferences? prefs;

  bool ready = false;

  String activeDate = '';

  AzkarGroup get group =>
      azkarGroups[widget.groupIndex];

  bool get daily =>
      widget.groupIndex == 0 ||
      widget.groupIndex == 1;

  String get storageKey =>
      'azkar_group_${widget.groupIndex}';

  String today() {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    counts = List.filled(
      group.items.length,
      0,
    );

    loadProgress();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(
    AppLifecycleState state,
  ) {
    if (state == AppLifecycleState.resumed &&
        ready) {
      checkDate();
    }
  }

  Future<void> loadProgress() async {
    try {
      prefs = await SharedPreferences.getInstance();

      final saved =
          prefs?.getStringList(storageKey);

      final savedDate =
          prefs?.getString('${storageKey}_date');

      activeDate = today();

      final validDate =
          !daily || savedDate == activeDate;

      if (validDate && saved != null) {

        for (int i = 0;
            i < counts.length &&
            i < saved.length;
            i++) {

          final value =
              int.tryParse(saved[i]) ?? 0;

          counts[i] = value
              .clamp(0, group.items[i].count)
              .toInt();
        }
      }
    } catch (_) {
      activeDate = today();
    }

    if (mounted) {
      setState(() {
        ready = true;
      });

      if (prefs == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'تعذر تشغيل الحفظ المحلي، يمكنك متابعة العد.',
            ),
          ),
        );
      }
    }
  }

  void checkDate() {
    final newDate = today();

    if (daily && activeDate != newDate) {
      setState(() {
        counts = List.filled(
          group.items.length,
          0,
        );
        activeDate = newDate;
      });

      saveProgress();
    }
  }

  Future<void> saveProgress() async {
    try {
      final values =
          counts.map((e) => e.toString()).toList();

      await prefs?.setStringList(
        storageKey,
        values,
      );

      await prefs?.setString(
        '${storageKey}_date',
        activeDate,
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذر حفظ تقدم الأذكار'),
          ),
        );
      }
    }
  }

  void increment(int index) {

    if (!ready) return;

    checkDate();

    final maximum = group.items[index].count;

    if (counts[index] >= maximum) return;

    setState(() {
      counts[index]++;
    });

    saveProgress();
  }

  void resetOne(int index) {
    setState(() {
      counts[index] = 0;
    });

    saveProgress();
  }

  Future<void> resetAll() async {

    final confirmed = await showDialog<bool>(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('إعادة الأذكار'),

          content: const Text(
            'هل تريد تصفير جميع العدادات في هذا القسم؟',
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  false,
                );
              },

              child: const Text('إلغاء'),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  true,
                );
              },

              child: const Text('إعادة العد'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      setState(() {
        counts = List.filled(
          group.items.length,
          0,
        );

        activeDate = today();
      });

      saveProgress();
    }
  }

  int get completed {
    int total = 0;

    for (int i = 0; i < counts.length; i++) {
      if (counts[i] >= group.items[i].count) {
        total++;
      }
    }

    return total;
  }

  Widget progressHeader() {

    final progress =
        completed / group.items.length;

    return Container(
      padding: const EdgeInsets.all(18),

      margin: const EdgeInsets.only(bottom: 15),

      decoration: BoxDecoration(
        color: azGreen,

        borderRadius: BorderRadius.circular(22),

        border: Border.all(
          color: azGold,
          width: 2,
        ),
      ),

      child: Column(
        children: [

          Icon(
            completed == group.items.length
                ? Icons.check_circle
                : group.icon,

            color: azGold,
            size: 45,
          ),

          const SizedBox(height: 10),

          Text(
            group.name,

            textAlign: TextAlign.center,

            style: const TextStyle(
              color: azGold,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            'أنجزت $completed من '
            '${group.items.length}',

            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
            ),
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius:
                BorderRadius.circular(15),

            child: LinearProgressIndicator(
              value: progress,
              minHeight: 12,
              color: azGold,
              backgroundColor: Colors.white24,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            '${(progress * 100).round()}%',

            style: const TextStyle(
              color: azGold,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          if (completed == group.items.length)

            const Padding(
              padding: EdgeInsets.only(top: 10),

              child: Text(
                'أتممت قراءة جميع الأذكار، تقبل الله منك',

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget zikrCard(int index) {

    final zikr = group.items[index];

    final count = counts[index];

    final done = count >= zikr.count;

    final remaining = zikr.count - count;

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(
        color: done
            ? const Color(0xFFE0F4E6)
            : Colors.white,

        borderRadius:
            BorderRadius.circular(22),

        border: Border.all(
          color: done ? azGreen : azGold,
          width: 1.5,
        ),
      ),

      child: Column(
        children: [

          Row(
            children: [

              CircleAvatar(
                backgroundColor: azGreen,
                foregroundColor: azGold,

                child: Text('${index + 1}'),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  done
                      ? 'تم الإنجاز'
                      : zikr.count == 1
                          ? 'اقرأ الذكر'
                          : 'المتبقي: $remaining',

                  style: const TextStyle(
                    color: azGreen,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              if (done)
                const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 32,
                ),

              IconButton(
                tooltip: 'تصفير هذا العداد',

                onPressed: () => resetOne(index),

                icon: const Icon(
                  Icons.refresh,
                  color: azGreen,
                ),
              ),
            ],
          ),

          const Divider(
            color: azGold,
            height: 28,
          ),

          SelectableText(
            zikr.displayText,

            textAlign: TextAlign.center,

            style: TextStyle(
              fontSize: fontSize,
              color: const Color(0xFF183E2D),
              height: 1.9,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            zikr.source,

            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Color(0xFF725516),
              fontSize: 15,
              height: 1.6,
            ),
          ),

          const SizedBox(height: 18),

          LinearProgressIndicator(
            value: count / zikr.count,
            minHeight: 7,
            color: azGreen,
            backgroundColor: Colors.black12,
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,

            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: azGreen,
                foregroundColor: azGold,

                disabledBackgroundColor:
                    const Color(0xFF2F784D),

                disabledForegroundColor:
                    Colors.white,

                padding: const EdgeInsets.all(18),

                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(20),
                ),
              ),

              onPressed:
                  done ? null : () => increment(index),

              child: Column(
                children: [

                  Icon(
                    done
                        ? Icons.check_circle
                        : Icons.touch_app,

                    size: 32,
                  ),

                  const SizedBox(height: 6),

                  Text(
                    done
                        ? 'تم الذكر'
                        : zikr.count == 1
                            ? 'تمت القراءة'
                            : '$count / ${zikr.count}',

                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  if (!done && zikr.count > 1)

                    const Text(
                      'اضغط بعد كل مرة',

                      style: TextStyle(
                        fontSize: 14,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: azCream,

      appBar: AppBar(
        backgroundColor: azGreen,
        foregroundColor: azGold,

        title: const Text('الأذكار'),

        actions: [

          IconButton(
            tooltip: 'تكبير الخط',

            icon: const Icon(Icons.add),

            onPressed: () {
              if (fontSize < 39) {
                setState(() => fontSize += 2);
              }
            },
          ),

          IconButton(
            tooltip: 'تصغير الخط',

            icon: const Icon(Icons.remove),

            onPressed: () {
              if (fontSize > 17) {
                setState(() => fontSize -= 2);
              }
            },
          ),

          IconButton(
            tooltip: 'إعادة جميع الأذكار',

            icon: const Icon(Icons.refresh),

            onPressed: ready ? resetAll : null,
          ),
        ],
      ),

      body: !ready
          ? const Center(
              child: CircularProgressIndicator(
                color: azGreen,
              ),
            )
          : SafeArea(
              child: ListView.builder(
                padding: const EdgeInsets.all(14),

                itemCount: group.items.length + 2,

                itemBuilder: (context, index) {

                  if (index == 0) {
                    return progressHeader();
                  }

                  if (index ==
                      group.items.length + 1) {

                    return const Padding(
                      padding: EdgeInsets.all(20),

                      child: Column(
                        children: [

                          Icon(
                            Icons.mosque,
                            color: azGreen,
                            size: 46,
                          ),

                          SizedBox(height: 12),

                          Text(
                            'نور الإيمان',

                            style: TextStyle(
                              color: azGreen,
                              fontSize: 23,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            'إعداد وإشراف: أبو سلسبيل',

                            style: TextStyle(
                              color: azGreen,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return zikrCard(index - 1);
                },
              ),
            ),
    );
  }
}
