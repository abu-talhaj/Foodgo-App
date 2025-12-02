import 'package:abu_talhaj/const/all_colors.dart';
import 'package:abu_talhaj/const/all_styles.dart';
import 'package:abu_talhaj/controller/favourite_controller.dart';
import 'package:abu_talhaj/model/favourite_model.dart';
import 'package:abu_talhaj/screens/details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController searchClt = TextEditingController();
  final FavouriteController favouriteController = Get.put(FavouriteController());

  @override
  void dispose() {
    super.dispose();
    searchClt.dispose();
  }

  List<String> text = [
    "All",
    "Combos",
    "Sliders",
    "Classic",
    "Combos",
    "Sliders",
    "Classic",
    "Combos",
    "Sliders",
    "Classic",
    "Combos",
    "Sliders",
    "Classic",
    "Combos",
    "Sliders",
    "Classic",
    "Combos",
    "Sliders",
    "Classic",
    "Combos",
    "Sliders",
    "Classic",
    "Combos",
    "Sliders",
    "Classic",
    "Combos",
    "Sliders",
    "Classic",
  ];
  List<Map> berger = [
    {
      "images": "assets/image/png/berger.png",
      "text": "Cheeseburger",
      "title": "Cheeseburger Wendy's Burger",
      "subtitle":
          "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
      "rating": "4.8",
    },
    {
      "images": "assets/image/png/berger1.png",
      "text": "Hamburger",
      "title": "Hamburger Veggie Burger",
      "subtitle":
          "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles, all served on a soft, toasted bun. ",
      "rating": "4.3",
    },
    {
      "images": "assets/image/png/berger2.png",
      "text": "Hamburger Chicken",
      "title": "Hamburger Chicken Burger",
      "subtitle":
          "Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!",
      "rating": "4.7",
    },
    {
      "images": "assets/image/png/berger3.png",
      "text": "Fried Chicken",
      "title": "Fried Chicken Burger",
      "subtitle":
          "Indulge in our crispy and savory Fried Chicken Burger, made with a juicy chicken patty, hand-breaded and deep-fried to perfection, served on a warm bun with lettuce, tomato, and a creamy sauce.",
      "rating": "4.1",
    },
    {
      "images": "assets/image/png/berger.png",
      "text": "Cheeseburger",
      "title": "Cheeseburger Wendy's Burger",
      "subtitle":
          "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
      "rating": "4.8",
    },
    {
      "images": "assets/image/png/berger1.png",
      "text": "Hamburger",
      "title": "Hamburger Veggie Burger",
      "subtitle":
          "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles, all served on a soft, toasted bun. ",
      "rating": "4.3",
    },
    {
      "images": "assets/image/png/berger2.png",
      "text": "Hamburger Chicken",
      "title": "Hamburger Chicken Burger",
      "subtitle":
          "Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!",
      "rating": "4.7",
    },
    {
      "images": "assets/image/png/berger3.png",
      "text": "Fried Chicken",
      "title": "Fried Chicken Burger",
      "subtitle":
          "Indulge in our crispy and savory Fried Chicken Burger, made with a juicy chicken patty, hand-breaded and deep-fried to perfection, served on a warm bun with lettuce, tomato, and a creamy sauce.",
      "rating": "4.1",
    },
    {
      "images": "assets/image/png/berger.png",
      "text": "Cheeseburger",
      "title": "Cheeseburger Wendy's Burger",
      "subtitle":
          "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
      "rating": "4.8",
    },
    {
      "images": "assets/image/png/berger1.png",
      "text": "Hamburger",
      "title": "Hamburger Veggie Burger",
      "subtitle":
          "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles, all served on a soft, toasted bun. ",
      "rating": "4.3",
    },
    {
      "images": "assets/image/png/berger2.png",
      "text": "Hamburger Chicken",
      "title": "Hamburger Chicken Burger",
      "subtitle":
          "Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!",
      "rating": "4.7",
    },
    {
      "images": "assets/image/png/berger3.png",
      "text": "Fried Chicken",
      "title": "Fried Chicken Burger",
      "subtitle":
          "Indulge in our crispy and savory Fried Chicken Burger, made with a juicy chicken patty, hand-breaded and deep-fried to perfection, served on a warm bun with lettuce, tomato, and a creamy sauce.",
      "rating": "4.1",
    },
    {
      "images": "assets/image/png/berger.png",
      "text": "Cheeseburger",
      "title": "Cheeseburger Wendy's Burger",
      "subtitle":
          "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
      "rating": "4.8",
    },
    {
      "images": "assets/image/png/berger1.png",
      "text": "Hamburger",
      "title": "Hamburger Veggie Burger",
      "subtitle":
          "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles, all served on a soft, toasted bun. ",
      "rating": "4.3",
    },
    {
      "images": "assets/image/png/berger2.png",
      "text": "Hamburger Chicken",
      "title": "Hamburger Chicken Burger",
      "subtitle":
          "Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!",
      "rating": "4.7",
    },
    {
      "images": "assets/image/png/berger3.png",
      "text": "Fried Chicken",
      "title": "Fried Chicken Burger",
      "subtitle":
          "Indulge in our crispy and savory Fried Chicken Burger, made with a juicy chicken patty, hand-breaded and deep-fried to perfection, served on a warm bun with lettuce, tomato, and a creamy sauce.",
      "rating": "4.1",
    },
    {
      "images": "assets/image/png/berger.png",
      "text": "Cheeseburger",
      "title": "Cheeseburger Wendy's Burger",
      "subtitle":
          "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
      "rating": "4.8",
    },
    {
      "images": "assets/image/png/berger1.png",
      "text": "Hamburger",
      "title": "Hamburger Veggie Burger",
      "subtitle":
          "Enjoy our delicious Hamburger Veggie Burger, made with a savory blend of fresh vegetables and herbs, topped with crisp lettuce, juicy tomatoes, and tangy pickles, all served on a soft, toasted bun. ",
      "rating": "4.3",
    },
    {
      "images": "assets/image/png/berger2.png",
      "text": "Hamburger Chicken",
      "title": "Hamburger Chicken Burger",
      "subtitle":
          "Our chicken burger is a delicious and healthier alternative to traditional beef burgers, perfect for those looking for a lighter meal option. Try it today and experience the mouth-watering flavors of our Hamburger Chicken Burger!",
      "rating": "4.7",
    },
    {
      "images": "assets/image/png/berger3.png",
      "text": "Fried Chicken",
      "title": "Fried Chicken Burger",
      "subtitle":
          "Indulge in our crispy and savory Fried Chicken Burger, made with a juicy chicken patty, hand-breaded and deep-fried to perfection, served on a warm bun with lettuce, tomato, and a creamy sauce.",
      "rating": "4.1",
    },
  ];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            SizedBox(
              height: 100.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/image/png/Foodgo.png",
                          height: 50.h,
                        ),
                        Text(
                          "Order your favourite food!",
                          style: AllStyles.titleTextStyle,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Image.asset(
                        "assets/image/png/photo.png",
                        height: 50.h,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextField(
                    controller: searchClt,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: AllColors.lightGrayColor,
                      prefixIcon: Icon(Icons.search, color: Colors.white),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 4.h),
                Container(
                  height: 40.h,
                  width: 40.w,
                  color: AllColors.primaryColor,
                  child: Icon(Icons.edit_note, color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            SizedBox(
              height: 40.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: text.length,
                itemBuilder: (context, index) {
                  return selectedIndex == index
                      ? selectedtext(text[index])
                      : unselectedtext(text[index], index);
                },
              ),
            ),
            SizedBox(height: 20.h),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 5,
                  crossAxisSpacing: 5,
                ),
                itemCount: berger.length,
                itemBuilder: (context, index) {
                  final ber = berger[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsScreen(
                            images: ber["images"],
                            text: ber["text"],
                            title: ber["title"],
                            subtitle: ber["subtitle"],
                            rating: ber["rating"].toString(),
                          ),
                        ),
                      );
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 120.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              image: DecorationImage(
                                image: AssetImage(ber["images"]),
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              Text(ber["text"]),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.star,
                                          color: Colors.deepOrange,
                                        ),
                                        SizedBox(width: 6.w),
                                        Text(ber["rating"]),
                                      ],
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        favouriteController.isFavourite(ber["title"])
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: Colors.red,
                                      ),
                                      onPressed: () {
                                        FavouriteModel item = FavouriteModel(
                                          image: ber["images"],
                                          text: ber["text"],
                                          title: ber["title"],
                                          subtitle: ber["subtitle"],
                                          rating: ber["rating"],
                                        );

                                        if (favouriteController.isFavourite(ber["title"])) {
                                          int index = favouriteController.favList
                                              .indexWhere((e) => e.title == ber["title"]);
                                          favouriteController.removeFavourite(index);
                                        } else {
                                          favouriteController.addFavourite(item);
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  unselectedtext(String text, int index) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: InkWell(
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: AllColors.whiteColor,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 12,
              right: 12,
              top: 6,
              bottom: 8,
            ),
            child: Center(child: Text(text, style: AllStyles.titleTextStyle)),
          ),
        ),
      ),
    );
  }

  selectedtext(String text) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        decoration: BoxDecoration(
          color: AllColors.primaryColor,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            left: 12,
            right: 12,
            top: 6,
            bottom: 8,
          ),
          child: Center(child: Text(text, style: AllStyles.subtitleTextStyle)),
        ),
      ),
    );
  }
}
