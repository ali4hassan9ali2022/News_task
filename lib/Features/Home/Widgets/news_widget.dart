import 'package:flutter/material.dart';
import 'package:news/Core/utils/app_assets.dart';
import 'package:news/Core/utils/app_styles.dart';
import 'package:news/Models/News/article_model.dart';

class NewsWidget extends StatelessWidget {
  const NewsWidget({
    super.key,
    required this.articleModel,
    required this.isDark,
  });
  final ArticleModel articleModel;
  final bool isDark;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: isDark ? Colors.white : Colors.black),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          articleModel.urlToImage == null
              ? Image.asset(AppAssets.imagesTest, fit: BoxFit.fill)
              : Image.network(articleModel.urlToImage ?? ""),
          SizedBox(height: 10),
          Text(
            articleModel.title ?? "",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.textStyleBold16,
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  articleModel.author ?? "By : Jon Haworth",
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: AppStyles.textStyleMedium12.copyWith(
                    color: Color(0xffA0A0A0),
                  ),
                ),
              ),
              Text(
                "15 minutes ago",
                style: AppStyles.textStyleMedium12.copyWith(
                  color: Color(0xffA0A0A0),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
