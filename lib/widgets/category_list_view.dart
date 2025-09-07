import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/category_cart.dart';
import 'package:news_app/services/category_services.dart';

class CategoryListView extends StatefulWidget {
  CategoryListView({super.key});

  @override
  State<CategoryListView> createState() => _CategoryListViewState();
}

class _CategoryListViewState extends State<CategoryListView> {
  List<CategoryModel> categories = [];

  bool isLoading = true;

  Future<void> getData() async {
    categories = await CategoryServices(Dio()).getCategory();
    isLoading = !isLoading;
    setState(() {});
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? CircularProgressIndicator()
        : SizedBox(
            height: 80,
            child: ListView.builder(
              itemCount: categories.length,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return CategoryCart(categoryModel: categories[index]);
              },
            ),
          );
  }
}
