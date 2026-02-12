import 'package:flutter/material.dart';
import 'package:news/Core/Helper/app_helper.dart';
import 'package:news/Core/utils/app_styles.dart';
import 'package:news/Features/Home/Widgets/category_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Scaffold(
      drawer: Drawer(),
      appBar: buildAppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // SizedBox(height: size.height * 0.03), //! 24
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
                      return CategoryWidgetRight(
                        category: AppHelper.categories[index],
                      );
                    } else {
                      return CategoryWidgetLeft(
                        category: AppHelper.categories[index],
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
    );
  }

  buildAppBar() {
    return AppBar(
      centerTitle: true,
      title: Text("Home", style: AppStyles.textStyleMedium20),
      actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
    );
  }
}
