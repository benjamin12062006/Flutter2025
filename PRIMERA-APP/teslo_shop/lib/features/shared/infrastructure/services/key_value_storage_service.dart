// Servicio de almacenamiento de clave-valor (Shared Infrastructure)
abstract class KeyValueStorageService {
  Future<void> setKeyValue<T>(String key, T value); // Asocia una clave con un valor 
  Future<T?> getKeyValue<T>(String key); // da el valor asociado a la clave
  Future<bool> removeKey(String key); // Elimina una clave y su valor
}
