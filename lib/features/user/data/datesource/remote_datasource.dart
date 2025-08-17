import 'package:clean_arch_me/core/databases/api/api_consumer.dart';
import 'package:clean_arch_me/core/databases/api/endpoits.dart';
import 'package:clean_arch_me/core/params/params.dart';
import 'package:clean_arch_me/features/user/data/model/user_model.dart';

class RemoteDatasource {
  final ApiConsumer api;

  RemoteDatasource({required this.api});
  Future<UserModel> getUser(UserParams params) async {
    var response = await api.get("${Endpoits.user}${params.id}");
    return UserModel.fromJson(response);
  }
}
