enum MathTopic {
  multiplicationTable,
  additionSubtraction,
  divisibilityParity,
  perimeterArea,
  integers,
  powersRoots,
  algebraicExpressions,
  linearEquations,
  coordinateLine,
}

enum GradeStage { elementary, middleSchool, highSchool }

class StoryStage {
  final int stageNumber;
  final String chapterTitleFa;
  final String storyIntroFa;
  final int targetScore;
  final MathTopic? preferredTopic;

  const StoryStage({
    required this.stageNumber,
    required this.chapterTitleFa,
    required this.storyIntroFa,
    required this.targetScore,
    this.preferredTopic,
  });
}

class GradeLevel {
  final int grade;
  final String titleFa;
  final String subtitleFa;
  final GradeStage stage;
  final List<MathTopic> topics;
  final List<StoryStage> stages;

  const GradeLevel({
    required this.grade,
    required this.titleFa,
    required this.subtitleFa,
    required this.stage,
    required this.topics,
    required this.stages,
  });

  static const List<GradeLevel> supportedGrades = [
    GradeLevel(
      grade: 1,
      titleFa: 'پایه اول',
      subtitleFa: 'جمع و تفریق تا ۱۰ و زوج/فرد',
      stage: GradeStage.elementary,
      topics: [MathTopic.additionSubtraction, MathTopic.divisibilityParity],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: کیک‌های علی',
          storyIntroFa:
              'علی ۳ کیک دارد و می‌خواهد بیرون برود؛ خواهرش گریه می‌کند. اگر ۱ کیک به او بدهد چند کیک می‌ماند؟',
          targetScore: 100,
          preferredTopic: MathTopic.additionSubtraction,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: مدادهای رنگی',
          storyIntroFa:
              'در جامدادی سارا چند مداد رنگی هست؛ با جمع و کم کردن مدادها جادوی رنگ‌ها را کامل کن.',
          targetScore: 140,
          preferredTopic: MathTopic.additionSubtraction,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: فانوس‌های زوج و فرد',
          storyIntroFa:
              'فانوس‌های کوچه فقط با عددهای زوج روشن می‌شوند؛ زوج و فرد را تشخیص بده تا کوچه نورانی شود.',
          targetScore: 180,
          preferredTopic: MathTopic.divisibilityParity,
        ),
      ],
    ),
    GradeLevel(
      grade: 2,
      titleFa: 'پایه دوم',
      subtitleFa: 'جمع و تفریق بزرگ‌تر و آشنایی با ضرب',
      stage: GradeStage.elementary,
      topics: [
        MathTopic.additionSubtraction,
        MathTopic.multiplicationTable,
        MathTopic.divisibilityParity,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: بازارچه دهکده',
          storyIntroFa:
              'در بازارچه دهکده باید پول خریدها را جمع کنی و باقی‌مانده را حساب کنی تا فروشنده راضی شود.',
          targetScore: 120,
          preferredTopic: MathTopic.additionSubtraction,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: دسته‌های گل',
          storyIntroFa:
              'باغبان گل‌ها را در دسته‌های مساوی می‌چیند؛ با ضرب‌های کوچک تعداد گل‌ها را پیدا کن.',
          targetScore: 160,
          preferredTopic: MathTopic.multiplicationTable,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: پلکان زوج',
          storyIntroFa:
              'پلکان جادویی فقط پله‌های زوج را نشان می‌دهد؛ زوج و فرد را بشناس تا بالا برسی.',
          targetScore: 200,
          preferredTopic: MathTopic.divisibilityParity,
        ),
      ],
    ),
    GradeLevel(
      grade: 3,
      titleFa: 'پایه سوم',
      subtitleFa: 'جمع و تفریق، جدول ضرب و بخش‌پذیری پایه',
      stage: GradeStage.elementary,
      topics: [
        MathTopic.additionSubtraction,
        MathTopic.multiplicationTable,
        MathTopic.divisibilityParity,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: دروازه دهکده اعداد',
          storyIntroFa:
              'دروازه دهکده با قفل‌های جمع و تفریق بسته شده است؛ با حل معماها دروازه را باز کن.',
          targetScore: 160,
          preferredTopic: MathTopic.additionSubtraction,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: پل چوبی جدول ضرب',
          storyIntroFa:
              'تخته‌های پل فقط وقتی محکم می‌شوند که حاصل‌ضرب‌های درست را پیدا کنی.',
          targetScore: 260,
          preferredTopic: MathTopic.multiplicationTable,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: فانوس زوج و فرد',
          storyIntroFa:
              'برای روشن شدن فانوس‌های مسیر شبانه، تشخیص عددهای زوج و فرد و محاسبات سریع لازم است.',
          targetScore: 380,
          preferredTopic: MathTopic.divisibilityParity,
        ),
      ],
    ),
    GradeLevel(
      grade: 4,
      titleFa: 'پایه چهارم',
      subtitleFa: 'جدول ضرب، بخش‌پذیری، جمع/تفریق و محیط/مساحت',
      stage: GradeStage.elementary,
      topics: [
        MathTopic.multiplicationTable,
        MathTopic.divisibilityParity,
        MathTopic.additionSubtraction,
        MathTopic.perimeterArea,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: کارگاه ضرب بزرگ',
          storyIntroFa:
              'آهنگساز برج ساعت برای به حرکت انداختن چرخ‌دنده‌ها به ضرب‌های دقیق نیاز دارد.',
          targetScore: 180,
          preferredTopic: MathTopic.multiplicationTable,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: تالار بخش‌پذیری',
          storyIntroFa:
              'در تالار آینه‌ها، تنها عددهایی که بر مقسوم‌علیه درست بخش‌پذیرند راه را نشان می‌دهند.',
          targetScore: 300,
          preferredTopic: MathTopic.divisibilityParity,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: باغ مستطیل‌ها',
          storyIntroFa:
              'با محاسبه محیط و مساحت باغچه‌ها، حصار سنگی را کامل کن و به قله برس.',
          targetScore: 440,
          preferredTopic: MathTopic.perimeterArea,
        ),
      ],
    ),
    GradeLevel(
      grade: 5,
      titleFa: 'پایه پنجم',
      subtitleFa: 'ضرب، بخش‌پذیری، محیط و مساحت و اعداد صحیح',
      stage: GradeStage.elementary,
      topics: [
        MathTopic.multiplicationTable,
        MathTopic.divisibilityParity,
        MathTopic.perimeterArea,
        MathTopic.integers,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: گذرگاه اعداد و نسبت',
          storyIntroFa:
              'کاروان کاوشگران باید از گذرگاه سنگی با ضرب‌های ترکیبی و بخش‌پذیری عبور کند.',
          targetScore: 200,
          preferredTopic: MathTopic.multiplicationTable,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: زیرزمین دمای منفی',
          storyIntroFa:
              'در عمق زمین دما پایین می‌رود؛ با اعداد صحیح و علامت‌ها مسیر را پیدا کن.',
          targetScore: 340,
          preferredTopic: MathTopic.integers,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: برج نگهبانی',
          storyIntroFa:
              'آخرین دروازه با ترکیب مساحت، بخش‌پذیری و اعداد صحیح گشوده می‌شود.',
          targetScore: 480,
        ),
      ],
    ),
    GradeLevel(
      grade: 6,
      titleFa: 'پایه ششم',
      subtitleFa: 'اعداد صحیح، توان ساده، ضرب و هندسه',
      stage: GradeStage.middleSchool,
      topics: [
        MathTopic.integers,
        MathTopic.powersRoots,
        MathTopic.multiplicationTable,
        MathTopic.perimeterArea,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: قطب‌نمای اعداد صحیح',
          storyIntroFa:
              'برای جهت‌یابی در طوفان، جمع و تفریق اعداد مثبت و منفی را دقیق حساب کن.',
          targetScore: 220,
          preferredTopic: MathTopic.integers,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: پله‌های توان',
          storyIntroFa:
              'هر پله با یک توان رشد می‌کند؛ مقدار توان‌ها را بساز تا به اوج برسی.',
          targetScore: 360,
          preferredTopic: MathTopic.powersRoots,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: هسته آزمایشگاه',
          storyIntroFa:
              'مجموعه‌ای از چالش‌های ترکیبی برای فعال‌سازی کامل مدار آزمایشگاه.',
          targetScore: 520,
        ),
      ],
    ),
    GradeLevel(
      grade: 7,
      titleFa: 'پایه هفتم',
      subtitleFa: 'اعداد صحیح، توان و عبارت جبری',
      stage: GradeStage.middleSchool,
      topics: [
        MathTopic.integers,
        MathTopic.powersRoots,
        MathTopic.algebraicExpressions,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: رمزگشای علامت‌ها',
          storyIntroFa:
              'سیگنال‌های رمزنگاری‌شده با اعداد صحیح و توان‌ها محافظت می‌شوند.',
          targetScore: 240,
          preferredTopic: MathTopic.integers,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: تالار جمله‌های متشابه',
          storyIntroFa:
              'عبارت‌های جبری پراکنده را ساده کن تا قفل تالار باز شود.',
          targetScore: 400,
          preferredTopic: MathTopic.algebraicExpressions,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: رصدخانه هفتم',
          storyIntroFa:
              'تلفیق توان و جبر برای هم‌راستا کردن آینه‌های رصدخانه.',
          targetScore: 560,
        ),
      ],
    ),
    GradeLevel(
      grade: 8,
      titleFa: 'پایه هشتم',
      subtitleFa: 'توان و جذر، عبارت جبری، معادله خطی و مختصات',
      stage: GradeStage.middleSchool,
      topics: [
        MathTopic.powersRoots,
        MathTopic.algebraicExpressions,
        MathTopic.linearEquations,
        MathTopic.coordinateLine,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: ریشه و توان در تاریکی',
          storyIntroFa:
              'با محاسبه جذر و توان‌های دقیق، هسته نوری را متعادل کن.',
          targetScore: 260,
          preferredTopic: MathTopic.powersRoots,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: ترازوی معادله',
          storyIntroFa:
              'کفه‌های ترازو را با یافتن مقدار مجهول x هم‌وزن نگه‌دار.',
          targetScore: 420,
          preferredTopic: MathTopic.linearEquations,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: نقشه مختصات',
          storyIntroFa:
              'مختصات خط را محاسبه کن تا مسیر نهایی روی نقشه رسم شود.',
          targetScore: 600,
          preferredTopic: MathTopic.coordinateLine,
        ),
      ],
    ),
    GradeLevel(
      grade: 9,
      titleFa: 'پایه نهم',
      subtitleFa: 'عبارت‌های جبری، معادلات خطی، مختصات و جذر',
      stage: GradeStage.middleSchool,
      topics: [
        MathTopic.algebraicExpressions,
        MathTopic.linearEquations,
        MathTopic.coordinateLine,
        MathTopic.powersRoots,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: میدان عبارت‌های جبری',
          storyIntroFa:
              'عبارت‌های جبری را با دقت ساده کن تا مسیر رمزگشایی باز شود.',
          targetScore: 280,
          preferredTopic: MathTopic.algebraicExpressions,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: دستگاه معادلات خطی',
          storyIntroFa:
              'مجهول x را در معادله‌های مرحله‌ای پیدا کن تا دروازه امنیتی باز شود.',
          targetScore: 460,
          preferredTopic: MathTopic.linearEquations,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: قله مختصات و تحلیل',
          storyIntroFa:
              'در آخرین مرحله، ضابطه خط و مقدار متغیرها را دقیق به دست آور.',
          targetScore: 650,
          preferredTopic: MathTopic.coordinateLine,
        ),
      ],
    ),
    GradeLevel(
      grade: 10,
      titleFa: 'پایه دهم',
      subtitleFa: 'توان و ریشه، جبر و معادله خطی',
      stage: GradeStage.highSchool,
      topics: [
        MathTopic.powersRoots,
        MathTopic.algebraicExpressions,
        MathTopic.linearEquations,
        MathTopic.coordinateLine,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: آزمایشگاه توان‌ها',
          storyIntroFa:
              'هسته انرژی با توان‌ها و ریشه‌های دقیق پایدار می‌ماند؛ آن‌ها را محاسبه کن.',
          targetScore: 300,
          preferredTopic: MathTopic.powersRoots,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: مدار جبری',
          storyIntroFa:
              'عبارت‌های جبری مدار را ساده کن تا جریان برقرار شود.',
          targetScore: 480,
          preferredTopic: MathTopic.algebraicExpressions,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: نقشه‌برداری خط',
          storyIntroFa:
              'با ضابطه خط و مختصات، مسیر نهایی مدار را رسم کن.',
          targetScore: 680,
          preferredTopic: MathTopic.coordinateLine,
        ),
      ],
    ),
    GradeLevel(
      grade: 11,
      titleFa: 'پایه یازدهم',
      subtitleFa: 'جبر پیشرفته، معادله و مختصات',
      stage: GradeStage.highSchool,
      topics: [
        MathTopic.algebraicExpressions,
        MathTopic.linearEquations,
        MathTopic.coordinateLine,
        MathTopic.powersRoots,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: برج عبارت‌ها',
          storyIntroFa:
              'هر طبقه برج با یک عبارت جبری قفل شده است؛ ساده‌سازی کن تا بالا بروی.',
          targetScore: 320,
          preferredTopic: MathTopic.algebraicExpressions,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: تالار معادله',
          storyIntroFa:
              'مجهول‌ها را در معادله‌های دقیق پیدا کن تا تالار روشن شود.',
          targetScore: 500,
          preferredTopic: MathTopic.linearEquations,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: رصدخانه مختصات',
          storyIntroFa:
              'آینه رصدخانه با مختصات دقیق هم‌راستا می‌شود؛ مقدارها را حساب کن.',
          targetScore: 700,
          preferredTopic: MathTopic.coordinateLine,
        ),
      ],
    ),
    GradeLevel(
      grade: 12,
      titleFa: 'پایه دوازدهم',
      subtitleFa: 'جمع‌بندی جبر، معادله، مختصات و توان',
      stage: GradeStage.highSchool,
      topics: [
        MathTopic.algebraicExpressions,
        MathTopic.linearEquations,
        MathTopic.coordinateLine,
        MathTopic.powersRoots,
      ],
      stages: [
        StoryStage(
          stageNumber: 1,
          chapterTitleFa: 'مرحله ۱: آزمون نهایی جبر',
          storyIntroFa:
              'واپسین آزمون جبر؛ عبارت‌ها را با دقت کامل ساده کن.',
          targetScore: 340,
          preferredTopic: MathTopic.algebraicExpressions,
        ),
        StoryStage(
          stageNumber: 2,
          chapterTitleFa: 'مرحله ۲: معادله‌های سرنوشت',
          storyIntroFa:
              'معادله‌های نهایی مسیر را تعیین می‌کنند؛ مجهول را پیدا کن.',
          targetScore: 520,
          preferredTopic: MathTopic.linearEquations,
        ),
        StoryStage(
          stageNumber: 3,
          chapterTitleFa: 'مرحله ۳: قله R8',
          storyIntroFa:
              'بر قله R8 بایست؛ ترکیب مختصات و توان، آخرین دروازه را باز می‌کند.',
          targetScore: 740,
          preferredTopic: MathTopic.coordinateLine,
        ),
      ],
    ),
  ];

  static GradeLevel fromGrade(int grade) {
    return supportedGrades.firstWhere(
      (g) => g.grade == grade,
      orElse: () => supportedGrades.first,
    );
  }
}
