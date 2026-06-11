import 'package:dio/dio.dart';
import 'package:chat_user/core/constants/api_constants.dart';
import 'package:chat_user/core/networking/dio_client.dart';
import 'package:chat_user/core/networking/error/error_mapper.dart';
import 'package:chat_user/features/template/data/models/_model.dart';

abstract class TemplateRemoteDataSource {
  Future<List<TemplateModel>> getTemplates();
}

class TemplateRemoteDataSourceImpl implements TemplateRemoteDataSource {
  final DioClient dioClient;

  TemplateRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<TemplateModel>> getTemplates() async {
    try {
      final response = await dioClient.get(ApiEndPoints.chats);
      final List<dynamic> data = response.data as List<dynamic>? ?? [];
      return data
          .map(
            (json) =>
                TemplateModel.fromJson(json as Map<String, dynamic>? ?? {}),
          )
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDio(e);
    }
  }
}
