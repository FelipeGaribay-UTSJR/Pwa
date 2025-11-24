class PhraseCategory {
  final String name;
  final String icon;
  final List<Phrase> phrases;

  const PhraseCategory({
    required this.name,
    required this.icon,
    required this.phrases,
  });
}

class Phrase {
  final String spanish;
  final Map<String, String> translations;

  const Phrase({
    required this.spanish,
    required this.translations,
  });
}

class PhraseData {
  static const List<String> languages = [
    'Inglés',
    'Francés',
    'Alemán',
    'Italiano',
    'Portugués',
    'Japonés',
    'Chino',
  ];

  static const Map<String, String> languageCodes = {
    'Inglés': 'en',
    'Francés': 'fr',
    'Alemán': 'de',
    'Italiano': 'it',
    'Portugués': 'pt',
    'Japonés': 'ja',
    'Chino': 'zh',
  };

  static const Map<String, String> countryFlags = {
    'Inglés': '🇺🇸',
    'Francés': '🇫🇷',
    'Alemán': '🇩🇪',
    'Italiano': '🇮🇹',
    'Portugués': '🇧🇷',
    'Japonés': '🇯🇵',
    'Chino': '🇨🇳',
  };

  static final List<PhraseCategory> categories = [
    PhraseCategory(
      name: 'Saludos',
      icon: '👋',
      phrases: [
        Phrase(
          spanish: 'Hola',
          translations: {
            'en': 'Hello',
            'fr': 'Bonjour',
            'de': 'Hallo',
            'it': 'Ciao',
            'pt': 'Olá',
            'ja': 'こんにちは (Konnichiwa)',
            'zh': '你好 (Nǐ hǎo)',
          },
        ),
        Phrase(
          spanish: 'Buenos días',
          translations: {
            'en': 'Good morning',
            'fr': 'Bon matin',
            'de': 'Guten Morgen',
            'it': 'Buongiorno',
            'pt': 'Bom dia',
            'ja': 'おはようございます (Ohayō gozaimasu)',
            'zh': '早上好 (Zǎoshang hǎo)',
          },
        ),
        Phrase(
          spanish: 'Buenas tardes',
          translations: {
            'en': 'Good afternoon',
            'fr': 'Bon après-midi',
            'de': 'Guten Tag',
            'it': 'Buon pomeriggio',
            'pt': 'Boa tarde',
            'ja': 'こんにちは (Konnichiwa)',
            'zh': '下午好 (Xiàwǔ hǎo)',
          },
        ),
        Phrase(
          spanish: 'Buenas noches',
          translations: {
            'en': 'Good evening / Good night',
            'fr': 'Bonsoir / Bonne nuit',
            'de': 'Guten Abend / Gute Nacht',
            'it': 'Buonasera / Buonanotte',
            'pt': 'Boa noite',
            'ja': 'こんばんは (Konbanwa)',
            'zh': '晚上好 (Wǎnshang hǎo)',
          },
        ),
        Phrase(
          spanish: 'Adiós',
          translations: {
            'en': 'Goodbye',
            'fr': 'Au revoir',
            'de': 'Auf Wiedersehen',
            'it': 'Arrivederci',
            'pt': 'Adeus',
            'ja': 'さようなら (Sayōnara)',
            'zh': '再见 (Zàijiàn)',
          },
        ),
        Phrase(
          spanish: '¿Cómo estás?',
          translations: {
            'en': 'How are you?',
            'fr': 'Comment allez-vous?',
            'de': 'Wie geht es dir?',
            'it': 'Come stai?',
            'pt': 'Como você está?',
            'ja': '元気ですか？ (Genki desu ka?)',
            'zh': '你好吗？ (Nǐ hǎo ma?)',
          },
        ),
      ],
    ),
    PhraseCategory(
      name: 'Cortesía',
      icon: '🙏',
      phrases: [
        Phrase(
          spanish: 'Por favor',
          translations: {
            'en': 'Please',
            'fr': 'S\'il vous plaît',
            'de': 'Bitte',
            'it': 'Per favore',
            'pt': 'Por favor',
            'ja': 'お願いします (Onegaishimasu)',
            'zh': '请 (Qǐng)',
          },
        ),
        Phrase(
          spanish: 'Gracias',
          translations: {
            'en': 'Thank you',
            'fr': 'Merci',
            'de': 'Danke',
            'it': 'Grazie',
            'pt': 'Obrigado',
            'ja': 'ありがとう (Arigatō)',
            'zh': '谢谢 (Xièxiè)',
          },
        ),
        Phrase(
          spanish: 'De nada',
          translations: {
            'en': 'You\'re welcome',
            'fr': 'De rien',
            'de': 'Bitte schön',
            'it': 'Prego',
            'pt': 'De nada',
            'ja': 'どういたしまして (Dōitashimashite)',
            'zh': '不客气 (Bù kèqì)',
          },
        ),
        Phrase(
          spanish: 'Perdón / Disculpe',
          translations: {
            'en': 'Excuse me / Sorry',
            'fr': 'Excusez-moi / Pardon',
            'de': 'Entschuldigung',
            'it': 'Scusa / Mi scusi',
            'pt': 'Desculpe',
            'ja': 'すみません (Sumimasen)',
            'zh': '对不起 (Duìbùqǐ)',
          },
        ),
        Phrase(
          spanish: 'Sí',
          translations: {
            'en': 'Yes',
            'fr': 'Oui',
            'de': 'Ja',
            'it': 'Sì',
            'pt': 'Sim',
            'ja': 'はい (Hai)',
            'zh': '是 (Shì)',
          },
        ),
        Phrase(
          spanish: 'No',
          translations: {
            'en': 'No',
            'fr': 'Non',
            'de': 'Nein',
            'it': 'No',
            'pt': 'Não',
            'ja': 'いいえ (Iie)',
            'zh': '不 (Bù)',
          },
        ),
      ],
    ),
    PhraseCategory(
      name: 'Emergencias',
      icon: '🚨',
      phrases: [
        Phrase(
          spanish: '¡Ayuda!',
          translations: {
            'en': 'Help!',
            'fr': 'Au secours!',
            'de': 'Hilfe!',
            'it': 'Aiuto!',
            'pt': 'Socorro!',
            'ja': '助けて！ (Tasukete!)',
            'zh': '救命！ (Jiùmìng!)',
          },
        ),
        Phrase(
          spanish: 'Necesito un médico',
          translations: {
            'en': 'I need a doctor',
            'fr': 'J\'ai besoin d\'un médecin',
            'de': 'Ich brauche einen Arzt',
            'it': 'Ho bisogno di un medico',
            'pt': 'Preciso de um médico',
            'ja': '医者が必要です (Isha ga hitsuyō desu)',
            'zh': '我需要医生 (Wǒ xūyào yīshēng)',
          },
        ),
        Phrase(
          spanish: 'Llame a la policía',
          translations: {
            'en': 'Call the police',
            'fr': 'Appelez la police',
            'de': 'Rufen Sie die Polizei',
            'it': 'Chiami la polizia',
            'pt': 'Chame a polícia',
            'ja': '警察を呼んでください (Keisatsu o yonde kudasai)',
            'zh': '叫警察 (Jiào jǐngchá)',
          },
        ),
        Phrase(
          spanish: '¿Dónde está el hospital?',
          translations: {
            'en': 'Where is the hospital?',
            'fr': 'Où est l\'hôpital?',
            'de': 'Wo ist das Krankenhaus?',
            'it': 'Dov\'è l\'ospedale?',
            'pt': 'Onde fica o hospital?',
            'ja': '病院はどこですか？ (Byōin wa doko desu ka?)',
            'zh': '医院在哪里？ (Yīyuàn zài nǎlǐ?)',
          },
        ),
        Phrase(
          spanish: 'Estoy perdido',
          translations: {
            'en': 'I am lost',
            'fr': 'Je suis perdu',
            'de': 'Ich habe mich verirrt',
            'it': 'Mi sono perso',
            'pt': 'Estou perdido',
            'ja': '道に迷いました (Michi ni mayoimashita)',
            'zh': '我迷路了 (Wǒ mílù le)',
          },
        ),
      ],
    ),
    PhraseCategory(
      name: 'Comida',
      icon: '🍽️',
      phrases: [
        Phrase(
          spanish: 'Tengo hambre',
          translations: {
            'en': 'I am hungry',
            'fr': 'J\'ai faim',
            'de': 'Ich habe Hunger',
            'it': 'Ho fame',
            'pt': 'Estou com fome',
            'ja': 'お腹が空きました (Onaka ga sukimashita)',
            'zh': '我饿了 (Wǒ è le)',
          },
        ),
        Phrase(
          spanish: 'Tengo sed',
          translations: {
            'en': 'I am thirsty',
            'fr': 'J\'ai soif',
            'de': 'Ich habe Durst',
            'it': 'Ho sete',
            'pt': 'Estou com sede',
            'ja': '喉が渇きました (Nodo ga kawakimashita)',
            'zh': '我渴了 (Wǒ kě le)',
          },
        ),
        Phrase(
          spanish: 'La cuenta, por favor',
          translations: {
            'en': 'The check, please',
            'fr': 'L\'addition, s\'il vous plaît',
            'de': 'Die Rechnung, bitte',
            'it': 'Il conto, per favore',
            'pt': 'A conta, por favor',
            'ja': 'お会計お願いします (Okaikei onegaishimasu)',
            'zh': '买单 (Mǎidān)',
          },
        ),
        Phrase(
          spanish: '¿Dónde está el baño?',
          translations: {
            'en': 'Where is the bathroom?',
            'fr': 'Où sont les toilettes?',
            'de': 'Wo ist die Toilette?',
            'it': 'Dov\'è il bagno?',
            'pt': 'Onde fica o banheiro?',
            'ja': 'トイレはどこですか？ (Toire wa doko desu ka?)',
            'zh': '洗手间在哪里？ (Xǐshǒujiān zài nǎlǐ?)',
          },
        ),
        Phrase(
          spanish: 'Está delicioso',
          translations: {
            'en': 'It\'s delicious',
            'fr': 'C\'est délicieux',
            'de': 'Es ist lecker',
            'it': 'È delizioso',
            'pt': 'Está delicioso',
            'ja': '美味しいです (Oishii desu)',
            'zh': '很好吃 (Hěn hào chī)',
          },
        ),
        Phrase(
          spanish: 'Agua, por favor',
          translations: {
            'en': 'Water, please',
            'fr': 'De l\'eau, s\'il vous plaît',
            'de': 'Wasser, bitte',
            'it': 'Acqua, per favore',
            'pt': 'Água, por favor',
            'ja': '水をください (Mizu o kudasai)',
            'zh': '请给我水 (Qǐng gěi wǒ shuǐ)',
          },
        ),
      ],
    ),
    PhraseCategory(
      name: 'Direcciones',
      icon: '🗺️',
      phrases: [
        Phrase(
          spanish: '¿Dónde está...?',
          translations: {
            'en': 'Where is...?',
            'fr': 'Où est...?',
            'de': 'Wo ist...?',
            'it': 'Dov\'è...?',
            'pt': 'Onde fica...?',
            'ja': '...はどこですか？ (...wa doko desu ka?)',
            'zh': '...在哪里？ (...zài nǎlǐ?)',
          },
        ),
        Phrase(
          spanish: 'A la izquierda',
          translations: {
            'en': 'To the left',
            'fr': 'À gauche',
            'de': 'Nach links',
            'it': 'A sinistra',
            'pt': 'À esquerda',
            'ja': '左 (Hidari)',
            'zh': '左边 (Zuǒbiān)',
          },
        ),
        Phrase(
          spanish: 'A la derecha',
          translations: {
            'en': 'To the right',
            'fr': 'À droite',
            'de': 'Nach rechts',
            'it': 'A destra',
            'pt': 'À direita',
            'ja': '右 (Migi)',
            'zh': '右边 (Yòubiān)',
          },
        ),
        Phrase(
          spanish: 'Todo recto',
          translations: {
            'en': 'Straight ahead',
            'fr': 'Tout droit',
            'de': 'Geradeaus',
            'it': 'Dritto',
            'pt': 'Em frente',
            'ja': 'まっすぐ (Massugu)',
            'zh': '直走 (Zhí zǒu)',
          },
        ),
        Phrase(
          spanish: '¿Cuánto cuesta?',
          translations: {
            'en': 'How much does it cost?',
            'fr': 'Combien ça coûte?',
            'de': 'Wie viel kostet das?',
            'it': 'Quanto costa?',
            'pt': 'Quanto custa?',
            'ja': 'いくらですか？ (Ikura desu ka?)',
            'zh': '多少钱？ (Duōshǎo qián?)',
          },
        ),
        Phrase(
          spanish: '¿Habla español?',
          translations: {
            'en': 'Do you speak Spanish?',
            'fr': 'Parlez-vous espagnol?',
            'de': 'Sprechen Sie Spanisch?',
            'it': 'Parla spagnolo?',
            'pt': 'Você fala espanhol?',
            'ja': 'スペイン語を話しますか？ (Supeingo o hanashimasu ka?)',
            'zh': '你会说西班牙语吗？ (Nǐ huì shuō xībānyáyǔ ma?)',
          },
        ),
      ],
    ),
    PhraseCategory(
      name: 'Números',
      icon: '🔢',
      phrases: [
        Phrase(
          spanish: 'Uno',
          translations: {
            'en': 'One',
            'fr': 'Un',
            'de': 'Eins',
            'it': 'Uno',
            'pt': 'Um',
            'ja': '一 (Ichi)',
            'zh': '一 (Yī)',
          },
        ),
        Phrase(
          spanish: 'Dos',
          translations: {
            'en': 'Two',
            'fr': 'Deux',
            'de': 'Zwei',
            'it': 'Due',
            'pt': 'Dois',
            'ja': '二 (Ni)',
            'zh': '二 (Èr)',
          },
        ),
        Phrase(
          spanish: 'Tres',
          translations: {
            'en': 'Three',
            'fr': 'Trois',
            'de': 'Drei',
            'it': 'Tre',
            'pt': 'Três',
            'ja': '三 (San)',
            'zh': '三 (Sān)',
          },
        ),
        Phrase(
          spanish: 'Cuatro',
          translations: {
            'en': 'Four',
            'fr': 'Quatre',
            'de': 'Vier',
            'it': 'Quattro',
            'pt': 'Quatro',
            'ja': '四 (Shi/Yon)',
            'zh': '四 (Sì)',
          },
        ),
        Phrase(
          spanish: 'Cinco',
          translations: {
            'en': 'Five',
            'fr': 'Cinq',
            'de': 'Fünf',
            'it': 'Cinque',
            'pt': 'Cinco',
            'ja': '五 (Go)',
            'zh': '五 (Wǔ)',
          },
        ),
        Phrase(
          spanish: 'Diez',
          translations: {
            'en': 'Ten',
            'fr': 'Dix',
            'de': 'Zehn',
            'it': 'Dieci',
            'pt': 'Dez',
            'ja': '十 (Jū)',
            'zh': '十 (Shí)',
          },
        ),
      ],
    ),
  ];
}
