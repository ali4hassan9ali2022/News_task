import 'package:news/Core/utils/app_assets.dart';
import 'package:news/Models/category_model.dart';

abstract final class AppHelper {
  static List<CategoryModel> categories = [
    CategoryModel(
      image: AppAssets.imagesGeneral,
      title: "General",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesBusniess,
      title: "Business",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesSports,
      title: "Sports",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesHealth,
      title: "Health",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesTechnology,
      title: "Technology",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesScience,
      title: "Science",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesEntertainment,
      title: "Entertainment",
      viewAll: "View All",
    ),
  ];
}
