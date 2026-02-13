import 'package:news/Core/utils/app_assets.dart';
import 'package:news/Models/category_model.dart';

abstract final class AppHelper {
  static List<CategoryModel> categories = [
    CategoryModel(
      image: AppAssets.imagesGeneral,
      title: "general",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesBusniess,
      title: "business",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesSports,
      title: "sports",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesHealth,
      title: "health",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesTechnology,
      title: "technology",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesScience,
      title: "science",
      viewAll: "View All",
    ),
    CategoryModel(
      image: AppAssets.imagesEntertainment,
      title: "entertainment",
      viewAll: "View All",
    ),
  ];
}
