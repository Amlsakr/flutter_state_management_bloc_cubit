import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final int id;
  final String name;

  const UserModel(this.id, this.name);

  @override
  // TODO: implement props
  List<Object?> get props => [id, name];
}
