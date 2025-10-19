import 'package:clean_architecture/core/error/failures.dart';

String mapFailureToMessage(Failure failure) {
  if (failure is ServerFailure) {
    return 'Ошибка сервера. Попробуйте позже';
  } else if (failure is CacheFailure) {
    return 'Нет сохраненных данных';
  } else if (failure is ValidationFailure) {
    return 'Проверьте введенные данные';
  }
  return 'Неизвестная ошибка';
}
