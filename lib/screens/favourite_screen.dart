import 'package:abu_talhaj/const/all_colors.dart';
import 'package:abu_talhaj/const/all_sizes.dart';
import 'package:abu_talhaj/const/all_styles.dart';
import 'package:abu_talhaj/controller/favourite_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  final FavouriteController controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AllColors.primaryColor,
        title: Text(
          "Favourite",
          style: TextStyle(
            fontSize: AllSizes.large,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.favList.length,
          itemBuilder: (context, index) {
            final item = controller.favList[index];

            return ListTile(
              leading: Image.asset(item.image, height: 50),
              title: Text(item.text),
              subtitle: Text(item.rating),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  controller.removeFavourite(index);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
