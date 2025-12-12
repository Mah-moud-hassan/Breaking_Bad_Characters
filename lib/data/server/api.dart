import 'package:breking_bad/constant/String.dart';
import 'package:dio/dio.dart';

class CharacterApi {
  late Dio dio;

  CharacterApi() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );
  }

  Future<List<dynamic>> getAllCharacters() async {
    try {
      Response response = await dio.get("character");
      // ✅ خلي بالك: الـ API بيرجع Map جواه results
      return response.data["results"];
    } catch (e) {
      print(e);
      return [];
    }
  }
}

