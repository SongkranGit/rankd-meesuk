import 'package:rankdmeesuk/app/modules/knowledge/models/knowledge.dart';

class KnowledgeListResponse {
  final List<Knowledge> knowledgeList;

  KnowledgeListResponse({required this.knowledgeList});

  factory KnowledgeListResponse.fromJson(List<dynamic> parsedJson) {
    List<Knowledge> list = <Knowledge>[];
    list = parsedJson.map((i) => Knowledge.fromJson(i)).toList();
    return KnowledgeListResponse(
      knowledgeList: list,
    );
  }
}
