
import 'package:flutter/material.dart';

import '../../../gen/assets.gen.dart';
import '../../../models/category_data.dart';

class CategoryItem extends StatelessWidget {
  final int index;
  final CategoryData categoryData;
  final Function(CategoryData) onTap;
  const CategoryItem({super.key, required this.categoryData, required this.index,required this.onTap, });

  @override
  Widget build(BuildContext context) {
    return Container(
          alignment:index.isEven? Alignment.bottomRight : Alignment.bottomLeft,
           height: 200,
           width: double.infinity,
           margin: EdgeInsets.symmetric(vertical:  10),
           // padding: EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.0),
            image: DecorationImage(
              fit: BoxFit.fill,
              image: AssetImage(categoryData.CategoryImage),
            ),
         //   color: Colors.white54,
            ),
              child: GestureDetector(
                onTap: (){
                  onTap(categoryData);
                },
                child: Container(
                height: 55,
                  margin: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white54,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Directionality(
                    textDirection:index.isEven? TextDirection.ltr :TextDirection.rtl,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Text("View All", style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                        ),),
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 30,
                          child: Icon( Icons.arrow_forward_ios ,)
                        ),
                      ],
                    ),
                  ),
                )
              ),
    );
  }
}

// import 'package:flutter/material.dart';
//
// import '../../../gen/assets.gen.dart';
// import '../../../models/category_data.dart';
//
// class CategoryItem extends StatelessWidget {
//   final CategoryData categoryData;
//   const CategoryItem({super.key, required this.categoryData});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//         height: 200,
//         width: double.infinity,
//         margin: EdgeInsets.symmetric(vertical: 10),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(16),
//           image: DecorationImage(
//             fit: BoxFit.fill,
//             image: AssetImage(categoryData.CategoryImage),
//           ),
//         ),
//         child: Row(
//           children: [
//             Container(
//               alignment: Alignment.bottomRight,
//               height: 200,
//               width: double.infinity,
//               margin: EdgeInsets.symmetric(vertical:  10),
//               // padding: EdgeInsets.symmetric(vertical: 10),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(16.0),
//                 image: DecorationImage(
//                   image: AssetImage(categoryData.CategoryImage),
//                 ),
//                 //   color: Colors.white54,
//               ),
//               child: GestureDetector(
//                   onTap: (){},
//                   child: Container(
//                     height: 55,
//                     decoration: BoxDecoration(
//                       color: Colors.white54,
//                       borderRadius: BorderRadius.circular(30),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 12.0),
//                           child: Text("View All", style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.w500,
//                           ),),
//                         ),
//                         CircleAvatar(
//                           backgroundColor: Colors.white,
//                           radius: 30,
//                           child: Assets.icons.arrowIcn.image(),
//                         ),
//                       ],
//                     ),
//                   )
//               ),
//             ),
//           ],
//         )
//     );
//   }
// }

//******************************************
// child: Row(
// // spacing: 20,
// children: [
// Padding(
// padding: const EdgeInsets.symmetric(horizontal: 12.0),
// child: Text("View All", style: TextStyle(
// fontSize: 24,
// fontWeight: FontWeight.w500,
// color: Color(0xff171717),),
// ),
// ),
// CircleAvatar(
// backgroundColor: Colors.white,
// radius: 30,
//
// ),
// ],
// )
// ),
// ],
// ),