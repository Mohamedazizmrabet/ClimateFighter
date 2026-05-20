import 'package:flutter/material.dart';
import 'game_types.dart';

class LevelData {
  final int level;
  final String titleKey;
  final String goalKey;
  final List<Challenge> challenges;

  const LevelData({required this.level, required this.titleKey, required this.goalKey, required this.challenges});
}

const lottieFactory = 'https://assets9.lottiefiles.com/packages/lf20_tno6cg2w.json';
const lottieCity = 'https://assets5.lottiefiles.com/packages/lf20_kkflmtur.json';
const lottieForest = 'https://assets3.lottiefiles.com/packages/lf20_qp1q7mct.json';
const lottieOcean = 'https://assets2.lottiefiles.com/packages/lf20_xyadoh9h.json';

const levelsData = <LevelData>[
  LevelData(
    level: 1,
    titleKey: 'level1Title',
    goalKey: 'level1Goal',
    challenges: [
      Challenge(
        type: MiniGameType.trueOrFalseTimer,
        dataAr: {'statement': 'غازات الاحتباس الحراري تحبس جزءاً من حرارة الأرض.', 'is_true': true, 'explanation': 'هذه الغازات مثل ثاني أكسيد الكربون والميثان تحتفظ بالحرارة في الغلاف الجوي.'},
        dataFr: {'statement': 'Les gaz à effet de serre retiennent une partie de la chaleur de la Terre.', 'is_true': true, 'explanation': 'Le CO2 et le méthane gardent de la chaleur dans l’atmosphère.'},
      ),
      Challenge(
        type: MiniGameType.dragAndDrop,
        dataAr: {'instruction': 'صنّف مصادر الطاقة:', 'categories': ['متجددة', 'غير متجددة'], 'items': [{'label': 'الشمس', 'correct_category': 0}, {'label': 'الفحم', 'correct_category': 1}, {'label': 'الرياح', 'correct_category': 0}, {'label': 'النفط', 'correct_category': 1}, {'label': 'الماء', 'correct_category': 0}]},
        dataFr: {'instruction': 'Classe les sources d’énergie :', 'categories': ['Renouvelable', 'Non renouvelable'], 'items': [{'label': 'Soleil', 'correct_category': 0}, {'label': 'Charbon', 'correct_category': 1}, {'label': 'Vent', 'correct_category': 0}, {'label': 'Pétrole', 'correct_category': 1}, {'label': 'Eau', 'correct_category': 0}]},
      ),
      Challenge(
        type: MiniGameType.trueOrFalseTimer,
        dataAr: {'statement': 'البصمة الكربونية تقيس الانبعاثات الناتجة عن نشاطاتنا.', 'is_true': true, 'explanation': 'كل تنقل أو طاقة أو شراء يمكن أن يضيف انبعاثات إلى بصمتنا.'},
        dataFr: {'statement': 'L’empreinte carbone mesure les émissions liées à nos activités.', 'is_true': true, 'explanation': 'Nos transports, notre énergie et nos achats peuvent ajouter des émissions.'},
      ),
      Challenge(
        type: MiniGameType.dragAndDrop,
        dataAr: {'instruction': 'صنّف وسائل النقل:', 'categories': ['نظيف أو قليل الانبعاث', 'ملوث أكثر'], 'items': [{'label': 'الدراجة', 'correct_category': 0}, {'label': 'المشي', 'correct_category': 0}, {'label': 'الحافلة', 'correct_category': 0}, {'label': 'سيارة بنزين فردية', 'correct_category': 1}, {'label': 'طائرة قصيرة', 'correct_category': 1}]},
        dataFr: {'instruction': 'Classe les transports :', 'categories': ['Propre ou faible émission', 'Plus polluant'], 'items': [{'label': 'Vélo', 'correct_category': 0}, {'label': 'Marche', 'correct_category': 0}, {'label': 'Bus', 'correct_category': 0}, {'label': 'Voiture essence seule', 'correct_category': 1}, {'label': 'Court vol', 'correct_category': 1}]},
      ),
      Challenge(
        type: MiniGameType.trueOrFalseTimer,
        dataAr: {'statement': 'حرق الوقود الأحفوري يزيد ثاني أكسيد الكربون في الهواء.', 'is_true': true, 'explanation': 'الفحم والنفط والغاز تطلق CO2 عند الاحتراق.'},
        dataFr: {'statement': 'Brûler des énergies fossiles augmente le CO2 dans l’air.', 'is_true': true, 'explanation': 'Le charbon, le pétrole et le gaz libèrent du CO2 en brûlant.'},
      ),
      Challenge(
        type: MiniGameType.dragAndDrop,
        dataAr: {'instruction': 'صنّف عادات البيت:', 'categories': ['تقلل الانبعاثات', 'تزيد الانبعاثات'], 'items': [{'label': 'إطفاء الأضواء', 'correct_category': 0}, {'label': 'عزل النوافذ', 'correct_category': 0}, {'label': 'هدر الماء الساخن', 'correct_category': 1}, {'label': 'ترك الشاحن موصولاً', 'correct_category': 1}]},
        dataFr: {'instruction': 'Classe les gestes à la maison :', 'categories': ['Réduit les émissions', 'Augmente les émissions'], 'items': [{'label': 'Éteindre les lumières', 'correct_category': 0}, {'label': 'Isoler les fenêtres', 'correct_category': 0}, {'label': 'Gaspiller l’eau chaude', 'correct_category': 1}, {'label': 'Laisser le chargeur branché', 'correct_category': 1}]},
      ),
      Challenge(
        type: MiniGameType.trueOrFalseTimer,
        dataAr: {'statement': 'الميثان غاز دفيئة قوي يمكن أن يأتي من النفايات والماشية.', 'is_true': true, 'explanation': 'الميثان أقوى من CO2 على المدى القصير، لذلك تقليله مهم.'},
        dataFr: {'statement': 'Le méthane est un gaz à effet de serre puissant issu des déchets et du bétail.', 'is_true': true, 'explanation': 'Il est très réchauffant à court terme, donc le réduire compte beaucoup.'},
      ),
      Challenge(
        type: MiniGameType.dragAndDrop,
        dataAr: {'instruction': 'صنّف الأنشطة:', 'categories': ['صديق للمناخ', 'ضار بالمناخ'], 'items': [{'label': 'زراعة شجرة', 'correct_category': 0}, {'label': 'إعادة التدوير', 'correct_category': 0}, {'label': 'حرق النفايات', 'correct_category': 1}, {'label': 'قطع الغابات', 'correct_category': 1}]},
        dataFr: {'instruction': 'Classe les actions :', 'categories': ['Amie du climat', 'Mauvaise pour le climat'], 'items': [{'label': 'Planter un arbre', 'correct_category': 0}, {'label': 'Recycler', 'correct_category': 0}, {'label': 'Brûler les déchets', 'correct_category': 1}, {'label': 'Déforester', 'correct_category': 1}]},
      ),
    ],
  ),
  LevelData(
    level: 2,
    titleKey: 'level2Title',
    goalKey: 'level2Goal',
    challenges: [
      Challenge(type: MiniGameType.fillInTheBlank, dataAr: {'sentence_before': 'الطاقة الشمسية مصدر طاقة', 'blank': 'متجددة', 'sentence_after': 'ونظيف.', 'options': ['متجددة', 'أحفورية', 'ملوثة'], 'correct_index': 0}, dataFr: {'sentence_before': 'L’énergie solaire est une énergie', 'blank': 'renouvelable', 'sentence_after': 'et propre.', 'options': ['renouvelable', 'fossile', 'polluante'], 'correct_index': 0}),
      Challenge(type: MiniGameType.tapOddOneOut, dataAr: {'instruction': 'اختر غير المتجدد:', 'items': [{'label': 'الشمس', 'icon': Icons.wb_sunny}, {'label': 'الرياح', 'icon': Icons.air}, {'label': 'الماء', 'icon': Icons.water_drop}, {'label': 'الفحم', 'icon': Icons.local_fire_department}], 'odd_index': 3, 'explanation': 'الفحم وقود أحفوري، بينما الباقي مصادر متجددة.'}, dataFr: {'instruction': 'Choisis ce qui n’est pas renouvelable :', 'items': [{'label': 'Soleil', 'icon': Icons.wb_sunny}, {'label': 'Vent', 'icon': Icons.air}, {'label': 'Eau', 'icon': Icons.water_drop}, {'label': 'Charbon', 'icon': Icons.local_fire_department}], 'odd_index': 3, 'explanation': 'Le charbon est fossile, les autres sources sont renouvelables.'}),
      Challenge(type: MiniGameType.fillInTheBlank, dataAr: {'sentence_before': 'توربينة الرياح تحول حركة الهواء إلى', 'blank': 'كهرباء', 'sentence_after': '.', 'options': ['كهرباء', 'بلاستيك', 'دخان'], 'correct_index': 0}, dataFr: {'sentence_before': 'Une éolienne transforme le mouvement de l’air en', 'blank': 'électricité', 'sentence_after': '.', 'options': ['électricité', 'plastique', 'fumée'], 'correct_index': 0}),
      Challenge(type: MiniGameType.tapOddOneOut, dataAr: {'instruction': 'اختر الأداة التي لا تساعد الطاقة الشمسية:', 'items': [{'label': 'لوح شمسي', 'icon': Icons.solar_power}, {'label': 'بطارية', 'icon': Icons.battery_charging_full}, {'label': 'عاكس', 'icon': Icons.electric_bolt}, {'label': 'مدخنة فحم', 'icon': Icons.factory}], 'odd_index': 3, 'explanation': 'مدخنة الفحم تخص الوقود الأحفوري لا الطاقة الشمسية.'}, dataFr: {'instruction': 'Choisis l’outil qui n’aide pas le solaire :', 'items': [{'label': 'Panneau', 'icon': Icons.solar_power}, {'label': 'Batterie', 'icon': Icons.battery_charging_full}, {'label': 'Onduleur', 'icon': Icons.electric_bolt}, {'label': 'Cheminée charbon', 'icon': Icons.factory}], 'odd_index': 3, 'explanation': 'La cheminée au charbon appartient aux énergies fossiles.'}),
      Challenge(type: MiniGameType.fillInTheBlank, dataAr: {'sentence_before': 'الطاقة الكهرومائية تستخدم حركة', 'blank': 'الماء', 'sentence_after': 'لإنتاج الكهرباء.', 'options': ['الماء', 'الرمل', 'البنزين'], 'correct_index': 0}, dataFr: {'sentence_before': 'L’hydroélectricité utilise le mouvement de', 'blank': 'l’eau', 'sentence_after': 'pour produire du courant.', 'options': ['l’eau', 'le sable', 'l’essence'], 'correct_index': 0}),
      Challenge(type: MiniGameType.tapOddOneOut, dataAr: {'instruction': 'اختر الشيء المختلف:', 'items': [{'label': 'شمس', 'icon': Icons.wb_sunny}, {'label': 'رياح', 'icon': Icons.air}, {'label': 'كتلة حيوية', 'icon': Icons.eco}, {'label': 'نفط', 'icon': Icons.local_gas_station}], 'odd_index': 3, 'explanation': 'النفط غير متجدد ويطلق انبعاثات كثيرة.'}, dataFr: {'instruction': 'Choisis l’intrus :', 'items': [{'label': 'Soleil', 'icon': Icons.wb_sunny}, {'label': 'Vent', 'icon': Icons.air}, {'label': 'Biomasse', 'icon': Icons.eco}, {'label': 'Pétrole', 'icon': Icons.local_gas_station}], 'odd_index': 3, 'explanation': 'Le pétrole est non renouvelable et très émetteur.'}),
      Challenge(type: MiniGameType.fillInTheBlank, dataAr: {'sentence_before': 'الكتلة الحيوية تأتي من مواد', 'blank': 'عضوية', 'sentence_after': 'مثل بقايا النباتات.', 'options': ['عضوية', 'زجاجية', 'معدنية'], 'correct_index': 0}, dataFr: {'sentence_before': 'La biomasse vient de matières', 'blank': 'organiques', 'sentence_after': 'comme les restes de plantes.', 'options': ['organiques', 'en verre', 'métalliques'], 'correct_index': 0}),
      Challenge(type: MiniGameType.tapOddOneOut, dataAr: {'instruction': 'اختر ما لا ينتمي لشبكة الطاقة النظيفة:', 'items': [{'label': 'تخزين', 'icon': Icons.battery_full}, {'label': 'شبكة ذكية', 'icon': Icons.grid_view}, {'label': 'توربين رياح', 'icon': Icons.air}, {'label': 'تسرب نفطي', 'icon': Icons.warning}], 'odd_index': 3, 'explanation': 'التسرب النفطي تلوث وليس جزءاً من شبكة نظيفة.'}, dataFr: {'instruction': 'Choisis ce qui n’appartient pas au réseau propre :', 'items': [{'label': 'Stockage', 'icon': Icons.battery_full}, {'label': 'Réseau intelligent', 'icon': Icons.grid_view}, {'label': 'Éolienne', 'icon': Icons.air}, {'label': 'Marée noire', 'icon': Icons.warning}], 'odd_index': 3, 'explanation': 'Une marée noire est une pollution, pas un élément d’énergie propre.'}),
    ],
  ),
  LevelData(
    level: 3,
    titleKey: 'level3Title',
    goalKey: 'level3Goal',
    challenges: [
      Challenge(type: MiniGameType.spotTheMistake, dataAr: {'lottie_url': lottieCity, 'scene_description': 'مدينة ملوثة', 'statements': ['التلوث لا يؤثر في صحة الناس', 'يوجد تلوث في المدينة', 'الهواء النظيف مهم للأطفال'], 'mistake_index': 0, 'explanation': 'التلوث يؤثر في التنفس والصحة.'}, dataFr: {'lottie_url': lottieCity, 'scene_description': 'Ville polluée', 'statements': ['La pollution ne touche pas la santé', 'La ville est polluée', 'L’air propre est important'], 'mistake_index': 0, 'explanation': 'La pollution peut nuire à la respiration et à la santé.'}),
      Challenge(type: MiniGameType.matchPairs, dataAr: {'pairs': [{'term': 'فيضان', 'definition': 'ماء يغمر المكان'}, {'term': 'جفاف', 'definition': 'نقص طويل في المطر'}, {'term': 'موجة حر', 'definition': 'أيام شديدة الحرارة'}, {'term': 'إنذار مبكر', 'definition': 'تنبيه قبل الخطر'}, {'term': 'مرونة', 'definition': 'قدرة على التعافي'}]}, dataFr: {'pairs': [{'term': 'Inondation', 'definition': 'Eau qui recouvre un lieu'}, {'term': 'Sécheresse', 'definition': 'Long manque de pluie'}, {'term': 'Canicule', 'definition': 'Jours très chauds'}, {'term': 'Alerte précoce', 'definition': 'Prévenir avant le danger'}, {'term': 'Résilience', 'definition': 'Capacité à se relever'}]}),
      Challenge(type: MiniGameType.spotTheMistake, dataAr: {'lottie_url': lottieForest, 'scene_description': 'غابة وطبيعة', 'statements': ['جذور الأشجار تساعد على تثبيت التربة', 'قطع الغابات يمنع الانزلاقات دائماً', 'الغابات تحمي السكان'], 'mistake_index': 1, 'explanation': 'قطع الغابات يزيد خطر الانزلاقات ولا يمنعها.'}, dataFr: {'lottie_url': lottieForest, 'scene_description': 'Forêt et nature', 'statements': ['Les racines tiennent le sol', 'Couper les forêts empêche toujours les glissements', 'Les forêts protègent les habitants'], 'mistake_index': 1, 'explanation': 'La déforestation augmente le risque de glissement.'}),
      Challenge(type: MiniGameType.matchPairs, dataAr: {'pairs': [{'term': 'ارتفاع البحر', 'definition': 'خطر على السواحل'}, {'term': 'سدود صغيرة', 'definition': 'تساعد في إدارة المياه'}, {'term': 'خطة طوارئ', 'definition': 'تحدد ما نفعله وقت الخطر'}, {'term': 'ظل وماء', 'definition': 'حماية أثناء الحر'}, {'term': 'سهل فيضي', 'definition': 'مكان قد يغمره الماء'}]}, dataFr: {'pairs': [{'term': 'Montée de la mer', 'definition': 'Risque pour les côtes'}, {'term': 'Petits barrages', 'definition': 'Aident à gérer l’eau'}, {'term': 'Plan d’urgence', 'definition': 'Dit quoi faire en danger'}, {'term': 'Ombre et eau', 'definition': 'Protègent pendant la chaleur'}, {'term': 'Plaine inondable', 'definition': 'Zone que l’eau peut couvrir'}]}),
      Challenge(type: MiniGameType.spotTheMistake, dataAr: {'lottie_url': lottieOcean, 'scene_description': 'ماء ومحيط', 'statements': ['ارتفاع البحر قد يغمر الأحياء الساحلية', 'الشواطئ لا تتأثر أبداً بالمناخ', 'حماية السواحل مهمة'], 'mistake_index': 1, 'explanation': 'الشواطئ تتأثر بارتفاع البحر والعواصف.'}, dataFr: {'lottie_url': lottieOcean, 'scene_description': 'Eau et océan', 'statements': ['La mer peut inonder les quartiers côtiers', 'Les plages ne sont jamais touchées par le climat', 'Protéger les côtes est important'], 'mistake_index': 1, 'explanation': 'Les plages subissent la montée de la mer et les tempêtes.'}),
      Challenge(type: MiniGameType.matchPairs, dataAr: {'pairs': [{'term': 'إعصار', 'definition': 'رياح قوية وأمطار'}, {'term': 'تصريف مياه', 'definition': 'يقلل الفيضانات'}, {'term': 'محصول مقاوم', 'definition': 'ينفع وقت الجفاف'}, {'term': 'خريطة خطر', 'definition': 'توضح الأماكن المعرضة'}, {'term': 'تدريب', 'definition': 'يعلم الناس التصرف'}]}, dataFr: {'pairs': [{'term': 'Cyclone', 'definition': 'Vents forts et pluies'}, {'term': 'Drainage', 'definition': 'Réduit les inondations'}, {'term': 'Culture résistante', 'definition': 'Utile en sécheresse'}, {'term': 'Carte de risque', 'definition': 'Montre les zones exposées'}, {'term': 'Exercice', 'definition': 'Apprend les bons gestes'}]}),
      Challenge(type: MiniGameType.spotTheMistake, dataAr: {'lottie_url': lottieFactory, 'scene_description': 'مصنع ودخان', 'statements': ['الدخان قد يزيد تلوث الهواء', 'كل المصانع آمنة للمناخ دائماً', 'تقليل الانبعاثات يحمي الناس'], 'mistake_index': 1, 'explanation': 'بعض المصانع تطلق انبعاثات ويجب تنظيف الطاقة والإنتاج.'}, dataFr: {'lottie_url': lottieFactory, 'scene_description': 'Usine et fumée', 'statements': ['La fumée peut polluer l’air', 'Toutes les usines sont toujours sûres pour le climat', 'Réduire les émissions protège les gens'], 'mistake_index': 1, 'explanation': 'Certaines usines émettent beaucoup et doivent devenir plus propres.'}),
      Challenge(type: MiniGameType.matchPairs, dataAr: {'pairs': [{'term': 'تكيف', 'definition': 'تغيير لتقليل الضرر'}, {'term': 'مأوى', 'definition': 'مكان آمن وقت الكارثة'}, {'term': 'رادار طقس', 'definition': 'يراقب العواصف'}, {'term': 'حصاد مياه', 'definition': 'جمع المطر للاستعمال'}, {'term': 'جدار بحري', 'definition': 'يخفف أمواج العواصف'}]}, dataFr: {'pairs': [{'term': 'Adaptation', 'definition': 'Changer pour limiter les dégâts'}, {'term': 'Abri', 'definition': 'Lieu sûr pendant la catastrophe'}, {'term': 'Radar météo', 'definition': 'Surveille les tempêtes'}, {'term': 'Collecte d’eau', 'definition': 'Garde la pluie pour l’usage'}, {'term': 'Digue', 'definition': 'Réduit les vagues de tempête'}]}),
    ],
  ),
  LevelData(
    level: 4,
    titleKey: 'level4Title',
    goalKey: 'level4Goal',
    challenges: [
      Challenge(type: MiniGameType.sortSteps, dataAr: {'instruction': 'رتّب خطوات التشجير:', 'steps': ['اختيار مكان مناسب', 'تحضير التربة', 'زرع الشتلات', 'سقي الأشجار الصغيرة', 'متابعة النمو'], 'correct_order': [0, 1, 2, 3, 4]}, dataFr: {'instruction': 'Range les étapes de reforestation :', 'steps': ['Choisir un bon lieu', 'Préparer le sol', 'Planter les jeunes arbres', 'Arroser les plants', 'Suivre la croissance'], 'correct_order': [0, 1, 2, 3, 4]}),
      Challenge(type: MiniGameType.dragAndDrop, dataAr: {'instruction': 'صنّف الأفعال:', 'categories': ['مفيدة للنظام البيئي', 'ضارة'], 'items': [{'label': 'تنظيف الشاطئ', 'correct_category': 0}, {'label': 'رمي البلاستيك', 'correct_category': 1}, {'label': 'زراعة أزهار محلية', 'correct_category': 0}, {'label': 'صيد جائر', 'correct_category': 1}, {'label': 'حماية الأعشاش', 'correct_category': 0}]}, dataFr: {'instruction': 'Classe les actions :', 'categories': ['Utiles à l’écosystème', 'Nuisibles'], 'items': [{'label': 'Nettoyer la plage', 'correct_category': 0}, {'label': 'Jeter du plastique', 'correct_category': 1}, {'label': 'Planter des fleurs locales', 'correct_category': 0}, {'label': 'Braconnage', 'correct_category': 1}, {'label': 'Protéger les nids', 'correct_category': 0}]}),
      Challenge(type: MiniGameType.sortSteps, dataAr: {'instruction': 'رتّب خطوات حماية الشعاب المرجانية:', 'steps': ['تقليل التلوث', 'منع الصيد المدمر', 'مراقبة صحة الشعاب', 'توعية الزوار', 'إعلان منطقة بحرية محمية'], 'correct_order': [0, 1, 2, 3, 4]}, dataFr: {'instruction': 'Range les étapes pour protéger les coraux :', 'steps': ['Réduire la pollution', 'Interdire la pêche destructrice', 'Surveiller la santé des récifs', 'Sensibiliser les visiteurs', 'Créer une zone marine protégée'], 'correct_order': [0, 1, 2, 3, 4]}),
      Challenge(type: MiniGameType.dragAndDrop, dataAr: {'instruction': 'صنّف الكائنات:', 'categories': ['مهددة غالباً', 'غير مهددة غالباً'], 'items': [{'label': 'سلحفاة بحرية', 'correct_category': 0}, {'label': 'نمر', 'correct_category': 0}, {'label': 'حمام مدينة', 'correct_category': 1}, {'label': 'قط منزلي', 'correct_category': 1}, {'label': 'فقمة راهبة', 'correct_category': 0}]}, dataFr: {'instruction': 'Classe les espèces :', 'categories': ['Souvent menacées', 'Souvent non menacées'], 'items': [{'label': 'Tortue marine', 'correct_category': 0}, {'label': 'Tigre', 'correct_category': 0}, {'label': 'Pigeon urbain', 'correct_category': 1}, {'label': 'Chat domestique', 'correct_category': 1}, {'label': 'Phoque moine', 'correct_category': 0}]}),
      Challenge(type: MiniGameType.sortSteps, dataAr: {'instruction': 'رتّب خطوات إنشاء حديقة وطنية:', 'steps': ['تحديد منطقة غنية بالطبيعة', 'دراسة الأنواع الموجودة', 'وضع قوانين حماية', 'تدريب الحراس', 'فتح مسارات زيارة آمنة'], 'correct_order': [0, 1, 2, 3, 4]}, dataFr: {'instruction': 'Range les étapes pour créer un parc national :', 'steps': ['Choisir une zone riche en nature', 'Étudier les espèces présentes', 'Écrire des règles de protection', 'Former les gardes', 'Ouvrir des parcours sûrs'], 'correct_order': [0, 1, 2, 3, 4]}),
      Challenge(type: MiniGameType.dragAndDrop, dataAr: {'instruction': 'صنّف النفايات:', 'categories': ['قابل للتدوير', 'خطر على الطبيعة'], 'items': [{'label': 'ورق نظيف', 'correct_category': 0}, {'label': 'قارورة زجاج', 'correct_category': 0}, {'label': 'زيت مسكوب', 'correct_category': 1}, {'label': 'بطارية مرمية', 'correct_category': 1}, {'label': 'علبة معدنية', 'correct_category': 0}]}, dataFr: {'instruction': 'Classe les déchets :', 'categories': ['Recyclable', 'Dangereux pour la nature'], 'items': [{'label': 'Papier propre', 'correct_category': 0}, {'label': 'Bouteille en verre', 'correct_category': 0}, {'label': 'Huile renversée', 'correct_category': 1}, {'label': 'Pile jetée', 'correct_category': 1}, {'label': 'Boîte métallique', 'correct_category': 0}]}),
      Challenge(type: MiniGameType.sortSteps, dataAr: {'instruction': 'رتّب دورة تلقيح النباتات:', 'steps': ['تزور النحلة الزهرة', 'يلتصق اللقاح بجسمها', 'تنتقل إلى زهرة أخرى', 'ينتقل اللقاح', 'تتكون الثمار والبذور'], 'correct_order': [0, 1, 2, 3, 4]}, dataFr: {'instruction': 'Range la pollinisation :', 'steps': ['L’abeille visite une fleur', 'Le pollen colle à son corps', 'Elle va vers une autre fleur', 'Le pollen est transféré', 'Fruits et graines se forment'], 'correct_order': [0, 1, 2, 3, 4]}),
      Challenge(type: MiniGameType.dragAndDrop, dataAr: {'instruction': 'صنّف الموائل:', 'categories': ['يجب حمايته', 'نشاط يهدده'], 'items': [{'label': 'غابة', 'correct_category': 0}, {'label': 'واحة', 'correct_category': 0}, {'label': 'تلوث بلاستيكي', 'correct_category': 1}, {'label': 'توسع عشوائي', 'correct_category': 1}, {'label': 'أرض رطبة', 'correct_category': 0}]}, dataFr: {'instruction': 'Classe les habitats et menaces :', 'categories': ['À protéger', 'Menace'], 'items': [{'label': 'Forêt', 'correct_category': 0}, {'label': 'Oasis', 'correct_category': 0}, {'label': 'Pollution plastique', 'correct_category': 1}, {'label': 'Urbanisation sauvage', 'correct_category': 1}, {'label': 'Zone humide', 'correct_category': 0}]}),
    ],
  ),
];
