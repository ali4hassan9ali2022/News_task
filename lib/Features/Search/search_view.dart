import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/Core/Widgets/custom_text_form_field.dart';
import 'package:news/Core/utils/app_styles.dart';
import 'package:news/Cubit/Home_cubit/news_cubit.dart';
import 'package:news/Cubit/Home_cubit/news_state.dart';
import 'package:news/Cubit/Theme_cubit.dart/theme_cubit.dart';
import 'package:news/Features/Home/Widgets/build_home.dart';
import 'package:news/Features/Home/Widgets/news_widget.dart';
import 'package:news/Features/Web/web_view.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    var themeCubit = BlocProvider.of<ThemeCubit>(context);
    var isDark = themeCubit.themeMode == ThemeMode.dark;
    var newsCubit = BlocProvider.of<NewsCubit>(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              CustomTextFormField(
                controller: newsCubit.searchController,
                onChanged: (value) {
                  newsCubit.searchArticles(query: value);
                },
                suffixIcon: IconButton(
                  onPressed: () {
                    newsCubit.searchController.clear();
                    newsCubit.searchArticles(query: newsCubit.sources[0].id);
                  },
                  icon: Icon(Icons.cancel_rounded, color: Colors.white),
                ),
                hintText: "Search",
                hintStyle: AppStyles.textStyleMedium20.copyWith(
                  color: Colors.white,
                ),
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              SizedBox(height: size.height * 0.02),
              BlocBuilder<NewsCubit, NewsState>(
                builder: (context, state) {
                  if (state is NewsArticlesLoading) {
                    return Expanded(
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  } else if (state is NewsArticlesFailure) {
                    return Expanded(
                      child: const Center(child: Text("No articles found")),
                    );
                  } else if (state is NewsArticlesSuccess) {
                    final articles = state.articles;
                    if (articles.isEmpty) {
                      return Expanded(
                        child: const Center(child: Text("No articles found")),
                      );
                    }
                  }
                  return Expanded(
                    child: ListView.separated(
                      itemBuilder: (context, articleIndex) => InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            backgroundColor: Colors.transparent,
                            context: context,
                            builder: (context) {
                              return buildBottomSheet(
                                onTap: () {
                                  if (newsCubit.articles[articleIndex].url ==
                                          null ||
                                      newsCubit
                                          .articles[articleIndex]
                                          .url!
                                          .isEmpty) {
                                    return [];
                                  }

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => NewsWebView(
                                        url: newsCubit
                                            .articles[articleIndex]
                                            .url!,
                                      ),
                                    ),
                                  );
                                },
                                article: newsCubit.articles[articleIndex],

                                isDark: isDark,
                              );
                            },
                          );
                        },
                        child: NewsWidget(
                          isDark: isDark,
                          articleModel: newsCubit.articles[articleIndex],
                        ),
                      ),
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 16),
                      itemCount: newsCubit.articles.length,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
