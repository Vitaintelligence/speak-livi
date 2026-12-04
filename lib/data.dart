/// Scripted sample data. The showcase has no server, account or AI model.
class Friend {
  const Friend(this.name, this.city, this.language, this.tagline, this.image);
  final String name, city, language, tagline, image;
}

const friends = [
  Friend('Mateo', 'Madrid', 'Spanish', 'Graphic designer & tapas explorer', 'assets/friends/mateo.webp'),
  Friend('Camille', 'Paris', 'French', 'Pastry apprentice & vinyl hunter', 'assets/friends/camille.webp'),
  Friend('Haru', 'Tokyo', 'Japanese', 'Record shop barista & guitarist', 'assets/friends/haru.webp'),
  Friend('Yeon', 'Seoul', 'Korean', 'Product designer & cafe explorer', 'assets/friends/yeon.webp'),
];

class Word {
  const Word(this.text, this.meaning, this.kind, this.example);
  final String text, meaning, kind, example;
}

/// Words that can be tapped in the sample chat, keyed in lower case.
const dictionary = <String, Word>{
  'qué': Word('qué', 'what / how', 'exclamation', '¡Qué bueno!'),
  'bueno': Word('bueno', 'good', 'adjective', '¡Qué bueno!'),
  'hoy': Word('hoy', 'today', 'adverb', 'Hoy hace sol en Madrid.'),
  'sol': Word('sol', 'sun', 'noun', 'Hoy hace sol en Madrid.'),
  'haces': Word('haces', 'you do', 'verb', '¿Qué haces en tu tiempo libre?'),
  'tiempo': Word('tiempo', 'time / weather', 'noun', 'en tu tiempo libre'),
  'libre': Word('libre', 'free', 'adjective', 'en tu tiempo libre'),
};

/// Words saved during this run. Seeded so the review screen is never empty.
final savedWords = <Word>[dictionary['tiempo']!, dictionary['sol']!];
