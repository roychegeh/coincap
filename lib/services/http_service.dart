import 'package:coincap/models/app_config.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';


class HTTPService {
  final Dio dio= Dio();

  AppConfig? _appConfig;
  String? _base_url;
  String? _api_key;

  HTTPService() {
    _appConfig = GetIt.instance.get<AppConfig>();
    _base_url = _appConfig!.COIN_API_BASE_URL;
    _api_key = _appConfig!.API_KEY;
  }

  Future<Response?> get(String path) async {
    try {
      String url = "$_base_url$path";
      Response response = await dio.get(
          url,
        options: Options(headers: {"API_KEY": _api_key})
      );

      print(response);
      return response;
    } catch (e) {
      print("HTTPService: Unable to perform Get request.");
      print(e);
    }
  }
}
