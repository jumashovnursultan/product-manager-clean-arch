import 'package:clean_architecture/core/utils/calculator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockWeatherService extends Mock implements WeatherService {}

void main() {
  late MockWeatherService mockWeatherService;
  late WeatherRepository repository;

  setUp(() {
    mockWeatherService = MockWeatherService();
    repository = WeatherRepository(mockWeatherService);
  });

  group('WeatherRepository', () {
    test('getCityWeather возвращает погоду', () async {
      // Arrange - настраиваем мок
      when(
        () => mockWeatherService.getWeather('Bishkek'),
      ).thenAnswer((_) async => 'Sunny in Bishkek');

      // Act - вызываем метод
      final result = await repository.getCityWeather('Bishkek');

      // Assert - проверяем результат
      expect(result, 'Sunny in Bishkek');

      // Проверяем что метод был вызван 1 раз
      verify(() => mockWeatherService.getWeather('Bishkek')).called(1);
    });

    test('getCityWeather бросает ошибку если город пустой', () {
      // Проверяем что бросается ошибка
      expect(() => repository.getCityWeather(''), throwsException);

      // Проверяем что мок НЕ был вызван (город пустой!)
      verifyNever(() => mockWeatherService.getWeather(any()));
    });

    test('getCityWeather работает с разными городами', () async {
      // Arrange - можем настроить разные ответы
      when(
        () => mockWeatherService.getWeather('Almaty'),
      ).thenAnswer((_) async => 'Rainy in Almaty');

      when(
        () => mockWeatherService.getWeather('Osh'),
      ).thenAnswer((_) async => 'Cloudy in Osh');

      // Act & Assert
      expect(await repository.getCityWeather('Almaty'), 'Rainy in Almaty');
      expect(await repository.getCityWeather('Osh'), 'Cloudy in Osh');
    });
  });

  testWidgets('HelloWidget показывает текст', (WidgetTester tester) async {
    // Arrange - "рисуем" виджет на экране теста
    await tester.pumpWidget(MaterialApp(home: HelloWidget()));

    // Assert - проверяем что текст есть на экране
    expect(find.text('Привет, Мир321!'), findsOneWidget);
  });
}
