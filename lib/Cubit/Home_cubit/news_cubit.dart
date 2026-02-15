import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/Cubit/Home_cubit/news_state.dart';
import 'package:news/Models/News/article_model.dart';
import 'package:news/Models/News/news_response_model.dart';
import 'package:news/Models/Sources/source_model.dart';
import 'package:news/Models/Sources/sources_response_model.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsCubit() : super(NewsInitial());
  final String _baseUrl = "https://newsapi.org/v2";
  final String _apiKey = "038db3e6297343e2b9275ec42333a688";
  Dio dio = Dio();
  List<SourceModel> sources = [];
  List<ArticleModel> articles = [];
  TextEditingController searchController = TextEditingController();

  Future<List<SourceModel>> getSources({required String category}) async {
    emit(NewsSourcesLoading());
    try {
      Response response = await dio.get(
        "$_baseUrl/top-headlines/sources?apiKey=$_apiKey&category=$category",
      );
      if (response.statusCode == 200) {
        sources = SourcesResponseModel.fromJson(response.data).sources;
        log("Source: ${sources.length}");
        emit(NewsSourcesSuccess(sources));
        return sources;
      } else {
        emit(NewsSourcesFailure(response.statusMessage ?? "Unknown error"));
        log("Source is empty: ${response.statusMessage}");
        return [];
      }
    } catch (e) {
      emit(NewsSourcesFailure(e.toString()));
      log(e.toString());
      return [];
    }
  }

  Future<List<ArticleModel>> getArticles({required String sourceId}) async {
    emit(NewsArticlesLoading());
    try {
      Response response = await dio.get(
        "$_baseUrl/everything?q=$sourceId&apiKey=$_apiKey",
      );
      if (response.statusCode == 200) {
        articles = NewsResponseModel.fromJson(response.data).articles;
        emit(NewsArticlesSuccess(articles));
        log("Articles: ${articles.length}");
        return articles;
      } else {
        emit(NewsArticlesFailure(response.statusMessage ?? "Unknown error"));
        log("Articles is empty: ${response.statusMessage}");
        return [];
      }
    } catch (e) {
      emit(NewsArticlesFailure(e.toString()));
      log(e.toString());
      return [];
    }
  }

  Future<void> searchArticles({required String query}) async {
    emit(NewsArticlesLoading());
    try {
      Response response = await dio.get(
        "$_baseUrl/everything?q=$query&apiKey=$_apiKey",
      );
      if (response.statusCode == 200) {
        articles = NewsResponseModel.fromJson(response.data).articles;
        emit(NewsArticlesSuccess(articles));
        log("Articles: ${articles.length}");
      }
    } catch (e) {
      emit(NewsArticlesFailure(e.toString()));
      log(e.toString());
    }
  }

  Timer? timer;
  void onSearchChanged({required String query}) {
    if (timer?.isActive ?? false) timer?.cancel();
    timer = Timer(Duration(milliseconds: 500), () {
      if (query.trim().isEmpty) {
        if (sources.isNotEmpty) {
          getArticles(sourceId: sources[0].id);
        }
      } else {
        searchArticles(query: query);
      }
    });
  }

  @override
  Future<void> close() {
    timer?.cancel();
    return super.close();
  }
}
