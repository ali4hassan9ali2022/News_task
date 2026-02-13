import 'package:news/Models/Sources/source_model.dart';

class SourcesResponseModel {
  final String status;
  final List<SourceModel> sources;

  SourcesResponseModel({
    required this.status,
    required this.sources,
  });

  factory SourcesResponseModel.fromJson(Map<String, dynamic> json) {
    return SourcesResponseModel(
      status: json['status'] ?? '',
      sources: (json['sources'] as List<dynamic>? ?? [])
          .map((e) => SourceModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'sources': sources.map((e) => e.toJson()).toList(),
    };
  }
}
