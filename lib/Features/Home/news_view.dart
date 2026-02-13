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
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          if (state is NewsArticlesSuccess || state is NewsSourcesSuccess) {
            return SafeArea(
              child: DefaultTabController(
                length: newsCubit.sources.length,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      TabBar(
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
                      Expanded(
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
                                        article:
                                            newsCubit.articles[articleIndex],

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
                      ),
                    ],
                  ),
                ),
              ),
            );
          } else if (state is NewsArticlesFailure ||
              state is NewsSourcesFailure) {
            return Center(child: Text("Something went wrong"));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  buildBottomSheet({required bool isDark, required ArticleModel article}) {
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
