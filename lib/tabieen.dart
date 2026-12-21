import 'package:flutter/material.dart';

const Color tabGreen = Color(0xFF064E3B);
const Color tabGold = Color(0xFFEAC76A);
const Color tabCream = Color(0xFFFFFBEE);

class Biography {
  final String name;
  final String title;
  final String story;
  final String lesson;
  final String source;

  const Biography(
    this.name,
    this.title,
    this.story,
    this.lesson,
    this.source,
  );
}

const List<Biography> tabieen = [

  Biography(
    'أويس القرني',
    'البار بأمه',
    'هو أويس بن عامر القرني، من أهل اليمن، ومن كبار التابعين.\n\n'
    'عاش في زمن النبي ﷺ ولكنه لم يلقه، واشتهر ببره بأمه وإخلاصه لله.\n\n'
    'وقد أخبر النبي ﷺ عمر بن الخطاب رضي الله عنه بأن أويسًا سيأتي مع أهل اليمن، وذكر له من صفاته أنه كان به برص فبرئ منه إلا موضعًا يسيرًا.\n\n'
    'وأخبر النبي ﷺ أنه لو أقسم على الله لأبره، وأرشد عمر إلى أن يطلب منه الاستغفار إذا استطاع.\n\n'
    'وكان عمر يسأل عنه القادمين من اليمن حتى لقيه، فتحقق من صفاته وطلب منه أن يستغفر له، فاستغفر له.\n\n'
    'وقد عرض عليه عمر أن يكتب له إلى عامل الكوفة، لكنه فضل أن يكون بين عامة الناس بعيدًا عن الشهرة.',
    'بر الوالدين، والإخلاص، والتواضع، والبعد عن طلب الشهرة، وأن قيمة الإنسان بتقواه لا بمكانته بين الناس.',
    'صحيح مسلم، كتاب فضائل الصحابة، باب من فضائل أويس القرني، حديث 2542.',
  ),

  Biography(
    'الحسن البصري',
    'العالم الواعظ',
    'هو الحسن بن أبي الحسن البصري، ولد في المدينة المنورة سنة 21 للهجرة.\n\n'
    'نشأ في بيئة قريبة من عصر الصحابة، ثم أصبح من كبار علماء البصرة وأشهر وعاظها.\n\n'
    'عرف بالعلم والزهد وقوة البيان، وكان يذكر الناس بالموت والآخرة ويدعوهم إلى محاسبة أنفسهم.\n\n'
    'وكان يجمع بين تعليم الأحكام الشرعية وتربية القلوب، فلم يكن العلم عنده مجرد حفظ للمعلومات، بل طريقًا إلى العمل الصالح.\n\n'
    'وكان لمجالسه أثر كبير في انتشار العلم والموعظة في البصرة.\n\n'
    'توفي سنة 110 للهجرة.',
    'محاسبة النفس، واغتنام العمر، والعمل بالعلم، والاستعداد للآخرة.',
    'سير أعلام النبلاء للذهبي، ترجمة الحسن البصري؛ الطبقات الكبرى لابن سعد.',
  ),

  Biography(
    'سعيد بن المسيب',
    'فقيه المدينة',
    'هو سعيد بن المسيب المخزومي، من كبار علماء التابعين وأحد فقهاء المدينة السبعة.\n\n'
    'ولد في خلافة عمر بن الخطاب رضي الله عنه، وأخذ العلم عن عدد من كبار الصحابة.\n\n'
    'وكان من أكثر الناس معرفة بأقضية عمر بن الخطاب، واحتفظ بعلم كثير من علماء الصحابة.\n\n'
    'وتزوج ابنة أبي هريرة رضي الله عنه وروى عنه أحاديث كثيرة.\n\n'
    'اشتهر بالمحافظة على الصلاة والحرص على العلم والزهد في الدنيا، وكان الناس يرجعون إليه في المسائل الفقهية.\n\n'
    'توفي سنة 94 للهجرة على المشهور.',
    'المداومة على العبادة، والحرص على طلب العلم، والاستقلال عن مطامع الدنيا.',
    'سير أعلام النبلاء للذهبي، ترجمة سعيد بن المسيب؛ الطبقات الكبرى لابن سعد.',
  ),

  Biography(
    'سعيد بن جبير',
    'العالم الصابر',
    'كان سعيد بن جبير من كبار علماء التفسير والفقه، ومن أشهر تلاميذ عبد الله بن عباس رضي الله عنهما.\n\n'
    'اهتم بالقرآن الكريم وتفسيره، ونقل علمًا كثيرًا عن الصحابة.\n\n'
    'وكان من علماء الكوفة الذين يرجع إليهم الناس في الأحكام وفهم كتاب الله.\n\n'
    'وشهدت حياته أحداثًا سياسية شديدة، وانتهت بمقتله على يد الحجاج بن يوسف سنة 95 للهجرة على المشهور.\n\n'
    'وبقي علمه محفوظًا في كتب الحديث والتفسير، وانتفع به المسلمون بعد وفاته.',
    'الصبر على المحن، والثبات، وأهمية تعلم القرآن وتعليمه.',
    'سير أعلام النبلاء للذهبي، ترجمة سعيد بن جبير؛ البداية والنهاية لابن كثير.',
  ),

  Biography(
    'عمر بن عبد العزيز',
    'الخليفة العادل',
    'هو عمر بن عبد العزيز بن مروان، ولد سنة 61 للهجرة على المشهور.\n\n'
    'نشأ محبًا للعلم، وتعلم على أيدي علماء المدينة، ثم تولى إمارتها قبل أن يصبح خليفة للمسلمين سنة 99 للهجرة.\n\n'
    'وحين تولى الخلافة اهتم بإقامة العدل ورد المظالم وحفظ أموال المسلمين.\n\n'
    'وكان من أعماله المهمة توجيه العلماء إلى جمع الحديث النبوي وكتابته، خوفًا من ضياع العلم بوفاة العلماء.\n\n'
    'واشتهرت خلافته القصيرة بالإصلاح والحرص على مصالح الناس.\n\n'
    'توفي سنة 101 للهجرة.',
    'العدل في المسؤولية، وحفظ المال العام، والزهد، وخدمة الناس، والعناية بالسنة النبوية.',
    'سير أعلام النبلاء للذهبي؛ صحيح البخاري، كتاب العلم، باب كيف يقبض العلم، في ذكر كتابه إلى أبي بكر بن حزم.',
  ),

  Biography(
    'محمد بن سيرين',
    'الإمام الورع',
    'هو محمد بن سيرين الأنصاري مولاهم، من أشهر علماء البصرة في عصر التابعين.\n\n'
    'ولد في خلافة عثمان بن عفان رضي الله عنه، وأخذ العلم عن عدد من الصحابة.\n\n'
    'اشتهر بالفقه والحديث والورع والتثبت في نقل الأخبار، وكان يؤكد أهمية معرفة حال من يؤخذ عنه العلم.\n\n'
    'ومن كلامه المشهور: إن هذا العلم دين فانظروا عمن تأخذون دينكم.\n\n'
    'كما اشتهر بتعبير الرؤى، ولكن لا يصح نسبة كل ما يتداوله الناس من كتب تفسير الأحلام إليه.\n\n'
    'توفي سنة 110 للهجرة.',
    'التثبت من الأخبار، والأمانة في نقل العلم، والورع، واختيار العلماء الثقات.',
    'مقدمة صحيح مسلم؛ سير أعلام النبلاء للذهبي، ترجمة محمد بن سيرين.',
  ),

  Biography(
    'عطاء بن أبي رباح',
    'فقيه مكة',
    'كان عطاء بن أبي رباح من كبار علماء مكة المكرمة ومفتيها.\n\n'
    'أخذ العلم عن عدد من الصحابة، ومنهم عبد الله بن عباس رضي الله عنهما.\n\n'
    'واشتهر بعلمه بمناسك الحج وأحكام الحرم، وكان الناس يقصدونه ليسألوه عن عباداتهم ومعاملاتهم.\n\n'
    'ارتفعت منزلته بالعلم والتقوى حتى أصبح مرجعًا لكثير من طلاب العلم.\n\n'
    'وكانت حياته مثالًا على أن مكانة الإنسان الحقيقية بما يحمله من علم وعمل صالح.',
    'فضل العلم، والتواضع، وخدمة الناس، وعدم احتقار أحد بسبب أصله أو مظهره.',
    'سير أعلام النبلاء للذهبي، ترجمة عطاء بن أبي رباح؛ الطبقات الكبرى لابن سعد.',
  ),

  Biography(
    'عروة بن الزبير',
    'الصابر على البلاء',
    'هو عروة بن الزبير بن العوام، وأمه أسماء بنت أبي بكر رضي الله عنهم.\n\n'
    'نشأ في بيت علم وفضل، وكانت خالته أم المؤمنين عائشة رضي الله عنها، فأخذ عنها علمًا كثيرًا.\n\n'
    'كان من كبار فقهاء المدينة، ومن العلماء الذين اعتنوا بأخبار السيرة النبوية.\n\n'
    'وذكرت كتب التراجم أنه ابتلي بمرض أصاب قدمه فاحتاج الأطباء إلى قطعها، وابتلي كذلك بفقد أحد أبنائه.\n\n'
    'وقد اشتهر بصبره واحتسابه واستحضار نعم الله عند وقوع البلاء.',
    'الصبر عند المصائب، وشكر الله على النعم الباقية، والحرص على طلب العلم.',
    'سير أعلام النبلاء للذهبي، ترجمة عروة بن الزبير؛ البداية والنهاية لابن كثير.',
  ),

  Biography(
    'طاووس بن كيسان',
    'عالم اليمن',
    'كان طاووس بن كيسان من كبار علماء التابعين في اليمن.\n\n'
    'أخذ العلم عن عبد الله بن عباس وغيره من الصحابة رضي الله عنهم.\n\n'
    'واشتهر بالفقه والعبادة والزهد، وكان من العلماء الذين لا يغترون بمظاهر الدنيا.\n\n'
    'وقد نقل عنه تلاميذه علمًا كثيرًا في التفسير والأحكام الشرعية.\n\n'
    'وكان من أبرز علماء مدرسة ابن عباس، وانتفع بعلمه أهل اليمن وغيرهم.',
    'طلب العلم، والاستقامة، والزهد فيما لا ينفع، والتواضع.',
    'سير أعلام النبلاء للذهبي، ترجمة طاووس بن كيسان.',
  ),

  Biography(
    'عامر الشعبي',
    'صاحب الذاكرة القوية',
    'هو عامر بن شراحيل الشعبي، من كبار علماء الكوفة.\n\n'
    'أدرك عددًا كبيرًا من الصحابة، وأخذ عنهم الحديث والعلم.\n\n'
    'اشتهر بقوة الحفظ وسعة الاطلاع ومعرفة أخبار العرب والفقه والحديث.\n\n'
    'وكان من العلماء الذين يجمعون بين المعرفة وحسن البيان، وتولى القضاء في فترة من حياته.\n\n'
    'وقد روى عنه كثير من المحدثين، وانتشر علمه في مختلف الأمصار.',
    'الاجتهاد في تحصيل العلم، واستثمار قوة الذاكرة، وحسن التعامل مع الناس.',
    'سير أعلام النبلاء للذهبي، ترجمة عامر الشعبي؛ الطبقات الكبرى لابن سعد.',
  ),

  Biography(
    'إبراهيم النخعي',
    'فقيه العراق',
    'كان إبراهيم بن يزيد النخعي من كبار فقهاء الكوفة.\n\n'
    'تلقى العلم عن تلاميذ عبد الله بن مسعود رضي الله عنه، ومنهم علقمة والأسود.\n\n'
    'وكان معروفًا بدقة الفهم ومعرفة الأحكام والاستفادة من آثار الصحابة.\n\n'
    'وأصبح علمه من الأسس المهمة لمدرسة الفقه في العراق.\n\n'
    'ونقل عنه تلاميذه آراء فقهية كثيرة في العبادات والمعاملات.',
    'أهمية فهم النصوص، والتعلم على أيدي العلماء، والتواضع في الفتوى.',
    'سير أعلام النبلاء للذهبي، ترجمة إبراهيم النخعي.',
  ),

  Biography(
    'محمد بن شهاب الزهري',
    'من رواد تدوين السنة',
    'هو محمد بن مسلم بن عبيد الله المعروف بابن شهاب الزهري.\n\n'
    'طلب العلم من علماء المدينة، وأخذ عن عدد من الصحابة وكبار التابعين.\n\n'
    'واشتهر بقوة الحفظ وكثرة جمع الحديث والاهتمام بأسانيده.\n\n'
    'وكان من أبرز العلماء الذين شاركوا في تدوين السنة النبوية في عهد عمر بن عبد العزيز.\n\n'
    'وقد أخذ عنه علماء كبار، وانتشرت رواياته في دواوين السنة.\n\n'
    'توفي سنة 124 للهجرة على المشهور.',
    'حفظ العلم وتوثيقه، والحرص على السنة النبوية، والاجتهاد في التعلم.',
    'سير أعلام النبلاء للذهبي، ترجمة ابن شهاب الزهري؛ تذكرة الحفاظ للذهبي.',
  ),

  Biography(
    'القاسم بن محمد',
    'الفقيه المتواضع',
    'هو القاسم بن محمد بن أبي بكر الصديق، من كبار فقهاء المدينة السبعة.\n\n'
    'نشأ في رعاية عمته أم المؤمنين عائشة رضي الله عنها، وأخذ عنها علمًا كثيرًا.\n\n'
    'وعرف بالفقه والورع والتثبت في الفتوى، وكان من العلماء الذين لا يستحيون من قول لا أدري فيما لا يعلمون.\n\n'
    'وقد روى عنه عدد كبير من علماء الحديث والفقه، وانتفع الناس بعلمه وأدبه.',
    'التواضع العلمي، والتثبت قبل الفتوى، وعدم الكلام بغير علم.',
    'سير أعلام النبلاء للذهبي، ترجمة القاسم بن محمد.',
  ),

  Biography(
    'مجاهد بن جبر',
    'إمام التفسير',
    'كان مجاهد بن جبر من أشهر تلاميذ عبد الله بن عباس رضي الله عنهما.\n\n'
    'تفرغ لدراسة القرآن الكريم وفهم معانيه، وروي عنه أنه عرض المصحف على ابن عباس يسأله عن تفسير الآيات.\n\n'
    'واشتهر علمه في التفسير حتى اعتمد كثير من المفسرين على أقواله في بيان معاني القرآن.\n\n'
    'وكان من العلماء الذين جمعوا بين حفظ الآيات والتدبر في معانيها.',
    'تدبر القرآن، والصبر في التعلم، وسؤال أهل العلم عما يشكل فهمه.',
    'سير أعلام النبلاء للذهبي، ترجمة مجاهد بن جبر؛ مقدمة تفسير الطبري.',
  ),

  Biography(
    'عكرمة مولى ابن عباس',
    'من علماء التفسير',
    'تلقى عكرمة العلم عن عبد الله بن عباس رضي الله عنهما، وكان من أشهر تلاميذه.\n\n'
    'وحمل عنه علمًا واسعًا في تفسير القرآن والفقه والحديث.\n\n'
    'ورحل إلى عدد من البلاد لنشر العلم وتعليم الناس.\n\n'
    'وقد نقل عنه المفسرون والمحدثون روايات كثيرة، وأخرج له الإمام البخاري في صحيحه.',
    'الرحلة في طلب العلم، وتعليم الناس، والعناية بمعاني القرآن.',
    'سير أعلام النبلاء للذهبي، ترجمة عكرمة؛ تهذيب الكمال للمزي.',
  ),

  Biography(
    'سالم بن عبد الله',
    'وارث علم أبيه',
    'هو سالم بن عبد الله بن عمر بن الخطاب رضي الله عنهم.\n\n'
    'نشأ في بيت الصحابي عبد الله بن عمر، وتعلم منه حديث النبي ﷺ وأحكام الدين.\n\n'
    'واشتهر بالفقه والعبادة والاقتداء بالسنة، وكان من كبار علماء المدينة.\n\n'
    'وقد نقل عن أبيه عددًا كبيرًا من الأحاديث، وأخذ عنه علماء كبار من أئمة السنة.',
    'الاقتداء بالسنة، والاستفادة من علم الوالدين، والجمع بين العلم والعبادة.',
    'سير أعلام النبلاء للذهبي، ترجمة سالم بن عبد الله؛ الطبقات الكبرى لابن سعد.',
  ),

  Biography(
    'نافع مولى ابن عمر',
    'راوي السنة الأمين',
    'كان نافع مولى عبد الله بن عمر رضي الله عنهما، ولازمه وأخذ عنه أحاديث كثيرة.\n\n'
    'وأصبح من كبار رواة الحديث في المدينة، وعرف بالثقة والدقة في نقل السنة.\n\n'
    'ومن أشهر تلاميذه الإمام مالك بن أنس، حتى اشتهر إسناد مالك عن نافع عن ابن عمر بين أهل الحديث بصحته وقوته.\n\n'
    'وكان لعلمه أثر كبير في حفظ السنة النبوية ونقلها إلى الأجيال اللاحقة.',
    'الأمانة في نقل الأخبار، وملازمة العلماء، والدقة في التعلم.',
    'سير أعلام النبلاء للذهبي، ترجمة نافع؛ تهذيب الكمال للمزي.',
  ),

  Biography(
    'أبو سلمة بن عبد الرحمن',
    'عالم من علماء المدينة',
    'هو أبو سلمة بن عبد الرحمن بن عوف، ابن الصحابي الجليل عبد الرحمن بن عوف رضي الله عنه.\n\n'
    'أخذ العلم عن عدد من الصحابة، ومنهم أم المؤمنين عائشة وأبو هريرة رضي الله عنهما.\n\n'
    'وعرف بسعة علمه بالحديث والفقه، وكان من علماء المدينة الذين يرجع إليهم الناس.\n\n'
    'وقد نقل عنه كثير من المحدثين، وحفظت كتب السنة عددًا كبيرًا من رواياته.',
    'الحرص على التعلم، والاستفادة من العلماء، ونشر العلم النافع.',
    'سير أعلام النبلاء للذهبي، ترجمة أبي سلمة بن عبد الرحمن.',
  ),

  Biography(
    'عبيد الله بن عبد الله',
    'الفقيه المعلم',
    'هو عبيد الله بن عبد الله بن عتبة بن مسعود، من فقهاء المدينة السبعة.\n\n'
    'أخذ العلم عن عدد من الصحابة، وكان من أبرز علماء الحديث والفقه في عصره.\n\n'
    'ومن تلاميذه عمر بن عبد العزيز ومحمد بن شهاب الزهري.\n\n'
    'وكان له أثر في تكوين جيل من العلماء الذين حفظوا السنة ونشروا العلم بين المسلمين.',
    'فضل التعليم، وأهمية إعداد الأجيال، ونشر العلم النافع.',
    'سير أعلام النبلاء للذهبي، ترجمة عبيد الله بن عبد الله بن عتبة.',
  ),

  Biography(
    'سليمان بن يسار',
    'الفقيه العابد',
    'كان سليمان بن يسار من كبار علماء المدينة وأحد فقهائها السبعة.\n\n'
    'وكان مولى أم المؤمنين ميمونة رضي الله عنها، وأخذ العلم عن جماعة من الصحابة.\n\n'
    'عرف بالفقه والعبادة وحسن السيرة، وكان الناس يرجعون إليه في المسائل الشرعية.\n\n'
    'وقد حفظ علمًا كثيرًا في أحكام العبادات والأسرة والمعاملات.',
    'الجمع بين العلم والعبادة، والعفة، وحسن السيرة.',
    'سير أعلام النبلاء للذهبي، ترجمة سليمان بن يسار.',
  ),

  Biography(
    'خارجة بن زيد',
    'عالم المواريث',
    'هو خارجة بن زيد بن ثابت، ابن الصحابي الجليل زيد بن ثابت رضي الله عنه.\n\n'
    'تلقى العلم عن أبيه، وكان أبوه من أشهر الصحابة معرفة بالفرائض والمواريث.\n\n'
    'وأصبح خارجة من فقهاء المدينة السبعة، واشتهر بعلمه في قسمة المواريث وحل المسائل المتعلقة بحقوق الناس.\n\n'
    'وكان الناس يرجعون إليه في المسائل التي تحتاج إلى علم ودقة.',
    'أهمية حفظ الحقوق، والتخصص في العلوم النافعة، والعدل في تقسيم المواريث.',
    'سير أعلام النبلاء للذهبي، ترجمة خارجة بن زيد.',
  ),

  Biography(
    'علقمة بن قيس',
    'تلميذ ابن مسعود',
    'كان علقمة بن قيس النخعي من كبار تلاميذ عبد الله بن مسعود رضي الله عنه.\n\n'
    'لازمه وأخذ عنه القرآن والحديث والفقه، واشتهر بشدة الاقتداء به.\n\n'
    'وكان من أبرز علماء الكوفة، وروى عن عدد من كبار الصحابة.\n\n'
    'وقد انتقل علمه إلى تلاميذه ومنهم إبراهيم النخعي، فكان له أثر كبير في مدرسة الفقه بالعراق.',
    'ملازمة العلماء، والاقتداء بأهل الصلاح، وحفظ العلم ونقله.',
    'سير أعلام النبلاء للذهبي، ترجمة علقمة بن قيس.',
  ),

  Biography(
    'مسروق بن الأجدع',
    'العالم كثير العبادة',
    'كان مسروق بن الأجدع من كبار علماء الكوفة ومن تلاميذ عبد الله بن مسعود رضي الله عنه.\n\n'
    'وأخذ العلم كذلك عن أم المؤمنين عائشة رضي الله عنها، وروى عنها أحاديث كثيرة.\n\n'
    'واشتهر بطلب العلم والرحلة في سبيله، وبالعبادة والحرص على فهم القرآن والسنة.\n\n'
    'وكان من العلماء الذين جمعوا بين المعرفة والعمل.',
    'الاجتهاد في العبادة، وطلب العلم، والرحلة للاستفادة من العلماء.',
    'سير أعلام النبلاء للذهبي، ترجمة مسروق بن الأجدع.',
  ),

  Biography(
    'الأسود بن يزيد',
    'العابد الفقيه',
    'كان الأسود بن يزيد النخعي من كبار التابعين في الكوفة.\n\n'
    'أخذ العلم عن عدد من الصحابة، ومنهم عبد الله بن مسعود وعائشة رضي الله عنهما.\n\n'
    'واشتهر بكثرة العبادة وقراءة القرآن والصيام، وكان من المعروفين بالزهد والحرص على الطاعة.\n\n'
    'وقد نقل عنه تلاميذه أحاديث وأحكامًا كثيرة في العبادات وغيرها.',
    'المداومة على الطاعات، وقراءة القرآن، والجمع بين العلم والعمل.',
    'سير أعلام النبلاء للذهبي، ترجمة الأسود بن يزيد.',
  ),

  Biography(
    'أبو وائل شقيق بن سلمة',
    'من كبار المخضرمين',
    'هو شقيق بن سلمة المعروف بأبي وائل، أدرك زمن النبي ﷺ ولم يلقه.\n\n'
    'وأخذ العلم عن عدد من كبار الصحابة، ومنهم عمر بن الخطاب وعثمان وعلي وعبد الله بن مسعود رضي الله عنهم.\n\n'
    'وعرف بالأمانة في نقل الحديث، وكان من العلماء الذين حفظوا علم الصحابة ونقلوه إلى من بعدهم.\n\n'
    'وعاش عمرًا طويلًا وانتفع بعلمه عدد كبير من التلاميذ.',
    'الأمانة العلمية، والاستفادة من أهل الخبرة، ونقل العلم إلى الأجيال.',
    'سير أعلام النبلاء للذهبي، ترجمة أبي وائل؛ تهذيب الكمال للمزي.',
  ),

  Biography(
    'أبو العالية الرياحي',
    'معلم القرآن',
    'هو رفيع بن مهران المعروف بأبي العالية الرياحي.\n\n'
    'أدرك زمن النبي ﷺ ولم يلقه، وأسلم بعد وفاته.\n\n'
    'واعتنى بالقرآن الكريم وتعلم قراءته وتفسيره، وأخذ العلم عن عدد من الصحابة.\n\n'
    'وكان من علماء البصرة الذين اشتهروا بتعليم القرآن ونقل معانيه إلى طلاب العلم.\n\n'
    'وقد حفظت كتب التفسير كثيرًا من أقواله.',
    'فضل تعلم القرآن وتعليمه، والصبر على التحصيل، والعمل بالعلم.',
    'سير أعلام النبلاء للذهبي، ترجمة أبي العالية الرياحي.',
  ),

  Biography(
    'قتادة بن دعامة',
    'الحافظ المفسر',
    'ولد قتادة بن دعامة السدوسي فاقد البصر، ولم يمنعه ذلك من طلب العلم والتفوق فيه.\n\n'
    'واشتهر بقوة الحفظ وسعة المعرفة بالقرآن واللغة وأخبار العرب.\n\n'
    'وأخذ العلم عن أنس بن مالك رضي الله عنه وعن جماعة من كبار التابعين.\n\n'
    'وأصبح من أبرز علماء التفسير في البصرة، واعتمد المفسرون على كثير من أقواله.\n\n'
    'توفي سنة 117 للهجرة على المشهور.',
    'قوة الإرادة، وعدم الاستسلام للعوائق، والاجتهاد في طلب العلم.',
    'سير أعلام النبلاء للذهبي، ترجمة قتادة بن دعامة.',
  ),

  Biography(
    'مطرف بن عبد الله',
    'صاحب الحكمة والموعظة',
    'هو مطرف بن عبد الله بن الشخير، من علماء البصرة وعبادها.\n\n'
    'والده من أصحاب النبي ﷺ، وقد أخذ مطرف العلم عن أبيه وغيره من الصحابة.\n\n'
    'واشتهر بالتفكر ومحاسبة النفس والخوف من الوقوع في الرياء والعجب.\n\n'
    'وكان من العلماء الذين يهتمون بإصلاح القلب إلى جانب إصلاح العمل الظاهر.\n\n'
    'ونقلت كتب الزهد والتراجم كثيرًا من مواعظه وحكمه.',
    'الإخلاص، ومحاسبة النفس، والحذر من العجب والرياء.',
    'سير أعلام النبلاء للذهبي، ترجمة مطرف بن عبد الله؛ حلية الأولياء لأبي نعيم.',
  ),

  Biography(
    'محمد بن الحنفية',
    'ابن الإمام علي',
    'هو محمد بن علي بن أبي طالب رضي الله عنه، واشتهر بمحمد بن الحنفية نسبة إلى أمه خولة الحنفية.\n\n'
    'نشأ في بيت علي بن أبي طالب، وتعلم من أبيه ومن عدد من الصحابة.\n\n'
    'وعرف بالعلم والشجاعة والحلم، وعاش في زمن كثرت فيه الفتن السياسية.\n\n'
    'وكان من رواة الحديث، ونقل عنه أبناؤه وغيرهم من أهل العلم.\n\n'
    'وتذكر كتب التاريخ مواقفه في تجنب كثير من الصراعات التي وقعت في عصره.',
    'الحلم، والحكمة عند الفتن، والحرص على وحدة المسلمين.',
    'سير أعلام النبلاء للذهبي، ترجمة محمد بن الحنفية؛ البداية والنهاية لابن كثير.',
  ),

  Biography(
    'علي بن الحسين زين العابدين',
    'صاحب العبادة والإحسان',
    'هو علي بن الحسين بن علي بن أبي طالب، من أهل بيت النبي ﷺ، وأمهات آبائه فاطمة الزهراء رضي الله عنها.\n\n'
    'شهد أحداث كربلاء وهو مريض، وابتلي بفقد والده الحسين رضي الله عنه وعدد من أهل بيته.\n\n'
    'وعاش بعد ذلك في المدينة المنورة، واشتهر بالعبادة والعلم والكرم حتى عرف بزين العابدين.\n\n'
    'وتذكر كتب التراجم أخبارًا عن إحسانه إلى الفقراء وحرصه على إخفاء صدقته.\n\n'
    'وكان من العلماء الذين أخذ عنهم عدد من كبار رواة الحديث.',
    'الصبر على المصائب، والإحسان إلى المحتاجين، وإخفاء الصدقة، وحسن الخلق.',
    'سير أعلام النبلاء للذهبي، ترجمة علي بن الحسين؛ الطبقات الكبرى لابن سعد.',
  ),
];

