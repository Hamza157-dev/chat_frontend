import 'storage_exception.dart';
import 'storage_failure.dart';

class StorageErrorMapper {
  static StorageFailure map(Exception exception) {
    if (exception is StorageReadException) {
      return StorageReadFailure(exception.message);
    }
    if (exception is StorageWriteException) {
      return StorageWriteFailure(exception.message);
    }
    if (exception is StorageDeleteException) {
      return StorageDeleteFailure(exception.message);
    }
    if (exception is StorageNotFoundException) {
      return StorageNotFoundFailure(exception.message);
    }
    return const UnknownStorageFailure();
  }
}