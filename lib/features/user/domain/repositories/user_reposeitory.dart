import 'package:clean_arch_me/core/error/failure.dart';
import 'package:clean_arch_me/core/params/params.dart';
import 'package:clean_arch_me/features/user/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class UserReposeitory {
  Future<Either<Failure, UserEntity>> getUser( {required UserParams params});

}
