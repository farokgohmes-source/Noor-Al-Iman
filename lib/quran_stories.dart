import 'package:flutter/material.dart';
import 'package:quran/quran.dart' as quran;

const Color storyGreen = Color(0xFF064E3B);
const Color storyGold = Color(0xFFEAC76A);
const Color storyCream = Color(0xFFFFFBEE);

class QuranStory {
  final String title;
  final String story;
  final String lessons;
  final int surah;
  final int firstVerse;
  final int lastVerse;

  const QuranStory(
    this.title,
    this.story,
    this.lessons,
    this.surah,
    this.firstVerse,
    this.lastVerse,
  );
}

const List<QuranStory> quranStories = [

  QuranStory(
    'أصحاب الكهف',

    'كانوا فتية آمنوا بربهم في قوم اتخذوا من '
    'دون الله آلهة، فزادهم الله هدى وربط على قلوبهم.\n\n'

    'قرر الفتية أن يعتزلوا قومهم حفاظًا على '
    'إيمانهم، ولجؤوا إلى كهف يسألون الله أن '
    'يؤتيهم من لدنه رحمة ويهيئ لهم من أمرهم رشدًا.\n\n'

    'فأنامهم الله في الكهف سنين طويلة، وكان '
    'يقلبهم ذات اليمين وذات الشمال، وكلبهم باسط '
    'ذراعيه بالوصيد.\n\n'

    'وبعد أن بعثهم الله من نومهم تساءلوا عن '
    'مدة بقائهم، وظن بعضهم أنهم لبثوا يومًا '
    'أو بعض يوم.\n\n'

    'فأرسلوا أحدهم إلى المدينة ليشتري لهم '
    'طعامًا، وأوصوه بالحذر حتى لا يعرف قومهم '
    'مكانهم.\n\n'

    'وأطلع الله الناس على أمرهم ليعلموا أن '
    'وعد الله حق وأن الساعة لا ريب فيها.\n\n'

    'وقد ذكر القرآن أنهم لبثوا في كهفهم ثلاث '
    'مائة سنين وازدادوا تسعًا.',

    'الثبات على الإيمان، واختيار الصحبة '
    'الصالحة، والتوكل على الله، والإيمان '
    'بالبعث بعد الموت.',

    18, 9, 26,
  ),

  QuranStory(
    'صاحب الجنتين',

    'ضرب الله مثلًا برجلين جعل لأحدهما '
    'جنتين من أعناب وأحاطهما بالنخل وجعل '
    'بينهما زرعًا.\n\n'

    'وكانت الجنتان تعطيان ثمرهما، وفجر الله '
    'خلالهما نهرًا.\n\n'

    'فاغتر صاحب الجنتين بماله وكثرة أعوانه، '
    'وتكبر على صاحبه المؤمن، وظن أن جنته لن '
    'تزول أبدًا.\n\n'

    'وشك في قيام الساعة، وظن أنه حتى إن عاد '
    'إلى ربه فسيجد خيرًا مما عنده.\n\n'

    'فنصحه صاحبه المؤمن وذكره بفضل الله '
    'عليه، وأن عليه أن يقول عند دخول جنته: '
    'ما شاء الله لا قوة إلا بالله.\n\n'

    'ثم أحيط بثمره وأصبحت جنته خاوية على '
    'عروشها، فأخذ يقلب كفيه ندمًا على ما '
    'أنفق فيها.',

    'شكر النعم، وترك الكبر، وعدم الاغترار '
    'بالمال، والاعتراف بأن القوة والفضل لله.',

    18, 32, 44,
  ),

  QuranStory(
    'موسى والخضر',

    'خرج موسى عليه السلام مع فتاه في رحلة '
    'للوصول إلى مجمع البحرين، وهناك لقي عبدًا '
    'من عباد الله آتاه الله رحمة وعلمه من لدنه '
    'علمًا، وهو الخضر كما ثبت في السنة.\n\n'

    'طلب موسى أن يصحبه ليتعلم منه، فاشترط '
    'عليه ألا يسأله عن شيء حتى يبين له أمره.\n\n'

    'وفي الرحلة خرق الخضر سفينة ركبا فيها، '
    'ثم قتل غلامًا، ثم أقام جدارًا كان يريد '
    'أن ينقض في قرية رفض أهلها إطعامهما.\n\n'

    'ولم يستطع موسى الصبر على ما رأى '
    'فسأله عن تلك الأفعال.\n\n'

    'فبين له الخضر أن السفينة كانت لمساكين '
    'وكان وراءهم ملك يأخذ كل سفينة غصبًا، '
    'وأن الغلام كان أبواه مؤمنين، وأن الجدار '
    'كان لغلامين يتيمين وتحته كنز لهما وكان '
    'أبوهما صالحًا.\n\n'

    'وبين الخضر أنه لم يفعل ذلك من تلقاء نفسه.',

    'التواضع في طلب العلم، والصبر، وأن الإنسان '
    'قد يجهل الحكمة من بعض الأقدار. وما فعله '
    'الخضر كان بأمر الله وليس إذنًا لأحد '
    'بإيذاء الناس بناء على ظن أو إلهام.',

    18, 60, 82,
  ),

  QuranStory(
    'ذو القرنين',

    'مكن الله لذي القرنين في الأرض وآتاه '
    'من كل شيء سببًا.\n\n'

    'فسار حتى بلغ مغرب الشمس، ثم سلك طريقًا '
    'آخر حتى بلغ مطلعها، وكان يتعامل مع '
    'الناس بالعدل.\n\n'

    'ثم وصل إلى منطقة بين السدين ووجد قومًا '
    'يشكون إليه فساد يأجوج ومأجوج في الأرض.\n\n'

    'وعرضوا عليه مالًا مقابل أن يجعل بينهم '
    'وبين يأجوج ومأجوج سدًا.\n\n'

    'فطلب منهم أن يعينوه بقوة، وجمع قطع '
    'الحديد حتى ساوى بين جانبي الجبل، ثم '
    'أفرغ عليه القطر المذاب.\n\n'

    'فلم يستطيعوا أن يظهروه ولا أن ينقبوه، '
    'ونسب ذو القرنين هذا الإنجاز إلى رحمة الله.',

    'العدل، والتعاون، واستعمال القوة في '
    'الإصلاح، ورد الفضل إلى الله وعدم التكبر.',

    18, 83, 98,
  ),

  QuranStory(
    'أصحاب الفيل',

    'جاء أصحاب الفيل يريدون الاعتداء على '
    'البيت الحرام وهدم الكعبة.\n\n'

    'وكانوا يملكون قوة كبيرة، ولكن الله '
    'جعل كيدهم في تضليل.\n\n'

    'وأرسل عليهم طيرًا أبابيل ترميهم بحجارة '
    'من سجيل، فجعلهم كعصف مأكول.\n\n'

    'وبذلك حفظ الله بيته الحرام وأبطل '
    'كيد المعتدين.',

    'قدرة الله فوق كل قوة، وأن كثرة الجنود '
    'والعدد لا تنفع مع ظلم أصحابها أمام '
    'قدرة الله.',

    105, 1, 5,
  ),

  QuranStory(
    'أصحاب الأخدود',

    'ذكر الله في سورة البروج أصحاب الأخدود '
    'الذين أوقدوا نارًا عظيمة ذات وقود.\n\n'

    'وكانوا يجلسون عندها ويشهدون ما يفعلونه '
    'بالمؤمنين من التعذيب.\n\n'

    'وما كان ذنب المؤمنين عندهم إلا أنهم '
    'آمنوا بالله العزيز الحميد.\n\n'

    'وقد توعد الله الذين فتنوا المؤمنين '
    'والمؤمنات ثم لم يتوبوا بالعذاب، ووعد '
    'المؤمنين العاملين للصالحات بجنات تجري '
    'من تحتها الأنهار.',

    'الثبات على الإيمان، والصبر على الأذى، '
    'والثقة بعدل الله ونصره للمظلومين.',

    85, 1, 11,
  ),

  QuranStory(
    'أصحاب السبت',

    'كانت هناك قرية تقع على شاطئ البحر، '
    'ابتلى الله أهلها بأمر يتعلق بيوم السبت.\n\n'

    'وكانت الحيتان تأتيهم يوم السبت ظاهرة، '
    'وفي غيره لا تأتيهم على تلك الحال.\n\n'

    'فاعتدى قوم منهم في السبت، وقام آخرون '
    'بنهيهم عن المنكر وتذكيرهم بالله.\n\n'

    'فلما نسوا ما ذكروا به أنجى الله الذين '
    'ينهون عن السوء وأخذ الذين ظلموا بعذاب '
    'شديد بسبب فسقهم.\n\n'

    'ولما عتوا عما نهوا عنه قال الله لهم '
    'كونوا قردة خاسئين.',

    'عدم التحايل على أوامر الله، والأمر '
    'بالمعروف والنهي عن المنكر بالحكمة.',

    7, 163, 166,
  ),

  QuranStory(
    'أصحاب الجنة',

    'كان لقوم بستان كثير الثمار، فأقسموا '
    'أن يقطفوا ثماره في الصباح الباكر.\n\n'

    'وكانوا يريدون منع المساكين من الوصول '
    'إلى البستان والاستفادة من ثماره.\n\n'

    'فطاف على البستان طائف من عند الله '
    'وهم نائمون، فأصبح كالصريم.\n\n'

    'وفي الصباح خرجوا يتخافتون ويتواصون '
    'بألا يدخل عليهم مسكين.\n\n'

    'فلما رأوا ما حل ببستانهم ظنوا أنهم '
    'ضلوا الطريق، ثم أدركوا أنهم حرموا الثمر.\n\n'

    'فاعترفوا بظلمهم وأقبل بعضهم على بعض '
    'يتلاومون ورغبوا إلى الله أن يبدلهم '
    'خيرًا منها.',

    'حق الفقراء، وخطر البخل، وضرورة شكر '
    'النعم، والرجوع إلى الله عند الخطأ.',

    68, 17, 33,
  ),

  QuranStory(
    'أصحاب القرية',

    'ضرب الله مثلًا لأصحاب قرية جاءها '
    'المرسلون.\n\n'

    'فأرسل الله إليهم اثنين فكذبوهما، '
    'فعززهما بثالث، ودعوا أهل القرية '
    'إلى الحق.\n\n'

    'لكن القوم كذبوهم وهددوهم بالرجم '
    'والعذاب.\n\n'

    'وجاء من أقصى المدينة رجل يسعى، يدعو '
    'قومه إلى اتباع المرسلين الذين لا '
    'يسألونهم أجرًا وهم مهتدون.\n\n'

    'وأعلن إيمانه بالله، فقيل له ادخل '
    'الجنة، فتمنى أن يعلم قومه بما غفر '
    'له ربه وجعله من المكرمين.\n\n'

    'وأهلك الله القوم المكذبين بصيحة واحدة.',

    'الشجاعة في قول الحق، والنصيحة، '
    'والإخلاص في الدعوة، ومحبة الخير للناس.',

    36, 13, 29,
  ),

  QuranStory(
    'ابنا آدم',

    'قص الله خبر ابني آدم حين قدم كل '
    'واحد منهما قربانًا، فتقبل من أحدهما '
    'ولم يتقبل من الآخر.\n\n'

    'فتحرك الحسد في نفس أحدهما وهدد '
    'أخاه بالقتل.\n\n'

    'فذكره أخوه بأن الله إنما يتقبل من '
    'المتقين، وأنه يخاف الله رب العالمين.\n\n'

    'لكن نفسه طوعت له قتل أخيه فقتله '
    'فأصبح من الخاسرين.\n\n'

    'ثم بعث الله غرابًا يبحث في الأرض '
    'ليريه كيف يواري سوءة أخيه، فأصبح '
    'من النادمين.',

    'خطر الحسد، وحرمة الدماء، وفضل التقوى، '
    'وسوء عاقبة الظلم.',

    5, 27, 32,
  ),

  QuranStory(
    'بقرة بني إسرائيل',

    'وقعت جريمة قتل بين بني إسرائيل '
    'واختلفوا في أمر القتيل.\n\n'

    'فأمرهم الله على لسان موسى عليه السلام '
    'أن يذبحوا بقرة.\n\n'

    'فأخذوا يسألون عن سنها ولونها وصفاتها، '
    'وكلما زادوا في السؤال بين الله لهم '
    'صفة أخرى.\n\n'

    'حتى عرفوا البقرة المطلوبة فذبحوها '
    'وما كادوا يفعلون.\n\n'

    'وأمرهم الله أن يضربوا القتيل ببعضها، '
    'وأراهم آية من آياته الدالة على قدرته '
    'على إحياء الموتى.',

    'المبادرة إلى طاعة الله، وتجنب التعنت '
    'في السؤال، والإيمان بالبعث.',

    2, 67, 73,
  ),

  QuranStory(
    'طالوت وجالوت',

    'طلب ملأ من بني إسرائيل من نبي لهم '
    'أن يبعث لهم ملكًا يقاتلون معه في '
    'سبيل الله.\n\n'

    'فاختار الله لهم طالوت ملكًا، فاعترض '
    'بعضهم لأنه لم يكن صاحب مال كثير.\n\n'

    'فبين لهم نبيهم أن الله اصطفاه عليهم '
    'وزاده بسطة في العلم والجسم.\n\n'

    'وحين خرج طالوت بالجنود ابتلاهم الله '
    'بنهر، فلم يثبت في الاختبار إلا قليل منهم.\n\n'

    'ولما واجه المؤمنون جالوت وجنوده '
    'دعوا الله أن يفرغ عليهم صبرًا ويثبت '
    'أقدامهم وينصرهم.\n\n'

    'فهزموهم بإذن الله، وقتل داود جالوت، '
    'وآتاه الله الملك والحكمة.',

    'الصبر، والطاعة في المعروف، والثبات، '
    'وأن النصر ليس بكثرة العدد وحدها.',

    2, 246, 251,
  ),

  QuranStory(
    'قارون',

    'كان قارون من قوم موسى، وآتاه الله '
    'من الكنوز ما إن مفاتحه لتنوء بالعصبة '
    'أولي القوة.\n\n'

    'فبغى على قومه وتكبر، فنصحوه بأن '
    'يبتغي فيما آتاه الله الدار الآخرة '
    'وأن يحسن كما أحسن الله إليه.\n\n'

    'ولكنه نسب ما أوتيه إلى علم عنده، '
    'وخرج على قومه في زينته.\n\n'

    'فتمنى الذين يريدون الحياة الدنيا '
    'أن يكون لهم مثل ما أوتي قارون، '
    'وذكرهم أهل العلم بأن ثواب الله خير.\n\n'

    'فخسف الله به وبداره الأرض، ولم يجد '
    'من ينصره من دون الله.\n\n'

    'وأدرك الذين تمنوا مكانه بالأمس أن '
    'الله يبسط الرزق لمن يشاء ويقدر.',

    'التواضع، وشكر النعم، وعدم الاغترار '
    'بالمال، وفضل العلم على مظاهر الدنيا.',

    28, 76, 82,
  ),

  QuranStory(
    'لقمان الحكيم',

    'آتَى الله لقمان الحكمة وأمره بالشكر.\n\n'

    'وكان من حكمته أن وعظ ابنه ونصحه '
    'بألا يشرك بالله، لأن الشرك ظلم عظيم.\n\n'

    'وبين له أن الله يعلم كل شيء ولو كان '
    'مثقال حبة من خردل في صخرة أو في '
    'السماوات أو في الأرض.\n\n'

    'وأوصاه بإقامة الصلاة والأمر بالمعروف '
    'والنهي عن المنكر والصبر على ما يصيبه.\n\n'

    'ونهاه عن التكبر على الناس والمشي '
    'في الأرض مرحًا، وأمره بالقصد في '
    'المشي وخفض الصوت.',

    'التوحيد، وبر الوالدين، وتربية الأبناء '
    'بالحكمة، والصلاة، والتواضع، والصبر.',

    31, 12, 19,
  ),

  QuranStory(
    'ملكة سبأ والهدهد',

    'تفقد سليمان عليه السلام الطير فلم '
    'يجد الهدهد، ثم جاءه الهدهد بخبر '
    'من سبأ.\n\n'

    'أخبره أنه وجد امرأة تملك قومها '
    'ولها عرش عظيم، وأنها وقومها يسجدون '
    'للشمس من دون الله.\n\n'

    'فأرسل سليمان إليها كتابًا يدعوها '
    'إلى الإسلام، فاستشارت أهل الرأي '
    'من قومها.\n\n'

    'وأرسلت إليه بهدية، لكنه لم يقبلها '
    'بديلًا عن الاستجابة لدعوة الحق.\n\n'

    'وقبل وصولها أحضر عرشها إلى سليمان '
    'بإذن الله.\n\n'

    'وعندما رأت ما آتاه الله من الآيات '
    'أعلنت إسلامها لله رب العالمين.',

    'التثبت من الأخبار، والشورى، وقبول '
    'الحق، وشكر الله على نعمه.',

    27, 20, 44,
  ),

  QuranStory(
    'مؤمن آل فرعون',

    'كان رجل مؤمن من آل فرعون يكتم '
    'إيمانه، فلما أراد فرعون قتل موسى '
    'عليه السلام قام يدافع عنه بالحجة.\n\n'

    'وسأل قومه كيف يقتلون رجلًا لأنه '
    'يقول ربي الله وقد جاءهم بالبينات.\n\n'

    'وذكرهم بما وقع للأمم السابقة، '
    'وحذرهم من يوم القيامة وعاقبة '
    'الإصرار على الكفر.\n\n'

    'ودعاهم إلى اتباع سبيل الرشاد، '
    'وبين لهم أن الحياة الدنيا متاع '
    'وأن الآخرة هي دار القرار.\n\n'

    'وفوض أمره إلى الله، فوقاه الله '
    'سيئات ما مكروا.',

    'الشجاعة، والحكمة في النصيحة، والدفاع '
    'عن المظلوم، وتفويض الأمر إلى الله.',

    40, 28, 45,
  ),

  QuranStory(
    'سحرة فرعون',

    'جمع فرعون السحرة لمواجهة موسى '
    'عليه السلام، ووعدهم بالأجر والقرب '
    'منه إن كانوا هم الغالبين.\n\n'

    'فألقوا حبالهم وعصيهم مستعينين '
    'بسحرهم.\n\n'

    'فألقى موسى عصاه فإذا هي تلقف ما '
    'يأفكون.\n\n'

    'وعرف السحرة أن ما جاء به موسى '
    'ليس من جنس سحرهم، فسجدوا لله '
    'وأعلنوا إيمانهم برب موسى وهارون.\n\n'

    'فهددهم فرعون بالعذاب، لكنهم ثبتوا '
    'على إيمانهم واختاروا ما عند الله '
    'على ما عند فرعون.',

    'قبول الحق عند ظهوره، والثبات على '
    'الإيمان، وعدم الخوف من تهديد الظالمين.',

    26, 38, 51,
  ),

  QuranStory(
    'السامري والعجل',

    'ذهب موسى عليه السلام لميقات ربه '
    'واستخلف أخاه هارون على قومه.\n\n'

    'وخلال غيابه أضل السامري قومًا من '
    'بني إسرائيل، فأخرج لهم عجلًا جسدًا '
    'له خوار.\n\n'

    'فافتتنوا به واتخذوه معبودًا من '
    'دون الله.\n\n'

    'ونهاهم هارون عن ذلك وذكرهم بأن '
    'ربهم الرحمن، لكنهم أصروا على ما '
    'هم عليه حتى يرجع موسى.\n\n'

    'فلما رجع موسى غضبان أسفًا عاتب '
    'قومه وسأل السامري عن فعله، ثم '
    'أبطل أمر العجل وبين لهم أن إلههم '
    'الله وحده.',

    'الحذر من الفتن، وعدم اتباع الباطل، '
    'والثبات على التوحيد.',

    20, 83, 98,
  ),

  QuranStory(
    'مريم عليها السلام',

    'اعتزلت مريم عليها السلام أهلها '
    'في مكان شرقي، فأرسل الله إليها '
    'روحه فتمثل لها بشرًا سويًا.\n\n'

    'فاستعاذت بالله منه، فأخبرها أنه '
    'رسول ربها ليهب لها غلامًا زكيًا.\n\n'

    'وتعجبت كيف يكون لها غلام ولم يمسسها '
    'بشر، فأخبرها أن ذلك على الله هين.\n\n'

    'فحملت بعيسى عليه السلام واعتزلت '
    'به مكانًا بعيدًا.\n\n'

    'وحين جاءها المخاض إلى جذع النخلة '
    'أمرها الله أن تهز الجذع لتتساقط '
    'عليها الرطب.\n\n'

    'ولما جاءت قومها بعيسى أشارت إليه، '
    'فتكلم في المهد بإذن الله وأعلن '
    'أنه عبد الله ونبيه.',

    'العفة والطهارة، والتوكل على الله، '
    'والصبر على البلاء، والإيمان بقدرة الله.',

    19, 16, 36,
  ),

  QuranStory(
    'مائدة الحواريين',

    'طلب الحواريون من عيسى عليه السلام '
    'أن يسأل ربه أن ينزل عليهم مائدة '
    'من السماء.\n\n'

    'فأمرهم عيسى بتقوى الله، فبينوا '
    'أنهم يريدون أن يأكلوا منها وتطمئن '
    'قلوبهم ويكونوا عليها من الشاهدين.\n\n'

    'فدعا عيسى ربه أن ينزل عليهم مائدة '
    'تكون لهم عيدًا وآية منه وأن يرزقهم.\n\n'

    'فأخبرهم الله أنه منزلها عليهم، '
    'وحذر من الكفر بعد ظهور هذه الآية '
    'العظيمة.',

    'شكر النعم، وتعظيم آيات الله، والحذر '
    'من الجحود بعد ظهور الحق.',

    5, 112, 115,
  ),

  QuranStory(
    'الذي مر على قرية',

    'ذكر الله خبر رجل مر على قرية '
    'خاوية على عروشها، فتساءل كيف '
    'يحييها الله بعد موتها.\n\n'

    'فأماته الله مائة عام ثم بعثه، '
    'وسأله كم لبث، فظن أنه لبث يومًا '
    'أو بعض يوم.\n\n'

    'فأخبره الله أنه لبث مائة عام، '
    'وأراه طعامه وشرابه لم يتغيرا.\n\n'

    'وأراه كيف تنشز العظام ثم تكسى '
    'لحمًا، ليكون آية للناس.\n\n'

    'فلما تبين له الأمر أقر بقدرة '
    'الله على كل شيء.\n\n'

    'ولم يذكر القرآن اسم الرجل أو '
    'القرية، فنكتفي بما ورد في الآية.',

    'الإيمان بالبعث، والتفكر في قدرة '
    'الله، وأن إحياء الموتى على الله يسير.',

    2, 259, 259,
  ),

  QuranStory(
    'إبراهيم والطيور الأربعة',

    'سأل إبراهيم عليه السلام ربه أن '
    'يريه كيف يحيي الموتى.\n\n'

    'فسأله الله عن إيمانه، فأكد إبراهيم '
    'أنه مؤمن ولكنه يريد أن يطمئن قلبه.\n\n'

    'فأمره الله أن يأخذ أربعة من الطير '
    'وأن يجعل على كل جبل منهن جزءًا، '
    'ثم يدعوهن فيأتينه سعيًا.\n\n'

    'وكان ذلك آية على قدرة الله على '
    'إحياء الموتى وجمع أجزائهم.',

    'طلب زيادة اليقين، والتفكر في آيات '
    'الله، والإيمان بالبعث والنشور.',

    2, 260, 260,
  ),

  QuranStory(
    'إبراهيم والملك',

    'حاج ملك إبراهيم عليه السلام في '
    'ربه، وقد آتاه الله الملك.\n\n'

    'فقال إبراهيم إن ربه هو الذي يحيي '
    'ويميت، فادعى الملك أنه يحيي ويميت.\n\n'

    'فانتقل إبراهيم إلى حجة واضحة لا '
    'يستطيع الملك دفعها.\n\n'

    'فبين له أن الله يأتي بالشمس من '
    'المشرق، وطالبه بأن يأتي بها من '
    'المغرب.\n\n'

    'فبهت الذي كفر ولم يستطع الرد '
    'على هذه الحجة.\n\n'

    'ولا تسمي الآية هذا الملك باسمه.',

    'قوة الحجة، والحكمة في الحوار، '
    'وبطلان التكبر على الله.',

    2, 258, 258,
  ),

  QuranStory(
    'أصحاب سبأ وسيل العرم',

    'كان لسبأ في مسكنهم آية عظيمة، '
    'جنتان عن يمين وشمال.\n\n'

    'ورزقهم الله من الخيرات وأمرهم '
    'أن يأكلوا من رزقه ويشكروا له.\n\n'

    'لكنهم أعرضوا، فأرسل الله عليهم '
    'سيل العرم وبدلهم بجنتيهم جنتين '
    'ذواتي ثمر مر وأثل وشيء من سدر قليل.\n\n'

    'وكان الله قد يسر لهم السفر بين '
    'القرى، فظلموا أنفسهم وتفرقوا '
    'وصاروا أحاديث للناس.\n\n'

    'وفي ذلك آيات لكل صبار شكور.',

    'شكر النعم، والمحافظة عليها، والحذر '
    'من الجحود والإعراض عن طاعة الله.',

    34, 15, 19,
  ),

  QuranStory(
    'الإفك وبراءة عائشة',

    'تعرضت أم المؤمنين عائشة رضي الله '
    'عنها لاتهام باطل عظيم افتراه أهل '
    'الإفك وتناقله بعض الناس.\n\n'

    'وكانت محنة شديدة عليها وعلى بيت '
    'النبي ﷺ.\n\n'

    'وصبرت أم المؤمنين واستعانت بالله، '
    'ثم أنزل الله آيات من سورة النور '
    'تبرئها وتبين عظم ما وقع فيه '
    'أهل الإفك.\n\n'

    'وعلم الله المؤمنين أن يحسنوا الظن '
    'بعضهم ببعض، وألا يتناقلوا الأخبار '
    'التي لا يعلمون صحتها.\n\n'

    'وبين أن بعض الكلام الذي قد يحسبه '
    'الإنسان هينًا يكون عند الله عظيمًا.\n\n'

    'وتفصيل الحادثة ثابت في حديث الإفك '
    'في صحيحي البخاري ومسلم.',

    'حفظ اللسان، وتحريم القذف، والتثبت '
    'من الأخبار، وحسن الظن بالمؤمنين، '
    'والصبر على الظلم.',

    24, 11, 26,
  ),
];

