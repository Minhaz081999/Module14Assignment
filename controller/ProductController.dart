import 'dart:convert';

import 'package:flutter_widget/module_13/class_3_REST_API_CRUD_Project/CRUD/model/ProductModel.dart';
import 'package:flutter_widget/module_13/class_3_REST_API_CRUD_Project/CRUD/utils/urls.dart';
import 'package:http/http.dart' as http;

class ProductController{
  List <Data> products = [];
  bool isLoading = true;
// GET
  Future fetchProducts() async{
    // API calling
    final response = await http.get(Uri.parse(URLS.readProduct));

    if (response.statusCode == 200){
      final data = jsonDecode(response.body);
       isLoading = false;

       ProductModel model = ProductModel.fromJson(data);
       products = model.data ?? [];
    }
  }
  // PUT
  Future<bool> updateProduct(String? id, Data data) async {
    final response = await http.post(
      Uri.parse(URLS.updateProduct(id!)),
      headers: {
        "Content-Type": "application/json"
      },
      body: jsonEncode({
        "ProductName": data.productName,
        "ProductCode": DateTime.now().microsecondsSinceEpoch,
        "Img": data.img,
        "Qty": data.qty,
        "UnitPrice": data.unitPrice,
        "TotalPrice": data.totalPrice
      }),
    );

    print(response.body);

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }



// DELETE
  Future<bool> deleteProduct(String ProductID) async{
    final response = await http.get(Uri.parse(URLS.deleteProduct(ProductID)));

    if(response.statusCode == 200){
      return true;
    }else{
      return false;
    }
  }
// POST
  Future<bool> createProduct(Data data ) async{
    final response = await http.post(Uri.parse(URLS.createProduct),
    headers: {
      "Content-Type": "application/json"
    },
    body: jsonEncode(
      {
        "ProductName":data.productName,
        "ProductCode":DateTime.now().microsecondsSinceEpoch,
        "Img":data.img,
        "Qty":data.qty,
        "UnitPrice":data.unitPrice,
        "TotalPrice":data.totalPrice

      }
    )
    );
    print(response.body);
    if(response.statusCode == 200){
      return true;
    }else{
      return false;
    }


    }

  }


  //----------------------------x---------------------------
