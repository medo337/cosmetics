import 'package:cosmetics_1/core/design/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CategoryView extends StatefulWidget {
  const CategoryView({super.key});

  @override
  State<CategoryView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoryView> {
  final list = [
    _CategoriesModel(title: "Bundles", img: "assets/images/category1.jpg"),
    _CategoriesModel(title: "Perfumes", img: "assets/images/category2.jpg"),
    _CategoriesModel(title: "Makeup", img: "assets/images/category3.jpg"),
    _CategoriesModel(title: "Skin Care", img: "assets/images/category4.jpg"),
    _CategoriesModel(title: "Gifts", img: "assets/images/category5.jpg"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 150,
        backgroundColor: AppColors.scaffoldBg,
        surfaceTintColor: Colors.transparent,
        title: Column(
          children: [
            Text(
              "Categories",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.navy,
              ),
            ),
            SizedBox(height: 24),
            TextFormField(
              cursorColor: AppColors.navy,
              decoration: InputDecoration(
                hintText: "Search",
                hintStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.hintText,
                ),
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(
                    "assets/icons/search-icon.svg",
                    fit: BoxFit.scaleDown,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide(color: AppColors.searchBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.searchBorder),
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) => _Items(model: list[index]),
              separatorBuilder: (context, index) => SizedBox(height: 0),
              itemCount: list.length,
            ),
          ),
          SizedBox(height: 60),
        ],
      ),
    );
  }
}

class _CategoriesModel {
  String title, img;

  _CategoriesModel({required this.title, required this.img});
}

class _Items extends StatelessWidget {
  final _CategoriesModel model;

  const _Items({required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        ListTile(
          onTap: () {},
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              model.img,
              height: 69,
              width: 64,
              fit: BoxFit.fill,
            ),
          ),
          title: Text(
            model.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: AppColors.navy,
            ),
          ),
          trailing: SvgPicture.asset("assets/icons/forward.svg"),
        ),
        SizedBox(height: 31),
        Divider(color: AppColors.divider,),
      ],
    );
  }
}
