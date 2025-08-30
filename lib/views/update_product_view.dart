import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:store_app/models/product_model.dart';
import 'package:store_app/services/update_product_service.dart';
import 'package:store_app/widgets/custom_bottom.dart';
import 'package:store_app/widgets/custom_text_form_field.dart';

class UpdateProductView extends StatefulWidget {
  UpdateProductView({super.key});
  static String id = 'UpdateProductView';

  @override
  State<UpdateProductView> createState() => _UpdateProductViewState();
}

class _UpdateProductViewState extends State<UpdateProductView> {
  String? title, price, description, imageUrl;

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    ProductModel product =
        ModalRoute.settingsOf(context)!.arguments as ProductModel;
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(title: Text('Update Product'), centerTitle: true),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                const SizedBox(height: 100),
                CustomTextFormField(
                  hintText: 'Product Name',
                  onChanged: (val) {
                    title = val;
                  },
                ),
                const SizedBox(height: 10),

                CustomTextFormField(
                  hintText: 'Price',
                  onChanged: (val) {
                    price = val;
                  },
                ),
                const SizedBox(height: 10),

                CustomTextFormField(
                  hintText: 'Description',
                  onChanged: (val) {
                    description = val;
                  },
                ),
                const SizedBox(height: 10),

                CustomTextFormField(
                  hintText: 'Image Url',
                  onChanged: (val) {
                    imageUrl = val;
                  },
                ),
                const SizedBox(height: 40),

                CustomButton(
                  title: 'Update',
                  color: Colors.blueAccent,
                  onTap: () async {
                    try {
                      setState(() {
                        isLoading = true;
                      });

                      await UpdateProductService().updateProduct(
                        id: product.id,
                        title: title == null ? product.title : title!,
                        price: price == null
                            ? product.price.toString()
                            : price!,
                        desc: description == null
                            ? product.description
                            : description!,
                        imageUrl: imageUrl == null
                            ? product.imageURL
                            : imageUrl!,
                        category: product.category,
                      );

                      print('success');
                    } catch (e) {
                      log(e.toString());
                    } finally {
                      setState(() {
                        isLoading = false;
                      });
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
