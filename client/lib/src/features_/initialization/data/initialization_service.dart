class InitializationService {
  Future<void> init() {
    return Future.delayed(Duration(seconds: 3));
  }
}