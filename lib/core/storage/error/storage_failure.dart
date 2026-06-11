abstract class StorageFailure {
  final String message;
  const StorageFailure(this.message);
}

class StorageReadFailure extends StorageFailure {
  const StorageReadFailure([super.message = 'Storage read failure']);
}

class StorageWriteFailure extends StorageFailure {
  const StorageWriteFailure([super.message = 'Storage write failure']);
}

class StorageDeleteFailure extends StorageFailure {
  const StorageDeleteFailure([super.message = 'Storage delete failure']);
}

class StorageNotFoundFailure extends StorageFailure {
  const StorageNotFoundFailure([super.message = 'Storage item not found']);
}

class UnknownStorageFailure extends StorageFailure {
  const UnknownStorageFailure([super.message = 'Unknown storage error']);
}