import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_widget/module_13/class_3_REST_API_CRUD_Project/CRUD/controller/ProductController.dart';
import 'package:http/http.dart' as http;

import '../controller/ProductController.dart';
import '../model/ProductModel.dart';

class crudclass extends StatefulWidget {
  const crudclass({super.key});

  @override
  State<crudclass> createState() => _crudclassState();
}

class _crudclassState extends State<crudclass> {
   ProductController productController = ProductController();



  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // First Calling
    fetchData();
  }

   Future<void> fetchData() async {
     await productController.fetchProducts();
     if (!mounted) return;

     setState(() {});
   }

  // Future fetchData() async{
  //  await productController.fetchProducts();
  //  if(mounted){
  //    setState(() {
  //
  //    });
  //  }
  // }

  productDialog({ int? index}){

   bool isEditing = (index != null); // true

    TextEditingController productNameController = TextEditingController(text: isEditing? productController.products[index].productName : "");
    TextEditingController productIMGController = TextEditingController(text: isEditing ? productController.products[index].img : "");
    TextEditingController productQTYController = TextEditingController(text: isEditing? productController.products[index].qty.toString() : "");
    TextEditingController productUnitPriceController = TextEditingController(text: isEditing ? productController.products[index].unitPrice.toString() : "");
    TextEditingController productTotalPriceController = TextEditingController(text: isEditing ? productController.products[index].totalPrice.toString() : "");


   showDialog(context: context, builder: (context)=>AlertDialog(
     title: Text("Add Product"),
     content: SingleChildScrollView(
       child: Column(
         mainAxisSize: MainAxisSize.min,
         children: [
           TextField(
             controller: productNameController,
             decoration: InputDecoration(
               labelText: "Name"
             ),
           ),
           SizedBox(height: 5,),
           TextField(
             controller: productIMGController,
             decoration: InputDecoration(
                 labelText: "IMG"
             ),),
           SizedBox(height: 5,),
           TextField(
             controller: productQTYController,
             decoration: InputDecoration(
                 labelText: "qty"
             ),),
           SizedBox(height: 5,),
           TextField(
             controller: productUnitPriceController,
             decoration: InputDecoration(
                 labelText: "unitprice"
             ),),
           SizedBox(height: 5,),
           TextField(
             controller: productTotalPriceController,
             decoration: InputDecoration(
                 labelText: "totalprice"
             ),),
           SizedBox(height: 5,),
           
       
           Row(
             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
             children: [

               // Cancel Button ...........................
               TextButton(onPressed: (){
                 Navigator.pop(context);
               }, child: Text("Cancel")),

               // Save Button ...........................
               ElevatedButton(
                   style: ElevatedButton.styleFrom(
                     backgroundColor: Colors.blue
                   ),

                   onPressed: () async {
                     if (isEditing) {
                       // UPDATE for Editng button

                       productController.updateProduct(
                         productController.products[index].sId,
                         Data(
                           productName: productNameController.text,
                           img: productIMGController.text,
                           qty: int.parse(productQTYController.text),
                           unitPrice: int.parse(productUnitPriceController.text),
                           totalPrice: int.parse(productTotalPriceController.text),
                         ),
                       );
                       // Reload Page
                       await fetchData();
                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Product Updated")));


                     } else {
                       // ADD NEW PRODUCT for Floating Action Button
                       productController.createProduct(
                         Data(
                           productName: productNameController.text,
                           img: productIMGController.text,
                           qty: int.parse(productQTYController.text),
                           unitPrice: int.parse(productUnitPriceController.text),
                           totalPrice: int.parse(productTotalPriceController.text),
                         ),
                       );
                       // Reload Page
                       await fetchData();
                       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Product Created")));
                     }
                     // Reload Page
                     await fetchData();
                     Navigator.pop(context);

                   },

                   child: Text("Save")
               )

             ],
           )
       
         ],
       ),
     ),
   ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("API calling "),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          Icon(Icons.sunny)
        ],
      ),
      body:  productController.isLoading
          ?
      Center(
          child: CircularProgressIndicator()
      )
          :
      GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 2.5,
          mainAxisSpacing: 10,
          childAspectRatio: 0.7,
        ),
        itemCount: productController.products.length,
        itemBuilder: (context,index){
          final items = productController.products[index];
          return Card(
            child: Container(

              child: Column(
                children: [
                  SizedBox(
                      height: 140,
                      child: Image.network(items.img.toString(),
                        fit: BoxFit.cover,)
                  ),
                  Text(items.productName.toString(),
                    style: TextStyle(
                        fontSize: 19
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text("Price = \$${items.unitPrice} | Quality = ${items.qty}"),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Edit Button .........................................
                    IconButton(
                        onPressed: (){
                          productDialog(index: index);
                          },
                        icon: Icon(Icons.edit,color: Colors.blue,)
                    ),
                    // Delete Button .........................................
                    IconButton(
                        onPressed: () async{
                      await productController.deleteProduct(items.sId.toString()).
                      then(
                              (value) async {
                                if(value){
                                  // Reload Page
                                 await fetchData();
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Product Deleted")));
                                }else{
                                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("Something Wrong")));

                                }
                              }
                      );
                    },
                        icon: Icon(Icons.delete,color: Colors.red))
                  ],)
                ],
              ),
            ),
          );
        },

      ),
     floatingActionButton: FloatingActionButton(
       backgroundColor: Colors.blue,
       onPressed: (){
       productDialog();
     },
     child: Icon(Icons.add,color: Colors.white,size: 50,),
     ),
      
     //------------------------------------------x------------------------------------------- 
    );
  }

}
