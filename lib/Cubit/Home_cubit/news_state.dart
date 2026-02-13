import 'package:news/Models/News/article_model.dart';
import 'package:news/Models/Sources/source_model.dart';

abstract class NewsState {}

class NewsInitial extends NewsState {}

class NewsSourcesLoading extends NewsState {}
class NewsSourcesSuccess extends NewsState {
  final List<SourceModel> sources;
  NewsSourcesSuccess(this.sources);

}
class NewsSourcesFailure extends NewsState {
  final String errorMessage;
  NewsSourcesFailure(this.errorMessage);
}
class NewsArticlesLoading extends NewsState {}
class NewsArticlesSuccess extends NewsState {
  final List<ArticleModel> articles;
  NewsArticlesSuccess(this.articles);
}
class NewsArticlesFailure extends NewsState {
  final String errorMessage;
  NewsArticlesFailure(this.errorMessage);
}

