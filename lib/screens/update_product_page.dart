import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/Widgets/cusom_text_filed.dart';
import 'package:store_app/Widgets/cutom_Button.dart';
import 'package:store_app/services/update_product.dart';

class UpdateProductPage extends StatefulWidget {
  UpdateProductPage({super.key, required this.category});
  static String id = 'UpdateProductPage';
  final String category;

  @override
  State<UpdateProductPage> createState() => _UpdateProductPageState();
}

class _UpdateProductPageState extends State<UpdateProductPage> {
  late String productNmae, desc, image;
  String? price;
  bool isloading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isloading,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text("Update Product", style: TextStyle(color: Colors.black)),
          elevation: 0,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 80),

                CustomTextField(onChanged: (data) {}, hinttext: "Product Nmae"),
                SizedBox(height: 20),

                CustomTextField(
                  onChanged: (data) {
                    productNmae = data!;
                  },
                  hinttext: "description",
                ),
                SizedBox(height: 20),
                CustomTextField(
                  onChanged: (data) {
                    price = data!;
                  },
                  hinttext: "price",
                  inputType: TextInputType.number,
                ),
                SizedBox(height: 20),
                CustomTextField(
                  onChanged: (data) {
                    image = data!;
                  },
                  hinttext: "image",
                ),
                CustomButton(
                  text: "Update Product",
                  onTap: () {
                    setState(() {
                      isloading = true;
                    });
                    try {
                      UpdateProduct();
                      print("success");
                    } catch (e) {
                      print(e.toString());
                    }
                    isloading = false;
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void UpdateProduct() {
    UpdateProductServices().updateProduct(
      title: productNmae!,
      price: price!,
      desc: desc!,
      image: image!,
      category: widget.category,
    );
  }
}
