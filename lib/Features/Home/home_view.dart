import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/Core/Helper/app_helper.dart';
import 'package:news/Core/utils/app_styles.dart';
import 'package:news/Cubit/Home_cubit/news_cubit.dart';
import 'package:news/Cubit/Theme_cubit.dart/theme_cubit.dart';
import 'package:news/Features/Home/Widgets/build_home.dart';
import 'package:news/Features/Home/Widgets/category_widget.dart';
import 'package:news/Features/Home/news_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    var themeCubit = BlocProvider.of<ThemeCubit>(context);
    var isDark = themeCubit.themeMode == ThemeMode.dark;
    // var newsCubit = BlocProvider.of<NewsCubit>(context);
    return BlocProvider(
      create: (context) => NewsCubit(),
      child: Scaffold(
        drawer: buildDrawer(size: size, themeCubit: themeCubit),
        appBar: buildAppBar(
          title: "Home",
          context: context,
          
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: size.height * 0.02), //! 16
                  Text(
                    "Good Morning\nHere is Some News For You",
                    textAlign: TextAlign.start,
                    style: AppStyles.textStyleMedium24,
                  ),
                  SizedBox(height: size.height * 0.02), //! 16
                  ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: AppHelper.categories.length,
                    itemBuilder: (context, index) {
                      if (index % 2 == 0) {
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: BlocProvider.of<NewsCubit>(context)
                                    ..getSources(
                                      category:
                                          AppHelper.categories[index].title,
                                    ),
                                  child: NewsView(),
                                ),
                              ),
                            );
                          },
                          child: CategoryWidgetRight(
                            isDark: isDark,
                            category: AppHelper.categories[index],
                          ),
                        );
                      } else {
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: BlocProvider.of<NewsCubit>(context)
                                    ..getSources(
                                      category:
                                          AppHelper.categories[index].title,
                                    ),
                                  child: NewsView(),
                                ),
                              ),
                            );
                          },
                          child: CategoryWidgetLeft(
                            isDark: isDark,
                            category: AppHelper.categories[index],
                          ),
                        );
                      }
                    },
                    separatorBuilder: (context, index) =>
                        SizedBox(height: size.height * 0.02),
                  ),
                  SizedBox(height: size.height * 0.02),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// SizedBox(height: size.height * 0.03), //! 24
