typedef FromJson<T> = T Function(Map<String, dynamic> json);

class ResponseJsonDecodeRegistry {
  ResponseJsonDecodeRegistry._();
  static final ResponseJsonDecodeRegistry _instance =
      ResponseJsonDecodeRegistry._();
  static ResponseJsonDecodeRegistry get instance => _instance;

  final Map<Type, dynamic> _decoders = {};

  void register<T>(FromJson<T> decoder) => _decoders[T] = decoder;

  FromJson<T>? lookup<T>() => _decoders[T] as FromJson<T>?;

  FromJson<T> require<T>() {
    final d = lookup<T>();
    if (d == null) {
      throw StateError('No decoder registered for type $T');
    }
    return d;
  }

  bool isRegistered<T>() => _decoders.containsKey(T);
  void reset() => _decoders.clear();
}
