import 'package:shared_preferences/shared_preferences.dart';
import 'package:teslo_app_renovate/features/shared/infrastructure/services/key_value_storage_service.dart';

class KeyValueStorageServiceImpl extends KeyValueStorageService {

  Future<SharedPreferences> getSharedPreferences() async {
    return await SharedPreferences.getInstance(); // Obtiene la instancia de SharedPreferences
  }





  @override
  Future<T?> getKeyValue<T>(String key) async {
    final prefs = await getSharedPreferences();
    switch (T){
      case int: 
        return prefs.getInt(key) as T?;
      case String:
        return prefs.getString(key) as T?;    
      default:
        throw UnimplementedError('Tipo no soportado');
    }
  }

  @override
  Future<bool> removeKey(String key)async {
    final prefs = await getSharedPreferences();
    return prefs.remove(key); // Elimina la clave y su valor asociado
  }

  @override
  Future<void> setKeyValue<T>(String key, T value) async {
    final prefs = await getSharedPreferences();
    switch (T){
      case int: 
        prefs.setInt(key, value as int); // Almacena un valor entero
        break;
      case String:
        prefs.setString(key, value as String); // Almacena un valor de cadena
        break;
    
      default:
        throw UnimplementedError('Tipo no soportado');
    }
  }

}
