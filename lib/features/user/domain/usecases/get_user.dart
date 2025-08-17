import 'package:clean_arch_me/core/error/failure.dart';
import 'package:clean_arch_me/core/params/params.dart';
import 'package:clean_arch_me/features/user/domain/entities/user_entity.dart';
import 'package:clean_arch_me/features/user/domain/repositories/user_reposeitory.dart' show UserReposeitory;
import 'package:dartz/dartz.dart';

class GetUser{
  final UserReposeitory userReposeitory;

  GetUser(this.userReposeitory);

  Future<Either<Failure, UserEntity>> call({required UserParams params}) async {
    return await userReposeitory.getUser(params: params);
  }

}