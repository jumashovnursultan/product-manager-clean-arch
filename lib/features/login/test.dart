import 'package:flutter/material.dart';

abstract class StorageService {
  Future<void> save(String key, String value);
  Future<String?> load(String key);
}

class LocalStorage implements StorageService {
  @override
  Future<String?> load(String key) {
    // TODO: implement load
    throw UnimplementedError();
  }

  @override
  Future<void> save(String key, String value) {
    // TODO: implement save
    throw UnimplementedError();
  }
}

class CloudStorage implements StorageService {
  @override
  Future<String?> load(String key) {
    // TODO: implement load
    throw UnimplementedError();
  }

  @override
  Future<void> save(String key, String value) {
    // TODO: implement save
    throw UnimplementedError();
  }
}

Widget test() {
  final storage = StorageService;
  return Screen(storage: LocalStorage());
}

class Screen extends StatelessWidget {
  const Screen({super.key, required this.storage});

  final LocalStorage storage;

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}


//LocalStorage