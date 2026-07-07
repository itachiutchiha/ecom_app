import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_app/controller/cubit/favorites_cubit.dart';
import 'package:ecommerce_app/controller/cubit/home_page_cubit.dart';
import 'package:ecommerce_app/routes/app_routes.dart';
import 'package:ecommerce_app/theme/text_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class HomePageView extends StatelessWidget {
  const HomePageView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: MediaQuery.of(context).size.height / 6,
      onRefresh: () async => await context.read<HomePageCubit>().refresh(),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/images/banner_img.png',
                    fit: BoxFit.cover,
                  ),
                ),
                Opacity(
                  opacity: 0.3,
                  child: Container(
                    color: Colors.black,
                    width: double.infinity,
                    height: 250,
                  ),
                ),
                Positioned(
                  bottom: 26,
                  left: 16,
                  child: Text(
                    'Street clothes',
                    style: AppTextStyle.textWeightBoldColorBlack.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 37),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Sale',
                            style: AppTextStyle.textWeightBoldColorBlack,
                          ),
                          Text(
                            'View all',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'Super summer sale',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF9B9B9B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    height: 270,
                    child: BlocBuilder<HomePageCubit, HomePageState>(
                      builder: (context, state) {
                        if (context.read<HomePageCubit>().firtLoad == true) {
                          return ListView.separated(
                            itemCount: 5,
                            scrollDirection: Axis.horizontal,
                            separatorBuilder: (context, index) =>
                                SizedBox(width: 20),
                            itemBuilder: (context, index) =>
                                StudentCardSkeleton(),
                          );
                        }
                        if (state is HomePageLoadingState) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (state is HomePageFailureState) {
                          return Center(child: Text(state.errorMessage));
                        }
                        if (state is HomePageLoadedState) {
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.discountProductsList.length,
                            separatorBuilder: (context, index) =>
                                SizedBox(width: 20),
                            itemBuilder: (context, index) {
                              final product = state.discountProductsList[index];
                              return InkWell(
                                onTap: () =>
                                    Navigator.of(
                                      context,
                                      rootNavigator: true,
                                    ).pushNamed(
                                      AppRoutes.productDetailsPageRoute,
                                      arguments: product,
                                    ),
                                child: Stack(
                                  children: [
                                    Container(
                                      width: 150,
                                      // color: Colors.green,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            child: CachedNetworkImage(
                                              height: 184,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                              imageUrl: product.imageUrl,
                                              placeholder: (context, url) =>
                                                  Shimmer.fromColors(
                                                    baseColor:
                                                        Colors.grey[300]!,
                                                    highlightColor:
                                                        Colors.grey[100]!,
                                                    child: Container(
                                                      width: double.infinity,
                                                      height: 184,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Icon(Icons.error),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: List.generate(5, (index) {
                                              return Icon(
                                                Icons.star_rate_rounded,
                                                color: Colors.amber,
                                                size: 16,
                                              );
                                            }),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            product.title,
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Color(0xFF9B9B9B),
                                            ),
                                          ),
                                          // const SizedBox(height: 4),
                                          Text(
                                            product.category,
                                            style: AppTextStyle
                                                .textWeightBoldColorBlack
                                                .copyWith(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                '${product.price}\$',
                                                style: TextStyle(
                                                  decoration: TextDecoration
                                                      .lineThrough,
                                                  decorationColor: Color(
                                                    0xFF9B9B9B,
                                                  ),
                                                  color: Color(0xFF9B9B9B),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                '${product.price}\$',
                                                style: TextStyle(
                                                  color: Color(0xFFDB3022),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Positioned(
                                      top: 8,
                                      left: 8,
                                      child: Container(
                                        width: 40,
                                        height: 25,
                                        decoration: BoxDecoration(
                                          color: Color(0XFFDB3022),
                                          borderRadius: BorderRadius.circular(
                                            29,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            '${product.discount}%',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 164,
                                      right: 0,
                                      child:
                                          BlocBuilder<
                                            FavoritesCubit,
                                            FavoritesState
                                          >(
                                            builder: (context, favState) {
                                              final isFavorite =
                                                  favState
                                                      is FavoritesLoadedState
                                                  ? favState.isFavorite(
                                                      product.id,
                                                    )
                                                  : false;

                                              return GestureDetector(
                                                // onTap: () => context
                                                //     .read<FavoritesCubit>()
                                                //     .toggleFavorite(product.id),
                                                onTap: () {
                                                  // print('hello');
                                                  context
                                                      .read<FavoritesCubit>()
                                                      .toggleFavorite(product);
                                                },
                                                child: Container(
                                                  width: 36,
                                                  height: 36,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Colors.white,
                                                        shape: BoxShape.circle,
                                                      ),
                                                  child: Center(
                                                    child: Icon(
                                                      isFavorite
                                                          ? Icons.favorite
                                                          : Icons
                                                                .favorite_border,
                                                      size: 16,
                                                      color: isFavorite
                                                          ? Colors.red
                                                          : null,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        }
                        return SizedBox();
                      },
                    ),
                  ),
                  const SizedBox(height: 40),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'New',
                            style: AppTextStyle.textWeightBoldColorBlack,
                          ),
                          Text(
                            'View all',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'You’ve never seen it before!',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF9B9B9B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    height: 270,
                    child: BlocBuilder<HomePageCubit, HomePageState>(
                      builder: (context, state) {
                        if (state is HomePageLoadingState) {
                          return Center(child: CircularProgressIndicator());
                        }
                        if (state is HomePageFailureState) {
                          return Center(child: Text(state.errorMessage));
                        }
                        if (state is HomePageLoadedState) {
                          return ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.NewProductsList.length,
                            separatorBuilder: (context, index) =>
                                SizedBox(width: 20),
                            itemBuilder: (context, index) {
                              final product = state.NewProductsList[index];
                              return Stack(
                                children: [
                                  Container(
                                    width: 150,
                                    // color: Colors.green,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          child: Image.network(
                                            product.imageUrl,
                                            height: 184,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: List.generate(5, (index) {
                                            return Icon(
                                              Icons.star_rate_rounded,
                                              color: Colors.amber,
                                              size: 16,
                                            );
                                          }),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          product.title,
                                          style: TextStyle(
                                            fontSize: 11,
                                            color: Color(0xFF9B9B9B),
                                          ),
                                        ),
                                        // const SizedBox(height: 4),
                                        Text(
                                          product.category,
                                          style: AppTextStyle
                                              .textWeightBoldColorBlack
                                              .copyWith(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w400,
                                              ),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              '${product.price}\$',
                                              style: TextStyle(
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                decorationColor: Color(
                                                  0xFF9B9B9B,
                                                ),
                                                color: Color(0xFF9B9B9B),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              '${product.price}\$',
                                              style: TextStyle(
                                                color: Color(0xFFDB3022),
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    left: 8,
                                    child: Container(
                                      width: 40,
                                      height: 25,
                                      decoration: BoxDecoration(
                                        color: Color(0XFFDB3022),
                                        borderRadius: BorderRadius.circular(29),
                                      ),
                                      child: Center(
                                        child: Text(
                                          '${product.discount}%',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 164,
                                    right: 0,
                                    child: Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.favorite_border,
                                          size: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        }
                        return SizedBox();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    return StreamBuilder(
      stream: FirebaseFirestore.instance.collection('products').snapshots(),
      builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.connectionState == ConnectionState.active) {
          if (snapshot.hasData) {
            final docs = snapshot.data!.docs;
            return ListView.builder(
              itemCount: docs.length,
              itemBuilder: (context, index) {
                final data = docs[index].data() as Map<String, dynamic>;
                return Card(
                  elevation: 1,
                  color: Colors.amber[500],
                  margin: EdgeInsets.only(top: 25, left: 16, right: 16),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 15,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('name: ${data['name']}'),
                        Text('age: ${data['age']}'),
                        Text('grade: ${data['grade']}'),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        }
        return SizedBox();
      },
    );
  }
}

// final List<Map<String, dynamic>> docs = [
//   {"name": "oussama", "age": 20, "grade": 18.5},
//   {"name": "itachi", "age": 28, "grade": 12.5},
//   {"name": "radi3", "age": 15, "grade": 9.25},
//   {"name": "asta", "age": 21, "grade": 10.5},
// ];
// return RefreshIndicator(
//   onRefresh: () async {
//     await Future.delayed(Duration(seconds: 5));
//   },

//   child: ListView.builder(
//     itemCount: docs.length,
//     itemBuilder: (context, index) {
//       final data = docs[index];
//       return InkWell(
//         onTap: () {
//           Navigator.of(
//             context,
//           ).push(MaterialPageRoute(builder: (context) => StudentsPage()));
//         },
//         child: Card(
//           elevation: 1,
//           color: Colors.amber[500],
//           margin: EdgeInsets.only(top: 25, left: 16, right: 16),
//           child: Padding(
//             padding: const
//               vertical: 20,
//               horizontal: 15,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text('name: ${data['name']}'),
//                 Text('age: ${data['age']}'),
//                 Text('grade: ${data['grade']}'),
//               ],
//             ),
//           ),
//         ),
//       );
//     },
//   ),
// );EdgeInsets.symmetric(

// class StudentsPage extends StatefulWidget {
//   const StudentsPage();

//   @override
//   State<StudentsPage> createState() => _StudentsPageState();
// }

// class _StudentsPageState extends State<StudentsPage> {
//   bool _isLoading = true;

//   final List<Map<String, dynamic>> docs = [
//     {"name": "Oussama", "age": 20, "grade": 20.0},
//     {"name": "Itachi", "age": 28, "grade": 12.5},
//     {"name": "younes", "age": 15, "grade": 3.25},
//     {"name": "Asta", "age": 21, "grade": 10.5},
//     {"name": "kamal", "age": 26, "grade": 11.25},
//     {"name": "said", "age": 11, "grade": 6.00},
//     {"name": "jawad", "age": 41, "grade": 1.75},
//     {"name": "amin", "age": 23, "grade": 12.65},
//     {"name": "zakaria", "age": 15, "grade": 2.5},
//     {"name": "anas", "age": 35, "grade": 14.25},
//     {"name": "yasser", "age": 46, "grade": 20.5},
//     {"name": "youssef", "age": 10, "grade": 17.5},
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }

//   Future<void> _loadData() async {
//     await Future.delayed(const Duration(seconds: 2)); // simulate fetch
//     if (mounted) setState(() => _isLoading = false);
//   }

//   Future<void> _refresh() async {
//     await Future.delayed(const Duration(seconds: 5)); // simulate refresh
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       appBar: AppBar(
//         title: const Text('Students'),
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//         elevation: 0,
//       ),
//       body: _isLoading
//           // shimmer while loading
//           ? ListView.builder(
//               itemCount: docs.length, // show 6 skeleton cards
//               itemBuilder: (_, __) => const StudentCardSkeleton(),
//             )
//           // real content with pull to refresh
//           : RefreshIndicator(
//               onRefresh: _refresh,
//               color: Colors.amber,
//               displacement: 300,
//               backgroundColor: Colors.green,
//               child: ListView.builder(
//                 itemCount: docs.length,
//                 itemBuilder: (context, index) {
//                   final data = docs[index];
//                   return StudentCard(data: data);
//                 },
//               ),
//             ),
//     );
//   }
// }

class StudentCardSkeleton extends StatelessWidget {
  const StudentCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[50]!,
      child: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          height: 200,
          width: 150,
          child: Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(children: [SizedBox(), SizedBox(), SizedBox()]),
          ),
        ),
      ),
    );
  }
}

// class StudentCard extends StatelessWidget {
//   final Map<String, dynamic> data;
//   const StudentCard({required this.data});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(top: 12, left: 16, right: 16),
//       padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // avatar circle
//           CircleAvatar(
//             backgroundColor: Colors.amber[100],
//             child: Text(
//               data['name'][0].toUpperCase(),
//               style: TextStyle(
//                 color: Colors.amber[800],
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           const SizedBox(width: 16),
//           // name and age
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   data['name'],
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 15,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'Age ${data['age']}',
//                   style: TextStyle(color: Colors.grey[500], fontSize: 13),
//                 ),
//               ],
//             ),
//           ),
//           // grade badge
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//             decoration: BoxDecoration(
//               color: _gradeColor(data['grade']).withOpacity(0.1),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Text(
//               '${data['grade']}',
//               style: TextStyle(
//                 color: _gradeColor(data['grade']),
//                 fontWeight: FontWeight.bold,
//                 fontSize: 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // color based on grade
//   Color _gradeColor(double grade) {
//     if (grade >= 16) return Colors.green;
//     if (grade >= 12) return Colors.orange;
//     return Colors.red;
//   }
// }
