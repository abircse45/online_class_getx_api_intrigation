import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled1/controller/product_controller.dart';

class ProductScreens extends GetView<ProductController> {
  const ProductScreens({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => ProductController());
    return Scaffold(
      appBar: AppBar(title: Text("Product Screen")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else {
          return ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: controller.productList.length,
            itemBuilder: (context, index) {
              var data = controller.productList[index];

              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  elevation: 10,
                  color: Colors.white,
                  surfaceTintColor: Colors.white,
                  child: ListTile(
                    title: Text(
                      "${data.title}",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      children: [
                        Text(
                          "${data.body}",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