class QuranStoriesPage extends StatefulWidget {
  const QuranStoriesPage({super.key});

  @override
  State<QuranStoriesPage> createState() =>
      _QuranStoriesPageState();
}

class _QuranStoriesPageState
    extends State<QuranStoriesPage> {

  String search = '';

  String normalize(String text) {
    return text
        .replaceAll(RegExp(r'[\u064B-\u065F]'), '')
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ى', 'ي');
  }

  @override
  Widget build(BuildContext context) {

    final keyword = normalize(search);

    final results = quranStories.where((item) {
      return normalize(item.title).contains(keyword) ||
          normalize(item.story).contains(keyword) ||
          normalize(item.lessons).contains(keyword);
    }).toList();

    return Scaffold(
      backgroundColor: storyCream,

      appBar: AppBar(
        title: const Text('قصص القرآن الكريم'),
        backgroundColor: storyGreen,
        foregroundColor: storyGold,
        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    storyGreen,
                    Color(0xFF08765A),
                  ],
                ),

                borderRadius: BorderRadius.circular(24),

                border: Border.all(
                  color: storyGold,
                  width: 2,
                ),
              ),

              child: Column(
                children: [

                  const Icon(
                    Icons.menu_book_rounded,
                    size: 50,
                    color: storyGold,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'قصص القرآن الكريم',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: storyGold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    '﴿ لَقَدْ كَانَ فِي قَصَصِهِمْ '
                    'عِبْرَةٌ لِأُولِي الْأَلْبَابِ ﴾',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      height: 1.8,
                      color: Colors.white,
                    ),
                  ),

                  const Text(
                    'يوسف: ١١١',
                    style: TextStyle(
                      color: storyGold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    '${quranStories.length} قصة وموقفًا',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
              ),

              child: TextField(
                onChanged: (value) {
                  setState(() {
                    search = value.trim();
                  });
                },

                decoration: InputDecoration(
                  hintText: 'ابحث عن قصة أو كلمة...',

                  prefixIcon: const Icon(
                    Icons.search,
                    color: storyGreen,
                  ),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'عدد النتائج: ${results.length}',
              style: const TextStyle(
                color: storyGreen,
                fontWeight: FontWeight.bold,
              ),
            ),

            Expanded(
              child: results.isEmpty
                  ? const Center(
                      child: Text(
                        'لا توجد نتائج مطابقة',
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),

                      itemCount: results.length,

                      itemBuilder: (context, index) {

                        final item = results[index];

                        final storyIndex =
                            quranStories.indexOf(item);

                        return Card(
                          color: Colors.white,
                          elevation: 2,

                          margin: const EdgeInsets.only(
                            bottom: 12,
                          ),

                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(18),

                            side: const BorderSide(
                              color: storyGold,
                            ),
                          ),

                          child: ListTile(
                            contentPadding:
                                const EdgeInsets.all(12),

                            leading: CircleAvatar(
                              backgroundColor: storyGreen,
                              foregroundColor: storyGold,

                              child: Text(
                                '${storyIndex + 1}',
                              ),
                            ),

                            title: Text(
                              item.title,

                              style: const TextStyle(
                                fontSize: 19,
                                color: storyGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            subtitle: Text(
                              'سورة '
                              '${quran.getSurahNameArabic(item.surah)}'
                              ' • '
                              '${item.firstVerse}'
                              ' - '
                              '${item.lastVerse}',
                            ),

                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: storyGreen,
                              size: 18,
                            ),

                            onTap: () {
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (_) =>
                                      QuranStoryReader(
                                    index: storyIndex,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class QuranStoryReader extends StatefulWidget {
  final int index;

  const QuranStoryReader({
    super.key,
    required this.index,
  });

  @override
  State<QuranStoryReader> createState() =>
      _QuranStoryReaderState();
}

class _QuranStoryReaderState
    extends State<QuranStoryReader> {

  late int currentIndex;

  double fontSize = 22;

  bool showVerses = false;

  final ScrollController controller =
      ScrollController();

  @override
  void initState() {
    super.initState();
    currentIndex = widget.index;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void changeStory(int next) {
    if (next < 0 || next >= quranStories.length) {
      return;
    }

    setState(() {
      currentIndex = next;
      showVerses = false;
    });

    if (controller.hasClients) {
      controller.jumpTo(0);
    }
  }

  Widget section(
    String title,
    String content,
    IconData icon,
  ) {

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      margin: const EdgeInsets.only(bottom: 16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: storyGold,
          width: 1.5,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              Icon(
                icon,
                color: storyGreen,
                size: 26,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,

                  style: const TextStyle(
                    color: storyGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 21,
                  ),
                ),
              ),
            ],
          ),

          const Divider(
            color: storyGold,
            height: 24,
          ),

          SelectableText(
            content,

            textAlign: TextAlign.right,

            style: TextStyle(
              fontSize: fontSize,
              color: const Color(0xFF193A2F),
              height: 1.9,
            ),
          ),
        ],
      ),
    );
  }

  Widget versesCard(QuranStory item) {

    return Container(
      width: double.infinity,

      margin: const EdgeInsets.only(bottom: 18),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFFFFF8DF),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: storyGold,
          width: 2,
        ),
      ),

      child: Column(
        children: [

          const Icon(
            Icons.menu_book,
            color: storyGreen,
            size: 38,
          ),

          const SizedBox(height: 12),

          Text(
            'سورة '
            '${quran.getSurahNameArabic(item.surah)}',

            textAlign: TextAlign.center,

            style: const TextStyle(
              color: storyGreen,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),

          const Divider(
            color: storyGold,
            height: 28,
          ),

          for (
            int verse = item.firstVerse;
            verse <= item.lastVerse;
            verse++
          )

            Padding(
              padding: const EdgeInsets.only(
                bottom: 16,
              ),

              child: SelectableText(
                quran.getVerse(
                  item.surah,
                  verse,
                  verseEndSymbol: true,
                ),

                textAlign: TextAlign.right,

                style: TextStyle(
                  fontSize: fontSize + 3,
                  height: 2,
                  color: storyGreen,
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final item = quranStories[currentIndex];

    return Scaffold(
      backgroundColor: storyCream,

      appBar: AppBar(
        backgroundColor: storyGreen,
        foregroundColor: storyGold,

        title: const Text('قصص القرآن'),

        actions: [

          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'تكبير الخط',

            onPressed: () {
              if (fontSize < 40) {
                setState(() => fontSize += 2);
              }
            },
          ),

          IconButton(
            icon: const Icon(Icons.remove),
            tooltip: 'تصغير الخط',

            onPressed: () {
              if (fontSize > 16) {
                setState(() => fontSize -= 2);
              }
            },
          ),
        ],
      ),

      body: SafeArea(
        child: ListView(
          controller: controller,

          padding: const EdgeInsets.all(14),

          children: [

            Container(
              margin: const EdgeInsets.only(
                bottom: 18,
              ),

              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: storyGreen,

                borderRadius:
                    BorderRadius.circular(24),

                border: Border.all(
                  color: storyGold,
                  width: 2,
                ),
              ),

              child: Column(
                children: [

                  const Icon(
                    Icons.auto_stories,
                    size: 50,
                    color: storyGold,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    item.title,

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: storyGold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'سورة '
                    '${quran.getSurahNameArabic(item.surah)}',

                    style: const TextStyle(
                      fontSize: 19,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'الآيات: '
                    '${item.firstVerse}'
                    ' - '
                    '${item.lastVerse}',

                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 18),

                  LinearProgressIndicator(
                    value: (currentIndex + 1) /
                        quranStories.length,

                    color: storyGold,
                    backgroundColor: Colors.white24,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${currentIndex + 1}'
                    ' من '
                    '${quranStories.length}',

                    style: const TextStyle(
                      color: storyGold,
                    ),
                  ),
                ],
              ),
            ),

            section(
              'القصة',
              item.story,
              Icons.auto_stories,
            ),

            section(
              'الدروس والعبر المستفادة',
              item.lessons,
              Icons.lightbulb_outline,
            ),

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: storyGreen,
                foregroundColor: storyGold,

                padding: const EdgeInsets.all(17),

                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(18),
                ),
              ),

              icon: const Icon(Icons.menu_book),

              label: Text(
                showVerses
                    ? 'إخفاء الآيات القرآنية'
                    : 'عرض الآيات القرآنية',

                style: const TextStyle(
                  fontSize: 18,
                ),
              ),

              onPressed: () {
                setState(() {
                  showVerses = !showVerses;
                });
              },
            ),

            const SizedBox(height: 16),

            if (showVerses) versesCard(item),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: storyGreen,
                      foregroundColor: storyGold,

                      padding:
                          const EdgeInsets.all(16),
                    ),

                    onPressed: currentIndex > 0
                        ? () => changeStory(
                              currentIndex - 1,
                            )
                        : null,

                    child: const Text(
                      'السابقة',
                      style: TextStyle(fontSize: 17),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: storyGreen,
                      foregroundColor: storyGold,

                      padding:
                          const EdgeInsets.all(16),
                    ),

                    onPressed: currentIndex <
                            quranStories.length - 1
                        ? () => changeStory(
                              currentIndex + 1,
                            )
                        : null,

                    child: const Text(
                      'التالية',
                      style: TextStyle(fontSize: 17),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 26),

            const Icon(
              Icons.mosque,
              color: storyGreen,
              size: 44,
            ),

            const SizedBox(height: 8),

            const Text(
              'نور الإيمان',

              textAlign: TextAlign.center,

              style: TextStyle(
                color: storyGreen,
                fontWeight: FontWeight.bold,
                fontSize: 23,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'إعداد وإشراف: أبو سلسبيل',

              textAlign: TextAlign.center,

              style: TextStyle(
                color: storyGreen,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
