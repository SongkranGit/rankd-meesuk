import 'package:dio/dio.dart';
import 'package:rankdmeesuk/app/middleware/api/api_client.dart';
import 'package:rankdmeesuk/app/middleware/api/api_endpoints.dart';
import 'package:rankdmeesuk/app/modules/knowledge/models/knowledge.dart';
import 'package:rankdmeesuk/app/modules/knowledge/models/knowledge_list_response.dart';

abstract class IKnowledgeService {
  Future<KnowledgeListResponse> fetchKnowledgeList();

  Future<Knowledge> getKnowledgeById(String id);
}

class KnowledgeService implements IKnowledgeService {
  @override
  Future<KnowledgeListResponse> fetchKnowledgeList() async {
    Response response = await ApiClient().get(ApiEndpoints.KNOWLEDGE_LIST);
    return KnowledgeListResponse.fromJson(response.data);
  }

  @override
  Future<Knowledge> getKnowledgeById(String id) async {
    Response response = await ApiClient().get(ApiEndpoints.KNOWLEDGE_BY_ID.replaceAll("{knowledge_id}", id));
    return Knowledge.fromJson(response.data);
  }
}
