import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:e_coemmerce/features/home_nav/home/products_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/resources/app_color.dart';
import '../../../core/resources/snack_bar.dart';
import '../../../widget/category_tab_bar.dart';
import '../../../widget/product_card.dart';
import '../../categories/categories_cubit.dart';
import '../../categories/categories_state.dart';
import '../../product_details/product_details.dart';
import 'home_cubit.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ProductsCubit()..getProducts()),
        BlocProvider(create: (context) => CategoriesCubit()..getCategories()),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, productState) {
            if (productState is ProductsFailure) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                showMySnackBar(
                  msg: productState.error,
                  type: AnimatedSnackBarType.error,
                  context: context,
                );
              });
            }

            return SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Discover",
                        style: TextStyle(
                          color: AppColor.primary,
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                                filled: true,
                                fillColor: Colors.transparent,
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(color: Color(0xffE6E6E6)),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: AppColor.secondary,
                                    width: 1.5,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                hintText: "Search for clothes...",
                                hintStyle: const TextStyle(color: Colors.grey),
                              ),
                              style: const TextStyle(color: Colors.black),
                              cursorColor: AppColor.secondary,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColor.secondary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.tune, color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),

                      SizedBox(
                        height: 45,
                        child: BlocBuilder<CategoriesCubit, CategoriesState>(
                          builder: (context, categoryState) {
                            if (productState is CategoriesLoading) {
                              const Center(
                                child: Padding(
                                  padding: EdgeInsets.only(top: 100.0),
                                  child: CircularProgressIndicator(),
                                ),
                              );
                            }

                            if (categoryState is CategoriesSuccess) {
                              return ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: categoryState.catrgories.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 5.0),
                                    child: GestureDetector(
                                      onTap: () {},
                                      child: CategoryTabBar(
                                        tabName: categoryState.catrgories[index],
                                        isSelected: index == _selectedIndex,
                                      ),
                                    ),
                                  );
                                },
                              );
                            } else {
                              return const Center(child: CircularProgressIndicator());
                            }
                          },
                        ),
                      ),

                      const SizedBox(height: 20),
                      if (productState is ProductsLoading)
                        const Center(
                          child: Padding(
                            padding: EdgeInsets.only(top: 100.0),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                      if (productState is ProductsSuccess)
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: productState.products.length,
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 20,
                            childAspectRatio: 0.68,
                          ),
                          itemBuilder: (context, index) {
                            final product = productState.products[index];
                            return ProductCard(
                              imageUrl: product.imageUrl,
                              title: product.name,
                              price: product.price,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => ProductDetails(product: product),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}