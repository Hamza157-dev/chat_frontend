import 'package:chat_user/features/template/domain/entities/_entity.dart';
import 'package:chat_user/features/template/domain/repositories/_repository.dart';

class TemplateRepositoryImpl implements TemplateRepository {
  @override
  Future<TemplateEntity> getTemplate() async {
    return TemplateEntity(id: '1');
  }
}
