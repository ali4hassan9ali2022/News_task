import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/Core/Widgets/custom_button.dart';
import 'package:news/Core/utils/app_assets.dart';
import 'package:news/Core/utils/app_styles.dart';
import 'package:news/Cubit/Home_cubit/news_cubit.dart';
import 'package:news/Cubit/Home_cubit/news_state.dart';
import 'package:news/Cubit/Theme_cubit.dart/theme_cubit.dart';
import 'package:news/Features/Home/Widgets/build_home.dart';
import 'package:news/Features/Home/Widgets/news_widget.dart';
import 'package:news/Features/Web/web_view.dart';
import 'package:news/Models/News/article_model.dart';

class NewsView extends StatelessWidget {
  const NewsView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    var themeCubit = BlocProvider.of<ThemeCubit>(context);
    var isDark = themeCubit.themeMode == ThemeMode.dark;
    var newsCubit = BlocProvider.of<NewsCubit>(context);
    return Scaffold(
      drawer: buildDrawer(size: size, themeCubit: themeCubit),
      appBar: buildAppBar(title: ""),
      body: BlocConsumer<NewsCubit, NewsState>(
        listener: (context, state) {
          if (state is NewsSourcesSuccess && state.sources.isNotEmpty) {
            newsCubit.getArticles(sourceId: newsCubit.sources[0].id);
          }
        },
        builder: (context, state) {
          if (state is NewsSourcesLoading) {
            return Expanded(
              child: const Center(child: CircularProgressIndicator()),
            );
          }

          if (state is NewsSourcesFailure) {
            return Expanded(
              child: Center(child: Text("Failed to load sources")),
            );
          }
          if (newsCubit.sources.isEmpty) {
            return Expanded(
              child: const Center(child: CircularProgressIndicator()),
            );
          }
          return SafeArea(
            child: DefaultTabController(
              length: newsCubit.sources.length,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    TabBar(
                      onTap: (value) {
                        newsCubit.getArticles(
                          sourceId: newsCubit.sources[value].id,
                        );
                      },
                      dividerColor: Colors.transparent,
                      tabAlignment: TabAlignment.start,
                      labelPadding: EdgeInsets.only(right: 12),
                      isScrollable: true,
                      tabs: List.generate(
                        newsCubit.sources.length,
                        (index) => Text(newsCubit.sources[index].name),
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
                    BlocBuilder<NewsCubit, NewsState>(
                      builder: (context, state) {
                        if (state is NewsArticlesSuccess) {
                          return Expanded(
                            child: TabBarView(
                              children: List.generate(newsCubit.sources.length, (
                                index,
                              ) {
                                return ListView.separated(
                                  itemBuilder: (context, articleIndex) => InkWell(
                                    onTap: () {
                                      showModalBottomSheet(
                                        backgroundColor: Colors.transparent,
                                        context: context,
                                        builder: (context) {
                                          return buildBottomSheet(
                                            onTap: () {
                                              if (newsCubit
                                                          .articles[articleIndex]
                                                          .url ==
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
                                            article: newsCubit
                                                .articles[articleIndex],

                                            isDark: isDark,
                                          );
                                        },
                                      );
                                    },
                                    child: NewsWidget(
                                      isDark: isDark,
                                      articleModel:
                                          newsCubit.articles[articleIndex],
                                    ),
                                  ),
                                  separatorBuilder: (context, index) =>
                                      SizedBox(height: 16),
                                  itemCount: newsCubit.articles.length,
                                );
                              }),
                            ),
                          );
                        } else if (state is NewsArticlesFailure ||
                            newsCubit.articles.isEmpty) {
                          return Center(child: Text("Not found articles"));
                        } else {
                          return Expanded(
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  buildBottomSheet({
    required bool isDark,
    required ArticleModel article,
    Function()? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isDark ? Colors.white : Colors.black,
        ),
        child: Column(
          children: [
            article.urlToImage == null
                ? Image.asset(AppAssets.imagesTest, fit: BoxFit.cover)
                : Image.network(
                    article.urlToImage!,
                    fit: BoxFit.fill,
                    height: 200,
                    width: double.infinity,
                  ),

            SizedBox(height: 8),
            Text(
              article.description ?? "",
              style: AppStyles.textStyleMedium14.copyWith(
                color: isDark ? Colors.black : Colors.white,
              ),
            ),
            Expanded(child: SizedBox()),
            CustomButton(
              onTap: onTap,
              width: double.infinity,
              height: 58,
              borderRadius: 8,
              color: isDark ? Colors.black : Colors.white,
              child: Center(
                child: Text(
                  "View Full Articel",
                  style: AppStyles.textStyleBold16.copyWith(
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Exception has occurred.
// RangeError (RangeError (length): Invalid value: Valid value range is empty: 0)
