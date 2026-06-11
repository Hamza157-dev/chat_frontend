abstract class StorageException implements Exception {
  final String message;
  const StorageException(this.message);
}

class StorageReadException extends StorageException {
  const StorageReadException([super.message = 'Failed to read from storage']);
}

class StorageWriteException extends StorageException {
  const StorageWriteException([super.message = 'Failed to write to storage']);
}

class StorageDeleteException extends StorageException {
  const StorageDeleteException([super.message = 'Failed to delete from storage']);
}

class StorageNotFoundException extends StorageException {
  const StorageNotFoundException([super.message = 'Stored value not found']);
}