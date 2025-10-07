import 'package:flutter_bloc_complete_series/config/app_url.dart';
import 'package:flutter_bloc_complete_series/data/network/network_services_api.dart';
import 'package:flutter_bloc_complete_series/models/user/user_model.dart';

class LoginRepository {
  final _api = NetworkServicesApi();

  Future<UserModel> loginApi(dynamic data) async {
    final response = await _api.postApi(AppUrl.loginUrl, data);

    return UserModel.fromJson(response);
  }

}
