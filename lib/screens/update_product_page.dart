import 'package:flutter/material.dart';
import 'package:store_app/Widgets/cusom_text_filed.dart';
import 'package:store_app/Widgets/cutom_Button.dart';

class UpdateProductPage extends StatelessWidget {
  const UpdateProductPage({super.key, r});
  static String id = 'UpdateProductPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text("Update Product", style: TextStyle(color: Colors.black)),
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomFormTextField(onChanged: (data) {}, hinttext: "Product Nmae"),
            SizedBox(height: 20),

            CustomFormTextField(onChanged: (data) {}, hinttext: "description"),
            SizedBox(height: 20),
            CustomFormTextField(onChanged: (data) {}, hinttext: "price"),
            SizedBox(height: 20),
            CustomFormTextField(onChanged: (data) {}, hinttext: "image"),
            SizedBox(height: 50),
            CustomButton(text: "Update Product"),
          ],
        ),
      ),
    );
  }
}
