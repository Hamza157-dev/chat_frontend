import 'package:equatable/equatable.dart';

class TemplateEntity extends Equatable {
  final String id;

  const TemplateEntity({required this.id});

  @override
  List<Object?> get props => [id];
}
