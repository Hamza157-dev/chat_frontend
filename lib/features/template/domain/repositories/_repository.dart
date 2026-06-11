import 'package:chat_user/features/template/domain/entities/_entity.dart';

abstract class TemplateRepository {
  Future<TemplateEntity> getTemplate();
}
