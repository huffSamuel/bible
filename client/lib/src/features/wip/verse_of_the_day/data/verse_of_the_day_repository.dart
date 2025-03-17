import '../domain/verse_of_the_day.dart';

class VerseOfTheDayRepository {
  VerseOfTheDay get() {
    return VerseOfTheDay(
      translation: 'ESV',
      reference: 'Hebrews 13:6',
      text:
          'So we can confidently say, “The Lord is my helper; I will not fear; what can man do to me?”',
    );
  }
}