class TabieenPage extends StatefulWidget {
  const TabieenPage({super.key});

  @override
  State<TabieenPage> createState() => _TabieenPageState();
}

class _TabieenPageState extends State<TabieenPage> {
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

    final results = tabieen.where((item) {
      return normalize(item.name).contains(keyword) ||
          normalize(item.title).contains(keyword) ||
          normalize(item.story).contains(keyword);
    }).toList();

    return Scaffold(
      backgroundColor: tabCream,
      appBar: AppBar(
        backgroundColor: tabGreen,
        foregroundColor: tabGold,
        centerTitle: true,
        title: const Text(
          'قصص التابعين',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    tabGreen,
                    Color(0xFF087659),
                  ],
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: tabGold,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.auto_stories,
                    color: tabGold,
                    size: 48,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'من سير التابعين',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: tabGold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${tabieen.length} سيرة من سير التابعين',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'مواقف وعبر ودروس للحياة',
                    style: TextStyle(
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
                  hintText: 'ابحث عن اسم أو قصة...',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(
                    Icons.search,
                    color: tabGreen,
                  ),
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),
                    borderSide: const BorderSide(
                      color: tabGreen,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'عدد النتائج: ${results.length}',
              style: const TextStyle(
                color: tabGreen,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Expanded(
              child: results.isEmpty
                  ? const Center(
                      child: Text(
                        'لا توجد نتائج مطابقة',
                        style: TextStyle(
                          color: tabGreen,
                          fontSize: 20,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final item = results[index];

                        final originalIndex =
                            tabieen.indexOf(item);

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
                              color: tabGold,
                            ),
                          ),
                          child: ListTile(
                            contentPadding:
                                const EdgeInsets.all(12),
                            leading: CircleAvatar(
                              backgroundColor: tabGreen,
                              foregroundColor: tabGold,
                              radius: 23,
                              child: Text(
                                '${originalIndex + 1}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            title: Text(
                              item.name,
                              style: const TextStyle(
                                color: tabGreen,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            subtitle: Padding(
                              padding: const EdgeInsets.only(
                                top: 5,
                              ),
                              child: Text(
                                item.title,
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Color(0xFF806019),
                                ),
                              ),
                            ),

                            trailing: const Icon(
                              Icons.arrow_forward_ios,
                              color: tabGreen,
                              size: 18,
                            ),

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      BiographyDetails(
                                    index: originalIndex,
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

class BiographyDetails extends StatefulWidget {
  final int index;

  const BiographyDetails({
    super.key,
    required this.index,
  });

  @override
  State<BiographyDetails> createState() =>
      _BiographyDetailsState();
}

class _BiographyDetailsState
    extends State<BiographyDetails> {

  late int currentIndex;

  double fontSize = 22;

  final ScrollController readerController =
      ScrollController();

  @override
  void initState() {
    super.initState();
    currentIndex = widget.index;
  }

  @override
  void dispose() {
    readerController.dispose();
    super.dispose();
  }

  void changeStory(int newIndex) {
    if (newIndex < 0 || newIndex >= tabieen.length) {
      return;
    }

    setState(() {
      currentIndex = newIndex;
    });

    if (readerController.hasClients) {
      readerController.jumpTo(0);
    }
  }

  Widget contentCard(
    String title,
    String content,
    IconData icon,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: tabGold,
          width: 1.3,
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: tabGreen,
                size: 27,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: tabGreen,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          const Divider(
            color: tabGold,
            thickness: 1.2,
          ),

          const SizedBox(height: 8),

          SelectableText(
            content,
            textAlign: TextAlign.right,
            style: TextStyle(
              color: const Color(0xFF183C30),
              fontSize: fontSize,
              height: 1.9,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final person = tabieen[currentIndex];

    return Scaffold(
      backgroundColor: tabCream,

      appBar: AppBar(
        backgroundColor: tabGreen,
        foregroundColor: tabGold,

        title: const Text('سير التابعين'),

        actions: [
          IconButton(
            tooltip: 'تكبير الخط',
            icon: const Icon(Icons.add),
            onPressed: () {
              if (fontSize < 40) {
                setState(() {
                  fontSize += 2;
                });
              }
            },
          ),

          IconButton(
            tooltip: 'تصغير الخط',
            icon: const Icon(Icons.remove),
            onPressed: () {
              if (fontSize > 16) {
                setState(() {
                  fontSize -= 2;
                });
              }
            },
          ),
        ],
      ),

      body: SafeArea(
        child: ListView(
          controller: readerController,
          padding: const EdgeInsets.all(14),

          children: [
            Container(
              margin: const EdgeInsets.only(
                bottom: 18,
              ),
              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                color: tabGreen,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: tabGold,
                  width: 2,
                ),
              ),

              child: Column(
                children: [
                  const Icon(
                    Icons.menu_book,
                    color: tabGold,
                    size: 48,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    person.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: tabGold,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'رحمه الله',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    person.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 14),

                  LinearProgressIndicator(
                    value: (currentIndex + 1) /
                        tabieen.length,
                    color: tabGold,
                    backgroundColor: Colors.white24,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    '${currentIndex + 1} من ${tabieen.length}',
                    style: const TextStyle(
                      color: tabGold,
                    ),
                  ),
                ],
              ),
            ),

            contentCard(
              'السيرة والمواقف',
              person.story,
              Icons.auto_stories,
            ),

            contentCard(
              'الدروس والعبر المستفادة',
              person.lesson,
              Icons.lightbulb_outline,
            ),

            contentCard(
              'المصادر والمراجع',
              person.source,
              Icons.library_books,
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: tabGreen,
                      foregroundColor: tabGold,
                      padding: const EdgeInsets.all(15),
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
                      backgroundColor: tabGreen,
                      foregroundColor: tabGold,
                      padding: const EdgeInsets.all(15),
                    ),

                    onPressed:
                        currentIndex < tabieen.length - 1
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

            const SizedBox(height: 25),

            const Center(
              child: Icon(
                Icons.mosque,
                size: 42,
                color: tabGreen,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'نور الإيمان',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: tabGreen,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'إعداد وإشراف: أبو سلسبيل',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: tabGreen,
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
