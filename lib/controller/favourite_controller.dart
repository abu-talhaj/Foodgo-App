import 'package:abu_talhaj/model/favourite_model.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

class FavouriteController extends GetxController {
  RxList<FavouriteModel> favList = <FavouriteModel>[].obs;

  late Box favBox;

  @override
  void onInit() async {
    favBox = await Hive.openBox("favourites");

    loadFavourites();

    super.onInit();
  }

  void loadFavourites() {
    favList.clear();
    for (var item in favBox.values) {
      favList.add(FavouriteModel.fromMap(Map<String, dynamic>.from(item)));
    }
  }

  void addFavourite(FavouriteModel item) {
    favBox.add(item.toMap());
    favList.add(item);
  }

  void removeFavourite(int item) {
    favBox.deleteAt(item);
    favList.removeAt(item);
  }

  bool isFavourite(String title) {
    return favList.any((e) => e.title == title);
  }
}
