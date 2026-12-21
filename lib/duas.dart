import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const Color duaGreen = Color(0xFF064E3B);
const Color duaGold = Color(0xFFEAC76A);
const Color duaCream = Color(0xFFFFFBEE);

class DuaItem {
  final String id;
  final String title;
  final String text;
  final String source;

  const DuaItem(
    this.id,
    this.title,
    this.text,
    this.source,
  );
}

class DuaGroup {
  final String title;
  final IconData icon;
  final List<DuaItem> items;

  const DuaGroup(
    this.title,
    this.icon,
    this.items,
  );
}

const List<DuaGroup> duaGroups = [

  DuaGroup(
    'أدعية القرآن الكريم',
    Icons.menu_book,
    [
      DuaItem(
        'q1',
        'خير الدنيا والآخرة',
        'ربنا آتنا في الدنيا حسنة وفي الآخرة '
        'حسنة وقنا عذاب النار.',
        'سورة البقرة: 201.',
      ),

      DuaItem(
        'q2',
        'الثبات على الهداية',
        'ربنا لا تزغ قلوبنا بعد إذ هديتنا وهب '
        'لنا من لدنك رحمة إنك أنت الوهاب.',
        'سورة آل عمران: 8.',
      ),

      DuaItem(
        'q3',
        'طلب الرحمة والرشد',
        'ربنا آتنا من لدنك رحمة وهيئ لنا '
        'من أمرنا رشدًا.',
        'سورة الكهف: 10.',
      ),

      DuaItem(
        'q4',
        'طلب العلم',
        'رب زدني علمًا.',
        'سورة طه: 114.',
      ),

      DuaItem(
        'q5',
        'طلب العفو والمغفرة',
        'ربنا لا تؤاخذنا إن نسينا أو أخطأنا، '
        'ربنا ولا تحمل علينا إصرًا كما حملته '
        'على الذين من قبلنا، ربنا ولا تحملنا '
        'ما لا طاقة لنا به، واعف عنا واغفر لنا '
        'وارحمنا أنت مولانا فانصرنا على القوم الكافرين.',
        'من سورة البقرة: 286.',
      ),

      DuaItem(
        'q6',
        'الصبر والثبات',
        'ربنا أفرغ علينا صبرًا وثبت أقدامنا '
        'وانصرنا على القوم الكافرين.',
        'سورة البقرة: 250.',
      ),

      DuaItem(
        'q7',
        'النجاة من النار',
        'ربنا اصرف عنا عذاب جهنم إن عذابها '
        'كان غرامًا.',
        'سورة الفرقان: 65.',
      ),

      DuaItem(
        'q8',
        'الدعاء للمؤمنين',
        'ربنا اغفر لنا ولإخواننا الذين سبقونا '
        'بالإيمان ولا تجعل في قلوبنا غلًا '
        'للذين آمنوا ربنا إنك رؤوف رحيم.',
        'سورة الحشر: 10.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية الأنبياء',
    Icons.auto_stories,
    [
      DuaItem(
        'p1',
        'دعاء آدم وزوجه',
        'ربنا ظلمنا أنفسنا وإن لم تغفر لنا '
        'وترحمنا لنكونن من الخاسرين.',
        'سورة الأعراف: 23.',
      ),

      DuaItem(
        'p2',
        'دعاء نوح عليه السلام',
        'رب اغفر لي ولوالدي ولمن دخل بيتي '
        'مؤمنًا وللمؤمنين والمؤمنات.',
        'من سورة نوح: 28.',
      ),

      DuaItem(
        'p3',
        'دعاء إبراهيم عليه السلام',
        'رب اجعلني مقيم الصلاة ومن ذريتي '
        'ربنا وتقبل دعاء.',
        'سورة إبراهيم: 40.',
      ),

      DuaItem(
        'p4',
        'دعاء موسى عليه السلام',
        'رب اشرح لي صدري ويسر لي أمري '
        'واحلل عقدة من لساني يفقهوا قولي.',
        'سورة طه: 25-28.',
      ),

      DuaItem(
        'p5',
        'دعاء يونس عليه السلام',
        'لا إله إلا أنت سبحانك إني كنت '
        'من الظالمين.',
        'سورة الأنبياء: 87.',
      ),

      DuaItem(
        'p6',
        'دعاء أيوب عليه السلام',
        'أني مسني الضر وأنت أرحم الراحمين.',
        'من سورة الأنبياء: 83.',
      ),

      DuaItem(
        'p7',
        'دعاء زكريا عليه السلام',
        'رب لا تذرني فردًا وأنت خير الوارثين.',
        'سورة الأنبياء: 89.',
      ),

      DuaItem(
        'p8',
        'دعاء سليمان عليه السلام',
        'رب أوزعني أن أشكر نعمتك التي أنعمت '
        'علي وعلى والدي وأن أعمل صالحًا ترضاه '
        'وأدخلني برحمتك في عبادك الصالحين.',
        'سورة النمل: 19.',
      ),

      DuaItem(
        'p9',
        'دعاء يوسف عليه السلام',
        'فاطر السماوات والأرض أنت وليي في '
        'الدنيا والآخرة توفني مسلمًا وألحقني '
        'بالصالحين.',
        'من سورة يوسف: 101.',
      ),
    ],
  ),

  DuaGroup(
    'الأدعية النبوية',
    Icons.favorite,
    [
      DuaItem(
        's1',
        'طلب الهدى والتقى',
        'اللهم إني أسألك الهدى والتقى '
        'والعفاف والغنى.',
        'رواه مسلم 2721.',
      ),

      DuaItem(
        's2',
        'إصلاح الدين والدنيا',
        'اللهم أصلح لي ديني الذي هو عصمة '
        'أمري، وأصلح لي دنياي التي فيها '
        'معاشي، وأصلح لي آخرتي التي فيها '
        'معادي، واجعل الحياة زيادة لي في كل '
        'خير، واجعل الموت راحة لي من كل شر.',
        'رواه مسلم 2720.',
      ),

      DuaItem(
        's3',
        'الثبات على الدين',
        'يا مقلب القلوب ثبت قلبي على دينك.',
        'رواه الترمذي.',
      ),

      DuaItem(
        's4',
        'تصريف القلوب',
        'اللهم مصرف القلوب صرف قلوبنا '
        'على طاعتك.',
        'رواه مسلم 2654.',
      ),

      DuaItem(
        's5',
        'حب العبادة',
        'اللهم أعني على ذكرك وشكرك '
        'وحسن عبادتك.',
        'رواه أبو داود والنسائي.',
      ),

      DuaItem(
        's6',
        'تزكية النفس',
        'اللهم آت نفسي تقواها وزكها أنت '
        'خير من زكاها أنت وليها ومولاها.',
        'من حديث رواه مسلم 2722.',
      ),
    ],
  ),

  DuaGroup(
    'دعاء الاستخارة',
    Icons.mosque,
    [
      DuaItem(
        'ist1',
        'دعاء الاستخارة',
        'اللهم إني أستخيرك بعلمك، وأستقدرك '
        'بقدرتك، وأسألك من فضلك العظيم، فإنك '
        'تقدر ولا أقدر، وتعلم ولا أعلم، وأنت '
        'علام الغيوب.\n\n'
        'اللهم إن كنت تعلم أن هذا الأمر خير '
        'لي في ديني ومعاشي وعاقبة أمري، فاقدره '
        'لي ويسره لي، ثم بارك لي فيه.\n\n'
        'وإن كنت تعلم أن هذا الأمر شر لي في '
        'ديني ومعاشي وعاقبة أمري، فاصرفه عني '
        'واصرفني عنه، واقدر لي الخير حيث كان، '
        'ثم أرضني به.',
        'رواه البخاري 1166، ويسمي حاجته عند ذكر الأمر.',
      ),

      DuaItem(
        'ist2',
        'كيفية صلاة الاستخارة',
        'يصلي المسلم ركعتين من غير الفريضة، '
        'ثم يدعو بدعاء الاستخارة ويسمي حاجته.\n\n'
        'ويستشير أهل الخبرة ويأخذ بالأسباب '
        'المشروعة ويتوكل على الله.\n\n'
        'ولا يشترط أن يرى منامًا بعد الاستخارة.',
        'إرشادات مختصرة مستفادة من حديث جابر في صحيح البخاري.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية الشفاء',
    Icons.healing,
    [
      DuaItem(
        'heal1',
        'دعاء الشفاء',
        'اللهم رب الناس، أذهب البأس، اشف أنت '
        'الشافي، لا شفاء إلا شفاؤك، شفاء '
        'لا يغادر سقمًا.',
        'متفق عليه.',
      ),

      DuaItem(
        'heal2',
        'الرقية النبوية',
        'بسم الله أرقيك من كل شيء يؤذيك، '
        'من شر كل نفس أو عين حاسد، الله '
        'يشفيك، بسم الله أرقيك.',
        'رواه مسلم 2186.',
      ),

      DuaItem(
        'heal3',
        'الدعاء للمريض',
        'أسأل الله العظيم رب العرش العظيم '
        'أن يشفيك.',
        'رواه أبو داود والترمذي، ويقال سبع مرات.',
      ),

      DuaItem(
        'heal4',
        'عند الشعور بالألم',
        'ضع يدك على موضع الألم وقل:\n\n'
        'بسم الله، ثلاث مرات.\n\n'
        'ثم قل سبع مرات:\n\n'
        'أعوذ بالله وقدرته من شر ما أجد وأحاذر.',
        'رواه مسلم 2202.',
      ),

      DuaItem(
        'heal5',
        'الدعاء بالعافية',
        'اللهم ارزقني العافية في بدني، واشفني '
        'واشف مرضى المسلمين، وارزقنا الصبر '
        'والرضا والأجر.',
        'دعاء عام، وليس حديثًا نبويًا. ولا يغني الدعاء عن العلاج الطبي.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية الرزق',
    Icons.work,
    [
      DuaItem(
        'rizq1',
        'دعاء موسى لطلب الخير',
        'رب إني لما أنزلت إلي من خير فقير.',
        'سورة القصص: 24.',
      ),

      DuaItem(
        'rizq2',
        'الرزق الطيب',
        'اللهم إني أسألك علمًا نافعًا، '
        'ورزقًا طيبًا، وعملًا متقبلًا.',
        'رواه ابن ماجه.',
      ),

      DuaItem(
        'rizq3',
        'الكفاية بالحلال',
        'اللهم اكفني بحلالك عن حرامك، '
        'وأغنني بفضلك عمن سواك.',
        'رواه الترمذي.',
      ),

      DuaItem(
        'rizq4',
        'البركة في الرزق',
        'اللهم ارزقني رزقًا حلالًا طيبًا '
        'مباركًا فيه، وبارك لي فيما أعطيتني، '
        'وأعني على شكرك وحسن عبادتك.',
        'دعاء عام جائز، وليس حديثًا نبويًا.',
      ),

      DuaItem(
        'rizq5',
        'تيسير العمل',
        'اللهم يسر لي أسباب الرزق الحلال، '
        'وافتح لي أبواب فضلك، وارزقني القناعة '
        'والرضا بما قسمت لي.',
        'دعاء عام.',
      ),
    ],
  ),

  DuaGroup(
    'تفريج الهم والحزن',
    Icons.cloud,
    [
      DuaItem(
        'worry1',
        'الاستعاذة من الهم',
        'اللهم إني أعوذ بك من الهم والحزن، '
        'والعجز والكسل، والبخل والجبن، '
        'وضلع الدين وغلبة الرجال.',
        'رواه البخاري.',
      ),

      DuaItem(
        'worry2',
        'دعاء الكرب',
        'لا إله إلا الله العظيم الحليم، '
        'لا إله إلا الله رب العرش العظيم، '
        'لا إله إلا الله رب السماوات ورب '
        'الأرض ورب العرش الكريم.',
        'متفق عليه.',
      ),

      DuaItem(
        'worry3',
        'دعاء ذي النون',
        'لا إله إلا أنت سبحانك إني كنت '
        'من الظالمين.',
        'سورة الأنبياء: 87.',
      ),

      DuaItem(
        'worry4',
        'طلب الرحمة',
        'يا حي يا قيوم برحمتك أستغيث.',
        'رواه الترمذي.',
      ),

      DuaItem(
        'worry5',
        'عند المصيبة',
        'إنا لله وإنا إليه راجعون، اللهم '
        'أجرني في مصيبتي وأخلف لي خيرًا منها.',
        'رواه مسلم 918.',
      ),

      DuaItem(
        'worry6',
        'الاستعانة بالله',
        'اللهم رحمتك أرجو فلا تكلني إلى نفسي '
        'طرفة عين، وأصلح لي شأني كله، '
        'لا إله إلا أنت.',
        'رواه أبو داود.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية قضاء الدين',
    Icons.account_balance_wallet,
    [
      DuaItem(
        'debt1',
        'الكفاية بالحلال',
        'اللهم اكفني بحلالك عن حرامك، '
        'وأغنني بفضلك عمن سواك.',
        'رواه الترمذي.',
      ),

      DuaItem(
        'debt2',
        'الاستعاذة من الدين',
        'اللهم إني أعوذ بك من المأثم والمغرم.',
        'متفق عليه.',
      ),

      DuaItem(
        'debt3',
        'الدعاء بقضاء الدين',
        'اللهم رب السماوات ورب الأرض ورب العرش '
        'العظيم، ربنا ورب كل شيء، فالق الحب والنوى، '
        'ومنزل التوراة والإنجيل والفرقان، أعوذ '
        'بك من شر كل شيء أنت آخذ بناصيته.\n\n'
        'اللهم أنت الأول فليس قبلك شيء، وأنت '
        'الآخر فليس بعدك شيء، وأنت الظاهر فليس '
        'فوقك شيء، وأنت الباطن فليس دونك شيء، '
        'اقض عنا الدين وأغننا من الفقر.',
        'رواه مسلم 2713.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية الوالدين',
    Icons.family_restroom,
    [
      DuaItem(
        'parent1',
        'الرحمة بالوالدين',
        'رب ارحمهما كما ربياني صغيرًا.',
        'سورة الإسراء: 24.',
      ),

      DuaItem(
        'parent2',
        'المغفرة للوالدين',
        'ربنا اغفر لي ولوالدي وللمؤمنين '
        'يوم يقوم الحساب.',
        'سورة إبراهيم: 41.',
      ),

      DuaItem(
        'parent3',
        'حفظ الوالدين',
        'اللهم احفظ والدي، وألبسهما لباس '
        'الصحة والعافية، وبارك في أعمارهما '
        'على طاعتك، وأعني على برهما.',
        'دعاء عام.',
      ),

      DuaItem(
        'parent4',
        'للوالدين المتوفيين',
        'اللهم اغفر لوالدي وارحمهما، وأكرم '
        'نزلهما، ووسع مدخلهما، واجمعني بهما '
        'في جنات النعيم.',
        'دعاء عام للوالدين المسلمين المتوفيين.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية الأبناء والذرية',
    Icons.child_care,
    [
      DuaItem(
        'child1',
        'صلاح الأسرة',
        'ربنا هب لنا من أزواجنا وذرياتنا '
        'قرة أعين واجعلنا للمتقين إمامًا.',
        'سورة الفرقان: 74.',
      ),

      DuaItem(
        'child2',
        'طلب الذرية الطيبة',
        'رب هب لي من لدنك ذرية طيبة '
        'إنك سميع الدعاء.',
        'سورة آل عمران: 38.',
      ),

      DuaItem(
        'child3',
        'طلب الذرية الصالحة',
        'رب هب لي من الصالحين.',
        'سورة الصافات: 100.',
      ),

      DuaItem(
        'child4',
        'تحصين الأبناء',
        'أعيذكما بكلمات الله التامة من كل '
        'شيطان وهامة ومن كل عين لامة.',
        'رواه البخاري، وكان النبي ﷺ يعوذ الحسن والحسين.',
      ),

      DuaItem(
        'child5',
        'حفظ الأبناء',
        'اللهم احفظ أبنائي وبناتي، ووفقهم '
        'لطاعتك، وارزقهم العلم النافع والعمل '
        'الصالح، واجعلهم من أهل القرآن.',
        'دعاء عام.',
      ),
    ],
  ),

  DuaGroup(
    'التوبة والمغفرة',
    Icons.volunteer_activism,
    [
      DuaItem(
        'rep1',
        'سيد الاستغفار',
        'اللهم أنت ربي لا إله إلا أنت، خلقتني '
        'وأنا عبدك، وأنا على عهدك ووعدك ما '
        'استطعت، أعوذ بك من شر ما صنعت، '
        'أبوء لك بنعمتك علي، وأبوء لك بذنبي، '
        'فاغفر لي، فإنه لا يغفر الذنوب إلا أنت.',
        'رواه البخاري 6306.',
      ),

      DuaItem(
        'rep2',
        'طلب المغفرة',
        'اللهم إني ظلمت نفسي ظلمًا كثيرًا '
        'ولا يغفر الذنوب إلا أنت، فاغفر لي '
        'مغفرة من عندك وارحمني إنك أنت '
        'الغفور الرحيم.',
        'متفق عليه.',
      ),

      DuaItem(
        'rep3',
        'المغفرة لجميع الذنوب',
        'اللهم اغفر لي ذنبي كله، دقه وجله، '
        'وأوله وآخره، وعلانيته وسره.',
        'رواه مسلم 483.',
      ),

      DuaItem(
        'rep4',
        'الدعاء بالتوبة',
        'رب اغفر لي وتب علي إنك أنت '
        'التواب الرحيم.',
        'رواه أبو داود والترمذي.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية الميت',
    Icons.local_florist,
    [
      DuaItem(
        'dead1',
        'الدعاء للميت',
        'اللهم اغفر له وارحمه، وعافه واعف '
        'عنه، وأكرم نزله، ووسع مدخله، واغسله '
        'بالماء والثلج والبرد، ونقه من الخطايا '
        'كما نقيت الثوب الأبيض من الدنس، وأبدله '
        'دارًا خيرًا من داره، وأهلًا خيرًا من '
        'أهله، وزوجًا خيرًا من زوجه، وأدخله '
        'الجنة، وأعذه من عذاب القبر أو من '
        'عذاب النار.',
        'رواه مسلم 963.',
      ),

      DuaItem(
        'dead2',
        'الدعاء للأحياء والأموات',
        'اللهم اغفر لحينا وميتنا وشاهدنا وغائبنا '
        'وصغيرنا وكبيرنا وذكرنا وأنثانا، اللهم '
        'من أحييته منا فأحيه على الإسلام، ومن '
        'توفيته منا فتوفه على الإيمان.',
        'من دعاء الجنازة، رواه أبو داود والترمذي.',
      ),

      DuaItem(
        'dead3',
        'الدعاء عند زيارة القبور',
        'السلام عليكم أهل الديار من المؤمنين '
        'والمسلمين، وإنا إن شاء الله للاحقون، '
        'أسأل الله لنا ولكم العافية.',
        'رواه مسلم 975.',
      ),

      DuaItem(
        'dead4',
        'طلب التثبيت للميت',
        'اللهم اغفر له وثبته عند السؤال، '
        'وارحمه برحمتك يا أرحم الراحمين.',
        'دعاء عام، وأصل الدعاء بالتثبيت بعد الدفن رواه أبو داود.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية السفر',
    Icons.directions_car,
    [
      DuaItem(
        'travel1',
        'دعاء السفر',
        'الله أكبر، الله أكبر، الله أكبر.\n\n'
        'سبحان الذي سخر لنا هذا وما كنا له '
        'مقرنين وإنا إلى ربنا لمنقلبون.\n\n'
        'اللهم إنا نسألك في سفرنا هذا البر '
        'والتقوى ومن العمل ما ترضى، اللهم '
        'هون علينا سفرنا هذا واطو عنا بعده، '
        'اللهم أنت الصاحب في السفر والخليفة '
        'في الأهل، اللهم إني أعوذ بك من وعثاء '
        'السفر وكآبة المنظر وسوء المنقلب '
        'في المال والأهل.',
        'رواه مسلم 1342.',
      ),

      DuaItem(
        'travel2',
        'العودة من السفر',
        'آيبون تائبون عابدون لربنا حامدون.',
        'تزاد على دعاء السفر عند الرجوع، رواه مسلم.',
      ),

      DuaItem(
        'travel3',
        'توديع المسافر',
        'أستودع الله دينك وأمانتك وخواتيم عملك.',
        'رواه أبو داود والترمذي.',
      ),

      DuaItem(
        'travel4',
        'عند النزول بمكان',
        'أعوذ بكلمات الله التامات من شر ما خلق.',
        'رواه مسلم 2708.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية المطر',
    Icons.water_drop,
    [
      DuaItem(
        'rain1',
        'عند نزول المطر',
        'اللهم صيبًا نافعًا.',
        'رواه البخاري 1032.',
      ),

      DuaItem(
        'rain2',
        'بعد نزول المطر',
        'مطرنا بفضل الله ورحمته.',
        'متفق عليه.',
      ),

      DuaItem(
        'rain3',
        'عند شدة المطر',
        'اللهم حوالينا ولا علينا، اللهم على '
        'الآكام والظراب وبطون الأودية '
        'ومنابت الشجر.',
        'متفق عليه.',
      ),

      DuaItem(
        'rain4',
        'طلب الغيث',
        'اللهم أغثنا، اللهم أغثنا، اللهم أغثنا.',
        'متفق عليه في حديث الاستسقاء.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية الصيام',
    Icons.nights_stay,
    [
      DuaItem(
        'fast1',
        'عند الإفطار',
        'ذهب الظمأ وابتلت العروق وثبت '
        'الأجر إن شاء الله.',
        'رواه أبو داود 2357.',
      ),

      DuaItem(
        'fast2',
        'الدعاء لمن قدم الإفطار',
        'أفطر عندكم الصائمون، وأكل طعامكم '
        'الأبرار، وصلت عليكم الملائكة.',
        'رواه أبو داود.',
      ),

      DuaItem(
        'fast3',
        'طلب قبول الصيام',
        'اللهم تقبل صيامنا وقيامنا وصالح '
        'أعمالنا، واغفر لنا ولوالدينا '
        'ولجميع المسلمين.',
        'دعاء عام، لا يختص بوقت أو عدد مأثور.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية ليلة القدر',
    Icons.star,
    [
      DuaItem(
        'night1',
        'دعاء ليلة القدر',
        'اللهم إنك عفو تحب العفو فاعف عني.',
        'رواه الترمذي عن عائشة رضي الله عنها.',
      ),

      DuaItem(
        'night2',
        'طلب الرحمة والمغفرة',
        'اللهم اغفر لي ولوالدي ولأهلي '
        'ولجميع المسلمين، وارزقني رحمتك '
        'وعفوك ورضاك.',
        'دعاء عام، وليس دعاء مخصوصًا بليلة القدر.',
      ),

      DuaItem(
        'night3',
        'طلب القبول',
        'اللهم تقبل منا الصلاة والصيام '
        'والقيام وقراءة القرآن، واجعل أعمالنا '
        'خالصة لوجهك الكريم.',
        'دعاء عام.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية يوم عرفة',
    Icons.landscape,
    [
      DuaItem(
        'arafa1',
        'التهليل يوم عرفة',
        'لا إله إلا الله وحده لا شريك له، '
        'له الملك وله الحمد وهو على كل شيء قدير.',
        'ورد في حديث خير الدعاء دعاء يوم عرفة عند الترمذي.',
      ),

      DuaItem(
        'arafa2',
        'طلب خير الدنيا والآخرة',
        'ربنا آتنا في الدنيا حسنة وفي '
        'الآخرة حسنة وقنا عذاب النار.',
        'سورة البقرة: 201، دعاء عام.',
      ),

      DuaItem(
        'arafa3',
        'طلب العتق من النار',
        'اللهم اغفر ذنوبنا، وتقبل توبتنا، '
        'واكتبنا من عتقائك من النار، وارزقنا '
        'الفردوس الأعلى برحمتك.',
        'دعاء عام، دون تخصيص صيغة مأثورة.',
      ),
    ],
  ),

  DuaGroup(
    'أدعية السجود',
    Icons.self_improvement,
    [
      DuaItem(
        'sujud1',
        'تسبيح السجود',
        'سبحان ربي الأعلى.',
        'رواه مسلم.',
      ),

      DuaItem(
        'sujud2',
        'التسبيح والاستغفار',
        'سبحانك اللهم ربنا وبحمدك، '
        'اللهم اغفر لي.',
        'متفق عليه.',
      ),

      DuaItem(
        'sujud3',
        'تعظيم الله',
        'سبوح قدوس رب الملائكة والروح.',
        'رواه مسلم 487.',
      ),

      DuaItem(
        'sujud4',
        'طلب المغفرة',
        'اللهم اغفر لي ذنبي كله، دقه '
        'وجله، وأوله وآخره، وعلانيته وسره.',
        'رواه مسلم 483.',
      ),

      DuaItem(
        'sujud5',
        'الاستعاذة برضا الله',
        'اللهم أعوذ برضاك من سخطك، '
        'وبمعافاتك من عقوبتك، وأعوذ بك '
        'منك، لا أحصي ثناء عليك، أنت '
        'كما أثنيت على نفسك.',
        'رواه مسلم 486.',
      ),
    ],
  ),

  DuaGroup(
    'الحفظ والاستعاذة',
    Icons.shield,
    [
      DuaItem(
        'safe1',
        'الاستعاذة من الشر',
        'أعوذ بكلمات الله التامات من شر ما خلق.',
        'رواه مسلم.',
      ),

      DuaItem(
        'safe2',
        'الحفظ من الضرر',
        'بسم الله الذي لا يضر مع اسمه شيء '
        'في الأرض ولا في السماء وهو السميع العليم.',
        'رواه أبو داود والترمذي، ثلاث مرات صباحًا ومساءً.',
      ),

      DuaItem(
        'safe3',
        'الاستعاذة من الفتن',
        'اللهم إني أعوذ بك من عذاب جهنم، '
        'ومن عذاب القبر، ومن فتنة المحيا '
        'والممات، ومن شر فتنة المسيح الدجال.',
        'رواه مسلم 588.',
      ),

      DuaItem(
        'safe4',
        'الاستعاذة من زوال النعمة',
        'اللهم إني أعوذ بك من زوال نعمتك، '
        'وتحول عافيتك، وفجاءة نقمتك، '
        'وجميع سخطك.',
        'رواه مسلم 2739.',
      ),

      DuaItem(
        'safe5',
        'الاستعاذة من الشياطين',
        'رب أعوذ بك من همزات الشياطين '
        'وأعوذ بك رب أن يحضرون.',
        'سورة المؤمنون: 97-98.',
      ),
    ],
  ),

  DuaGroup(
    'جوامع الدعاء',
    Icons.auto_awesome,
    [
      DuaItem(
        'all1',
        'طلب الخير كله',
        'اللهم إني أسألك من الخير كله عاجله '
        'وآجله ما علمت منه وما لم أعلم، وأعوذ '
        'بك من الشر كله عاجله وآجله ما علمت '
        'منه وما لم أعلم.\n\n'
        'اللهم إني أسألك من خير ما سألك عبدك '
        'ونبيك، وأعوذ بك من شر ما عاذ به '
        'عبدك ونبيك.\n\n'
        'اللهم إني أسألك الجنة وما قرب إليها '
        'من قول أو عمل، وأعوذ بك من النار '
        'وما قرب إليها من قول أو عمل، وأسألك '
        'أن تجعل كل قضاء قضيته لي خيرًا.',
        'رواه ابن ماجه 3846.',
      ),

      DuaItem(
        'all2',
        'العفو والعافية',
        'اللهم إني أسألك العفو والعافية '
        'في الدنيا والآخرة، اللهم إني أسألك '
        'العفو والعافية في ديني ودنياي وأهلي '
        'ومالي، اللهم استر عوراتي وآمن روعاتي، '
        'اللهم احفظني من بين يدي ومن خلفي '
        'وعن يميني وعن شمالي ومن فوقي، '
        'وأعوذ بعظمتك أن أغتال من تحتي.',
        'رواه أبو داود وابن ماجه.',
      ),

      DuaItem(
        'all3',
        'الهداية والسداد',
        'اللهم اهدني وسددني.',
        'رواه مسلم 2725.',
      ),

      DuaItem(
        'all4',
        'صلاح القلب والعمل',
        'اللهم ارزقنا قلوبًا سليمة، وألسنة '
        'صادقة، وأعمالًا صالحة متقبلة، '
        'وحسن الخاتمة، والفوز بالجنة '
        'والنجاة من النار.',
        'دعاء عام، وليس حديثًا نبويًا.',
      ),
    ],
  ),
];

class DuasPage extends StatefulWidget {
  const DuasPage({super.key});

  @override
  State<DuasPage> createState() =>
      _DuasPageState();
}

class _DuasPageState extends State<DuasPage> {

  final Set<String> favorites = {};

  String search = '';

  bool favoriteMode = false;
  bool ready = false;

  SharedPreferences? prefs;

  List<DuaItem> get allDuas =>
      duaGroups.expand((g) => g.items).toList();

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    try {
      prefs = await SharedPreferences.getInstance();

      favorites.addAll(
        prefs?.getStringList('favorite_duas_v1') ?? [],
      );
    } catch (_) {
      prefs = null;
    }

    if (mounted) {
      setState(() => ready = true);

      if (prefs == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'تعذر تشغيل الحفظ الدائم للمفضلة.',
            ),
          ),
        );
      }
    }
  }

  Future<void> toggleFavorite(String id) async {

    if (!ready) return;

    setState(() {
      if (favorites.contains(id)) {
        favorites.remove(id);
      } else {
        favorites.add(id);
      }
    });

    try {
      await prefs?.setStringList(
        'favorite_duas_v1',
        favorites.toList(),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذر حفظ المفضلة'),
          ),
        );
      }
    }
  }

  String normalize(String value) {
    return value
        .replaceAll(RegExp(r'[\u064B-\u065F]'), '')
        .replaceAll(RegExp(r'[أإآ]'), 'ا')
        .replaceAll('ى', 'ي');
  }

  Future<void> openReader(
    List<DuaItem> items,
    int index,
  ) async {

    await Navigator.push(
      context,

      MaterialPageRoute(
        builder: (_) => DuaReader(
          items: items,
          initialIndex: index,
          favorites: favorites,
          onFavorite: toggleFavorite,
        ),
      ),
    );

    if (mounted) {
      setState(() {});
    }
  }

  Widget duaTile(
    List<DuaItem> items,
    int index,
  ) {

    final item = items[index];

    return Card(
      color: Colors.white,

      margin: const EdgeInsets.only(bottom: 10),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),

        side: const BorderSide(
          color: duaGold,
        ),
      ),

      child: ListTile(
        leading: const Icon(
          Icons.menu_book,
          color: duaGreen,
        ),

        title: Text(
          item.title,

          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: duaGreen,
            fontSize: 18,
          ),
        ),

        subtitle: Text(
          item.text,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),

        trailing: IconButton(
          onPressed: () => toggleFavorite(item.id),

          icon: Icon(
            favorites.contains(item.id)
                ? Icons.favorite
                : Icons.favorite_border,

            color: favorites.contains(item.id)
                ? Colors.red
                : duaGreen,
          ),
        ),

        onTap: () => openReader(items, index),
      ),
    );
  }

  Widget categoryCard(DuaGroup group) {

    return Card(
      color: Colors.white,
      elevation: 2,

      margin: const EdgeInsets.only(bottom: 12),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),

        side: const BorderSide(
          color: duaGold,
        ),
      ),

      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: duaGreen,

          child: Icon(
            group.icon,
            color: duaGold,
          ),
        ),

        title: Text(
          group.title,

          style: const TextStyle(
            color: duaGreen,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          'عدد الأدعية: ${group.items.length}',
        ),

        childrenPadding: const EdgeInsets.all(10),

        children: List.generate(
          group.items.length,
          (index) => duaTile(group.items, index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final keyword = normalize(search);

    final results = allDuas.where((item) {

      final matches =
          normalize(item.title).contains(keyword) ||
          normalize(item.text).contains(keyword) ||
          normalize(item.source).contains(keyword);

      return matches &&
          (!favoriteMode ||
              favorites.contains(item.id));

    }).toList();

    return Scaffold(
      backgroundColor: duaCream,

      appBar: AppBar(
        backgroundColor: duaGreen,
        foregroundColor: duaGold,
        centerTitle: true,

        title: Text(
          favoriteMode
              ? 'الأدعية المفضلة'
              : 'مكتبة الأدعية',
        ),

        actions: [
          IconButton(
            tooltip: 'المفضلة',

            icon: Icon(
              favoriteMode
                  ? Icons.favorite
                  : Icons.favorite_border,
            ),

            onPressed: () {
              setState(() {
                favoriteMode = !favoriteMode;
              });
            },
          ),
        ],
      ),

      body: !ready
          ? const Center(
              child: CircularProgressIndicator(
                color: duaGreen,
              ),
            )
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.all(14),

                children: [

                  Container(
                    padding: const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          duaGreen,
                          Color(0xFF087659),
                        ],
                      ),

                      borderRadius:
                          BorderRadius.circular(24),

                      border: Border.all(
                        color: duaGold,
                        width: 2,
                      ),
                    ),

                    child: Column(
                      children: [

                        const Icon(
                          Icons.volunteer_activism,
                          color: duaGold,
                          size: 55,
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          'الدعاء عبادة',

                          style: TextStyle(
                            color: duaGold,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          '﴿ ادْعُونِي أَسْتَجِبْ لَكُمْ ﴾',

                          textAlign: TextAlign.center,

                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            height: 1.8,
                          ),
                        ),

                        const Text(
                          'غافر: ٦٠',

                          style: TextStyle(
                            color: duaGold,
                          ),
                        ),

                        const SizedBox(height: 14),

                        Text(
                          '${duaGroups.length} قسمًا'
                          ' • '
                          '${allDuas.length} مدخلًا',

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          'المفضلة: ${favorites.length}',

                          style: const TextStyle(
                            color: duaGold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  TextField(
                    onChanged: (value) {
                      setState(() {
                        search = value.trim();
                      });
                    },

                    decoration: InputDecoration(
                      hintText: 'ابحث عن دعاء...',

                      prefixIcon: const Icon(
                        Icons.search,
                        color: duaGreen,
                      ),

                      filled: true,
                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(18),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  if (search.isEmpty &&
                      !favoriteMode)

                    ...duaGroups.map(categoryCard)

                  else if (results.isEmpty)

                    Padding(
                      padding: const EdgeInsets.all(24),

                      child: Text(
                        favoriteMode
                            ? 'لا توجد أدعية مطابقة في المفضلة'
                            : 'لا توجد نتائج مطابقة',

                        textAlign: TextAlign.center,

                        style: const TextStyle(
                          color: duaGreen,
                          fontSize: 18,
                        ),
                      ),
                    )

                  else
                    ...List.generate(
                      results.length,
                      (index) => duaTile(results, index),
                    ),

                  const SizedBox(height: 24),

                  const Icon(
                    Icons.mosque,
                    color: duaGreen,
                    size: 44,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'نور الإيمان',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: duaGreen,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Text(
                    'إعداد وإشراف: أبو سلسبيل',

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      color: duaGreen,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }
}

class DuaReader extends StatefulWidget {

  final List<DuaItem> items;

  final int initialIndex;

  final Set<String> favorites;

  final Future<void> Function(String) onFavorite;

  const DuaReader({
    super.key,
    required this.items,
    required this.initialIndex,
    required this.favorites,
    required this.onFavorite,
  });

  @override
  State<DuaReader> createState() =>
      _DuaReaderState();
}

class _DuaReaderState extends State<DuaReader> {

  late int currentIndex;

  double fontSize = 25;

  final ScrollController controller =
      ScrollController();

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void changeDua(int index) {

    if (index < 0 || index >= widget.items.length) {
      return;
    }

    setState(() {
      currentIndex = index;
    });

    if (controller.hasClients) {
      controller.jumpTo(0);
    }
  }

  Future<void> copyDua(DuaItem item) async {

    await Clipboard.setData(
      ClipboardData(
        text: '${item.title}\n\n'
            '${item.text}\n\n'
            '${item.source}',
      ),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: duaGreen,

          content: Text(
            'تم نسخ الدعاء بنجاح',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final item = widget.items[currentIndex];

    final saved = widget.favorites.contains(item.id);

    return Scaffold(
      backgroundColor: duaCream,

      appBar: AppBar(
        backgroundColor: duaGreen,
        foregroundColor: duaGold,

        title: const Text('قراءة الدعاء'),

        actions: [

          IconButton(
            tooltip: 'تكبير الخط',
            icon: const Icon(Icons.add),

            onPressed: () {
              if (fontSize < 43) {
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
        ],
      ),

      body: SafeArea(
        child: ListView(
          controller: controller,

          padding: const EdgeInsets.all(16),

          children: [

            Container(
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: duaGreen,

                borderRadius:
                    BorderRadius.circular(24),

                border: Border.all(
                  color: duaGold,
                  width: 2,
                ),
              ),

              child: Column(
                children: [

                  const Icon(
                    Icons.volunteer_activism,
                    color: duaGold,
                    size: 52,
                  ),

                  const SizedBox(height: 14),

                  Text(
                    item.title,

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      color: duaGold,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  LinearProgressIndicator(
                    value: (currentIndex + 1) /
                        widget.items.length,

                    color: duaGold,
                    backgroundColor: Colors.white24,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${currentIndex + 1}'
                    ' من ${widget.items.length}',

                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius:
                    BorderRadius.circular(22),

                border: Border.all(
                  color: duaGold,
                  width: 1.5,
                ),
              ),

              child: Column(
                children: [

                  const Icon(
                    Icons.format_quote,
                    size: 42,
                    color: duaGold,
                  ),

                  const SizedBox(height: 12),

                  SelectableText(
                    item.text,

                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: fontSize,
                      color: duaGreen,
                      height: 2,
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Divider(
                    color: duaGold,
                    thickness: 1.5,
                  ),

                  const SizedBox(height: 10),

                  const Icon(
                    Icons.library_books,
                    color: duaGreen,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    item.source,

                    textAlign: TextAlign.center,

                    style: const TextStyle(
                      color: Color(0xFF735717),
                      fontSize: 17,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Row(
              children: [

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: duaGreen,
                      foregroundColor: duaGold,

                      padding:
                          const EdgeInsets.all(15),
                    ),

                    icon: const Icon(Icons.copy),

                    label: const Text('نسخ'),

                    onPressed: () => copyDua(item),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: duaGreen,
                      foregroundColor: duaGold,

                      padding:
                          const EdgeInsets.all(15),
                    ),

                    icon: Icon(
                      saved
                          ? Icons.favorite
                          : Icons.favorite_border,

                      color: saved
                          ? Colors.redAccent
                          : duaGold,
                    ),

                    label: Text(
                      saved ? 'محفوظ' : 'المفضلة',
                    ),

                    onPressed: () async {
                      await widget.onFavorite(item.id);

                      if (mounted) {
                        setState(() {});
                      }
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Row(
              children: [

                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: duaGreen,

                      side: const BorderSide(
                        color: duaGreen,
                      ),

                      padding:
                          const EdgeInsets.all(16),
                    ),

                    onPressed: currentIndex > 0
                        ? () => changeDua(
                              currentIndex - 1,
                            )
                        : null,

                    child: const Text(
                      'السابق',

                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: duaGreen,

                      side: const BorderSide(
                        color: duaGreen,
                      ),

                      padding:
                          const EdgeInsets.all(16),
                    ),

                    onPressed:
                        currentIndex <
                                widget.items.length - 1
                            ? () => changeDua(
                                  currentIndex + 1,
                                )
                            : null,

                    child: const Text(
                      'التالي',

                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Icon(
              Icons.mosque,
              color: duaGreen,
              size: 44,
            ),

            const SizedBox(height: 10),

            const Text(
              'نور الإيمان',

              textAlign: TextAlign.center,

              style: TextStyle(
                color: duaGreen,
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              'إعداد وإشراف: أبو سلسبيل',

              textAlign: TextAlign.center,

              style: TextStyle(
                color: duaGreen,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
