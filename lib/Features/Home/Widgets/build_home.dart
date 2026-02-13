import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/Core/Widgets/custom_button.dart';
import 'package:news/Core/utils/app_assets.dart';
import 'package:news/Core/utils/app_styles.dart';
import 'package:news/Cubit/Home_cubit/news_cubit.dart';
import 'package:news/Cubit/Theme_cubit.dart/theme_cubit.dart';
import 'package:news/Features/Search/search_view.dart';
import 'package:news/Models/News/article_model.dart';

buildAppBar({
  required String title,
  required BuildContext context,
  NewsCubit? newsCubit,
}) {
  return AppBar(
    centerTitle: true,
    title: Text(title, style: AppStyles.textStyleMedium20),
    actions: [
      IconButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  BlocProvider.value(value: newsCubit!, child: SearchView()),
            ),
          );
        },
        icon: Icon(Icons.search),
      ),
    ],
  );
}

buildDrawer({required Size size, ThemeCubit? themeCubit}) {
  return Drawer(
    backgroundColor: Colors.black,
    child: Column(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 65),
          decoration: BoxDecoration(color: Colors.white),
          child: Center(
            child: Text(
              "News App",
              style: AppStyles.textStyleBold24.copyWith(color: Colors.black),
            ),
          ),
        ),
        SizedBox(height: size.height * 0.02),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              buildTitleDrawer(title: "Go To Home", icon: Icons.home_outlined),
              Divider(color: Colors.white, height: 48),
              buildTitleDrawer(title: "Theme", icon: Icons.dark_mode),
              SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: themeCubit!.themeMode == ThemeMode.light
                        ? "Light"
                        : "Dark",
                    dropdownColor: Colors.black,
                    iconEnabledColor: Colors.white,
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                    items: [
                      DropdownMenuItem(
                        value: "Light",
                        child: Text(
                          "Light",
                          style: AppStyles.textStyleMedium20.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                      DropdownMenuItem(
                        value: "Dark",
                        child: Text(
                          "Dark",
                          style: AppStyles.textStyleMedium20.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      value == "Light"
                          ? themeCubit.updateTheme(ThemeMode.light)
                          : themeCubit.updateTheme(ThemeMode.dark);
                    },
                  ),
                ),
              ),
              Divider(color: Colors.white, height: 48),
              buildTitleDrawer(title: "Language", icon: Icons.language),
              SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: "Arbic",
                    dropdownColor: Colors.black,
                    iconEnabledColor: Colors.white,
                    style: const TextStyle(color: Colors.white, fontSize: 18),
                    items: [
                      DropdownMenuItem(
                        value: "English",
                        child: Text(
                          "English",
                          style: AppStyles.textStyleMedium20.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                      DropdownMenuItem(
                        value: "Arbic",
                        child: Text(
                          "Arbic",
                          style: AppStyles.textStyleMedium20.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                    onChanged: (value) {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

buildTitleDrawer({required String title, required IconData icon}) {
  return Row(
    children: [
      Icon(icon, color: Colors.white),
      SizedBox(width: 8),
      Text(
        title,
        style: AppStyles.textStyleBold20.copyWith(color: Colors.white),
      ),
    ],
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
