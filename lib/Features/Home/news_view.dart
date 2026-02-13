import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/Core/utils/app_styles.dart';
import 'package:news/Cubit/Home_cubit/news_cubit.dart';
import 'package:news/Cubit/Home_cubit/news_state.dart';
import 'package:news/Cubit/Theme_cubit.dart/theme_cubit.dart';
import 'package:news/Features/Home/Widgets/build_home.dart';
import 'package:news/Features/Home/Widgets/news_widget.dart';

class NewsView extends StatelessWidget {
  const NewsView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    var themeCubit = BlocProvider.of<ThemeCubit>(context);
    // var isDark = themeCubit.themeMode == ThemeMode.dark;
    var newsCubit = BlocProvider.of<NewsCubit>(context);
    return BlocConsumer<NewsCubit, NewsState>(
      listener: (context, state) {
        if (state is NewsSourcesSuccess && state.sources.isNotEmpty) {
          var newsCubit = BlocProvider.of<NewsCubit>(context);
          newsCubit.getArticles(sourceId: newsCubit.sources[0].id);
        }
      },
      builder: (context, state) {
        return Scaffold(
          drawer: buildDrawer(size: size, themeCubit: themeCubit),
          appBar: buildAppBar(title: ""),
          body: SafeArea(
            child: DefaultTabController(
              length: newsCubit.sources.length,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child:
                    state is NewsArticlesLoading || state is NewsSourcesLoading
                    ? Center(child: CircularProgressIndicator())
                    : Column(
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
                          state is NewsArticlesFailure &&
                                  newsCubit.articles.isEmpty
                              ? Expanded(
                                child: Center(
                                    child: Text(
                                      "No Articles Found",
                                      style: AppStyles.textStyleMedium24,
                                    ),
                                  ),
                              )
                              : Expanded(
                                  child: TabBarView(
                                    children: List.generate(
                                      newsCubit.sources.length,
                                      (index) {
                                        return ListView.separated(
                                          itemBuilder: (context, index) =>
                                              NewsWidget(
                                                articleModel:
                                                    newsCubit.articles[index],
                                              ),
                                          separatorBuilder: (context, index) =>
                                              SizedBox(height: 16),
                                          itemCount: newsCubit.articles.length,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Exception has occurred.
// RangeError (RangeError (length): Invalid value: Valid value range is empty: 0)
