class URLS{
  static String baseURL = "http://35.73.30.144:2008/api/v1";
  static String readProduct = "${baseURL}/ReadProduct";
  static String createProduct = "${baseURL}/CreateProduct";

  static String updateProduct(String id) {
    return "$baseURL/UpdateProduct/$id";
  }

  static String deleteProduct(String id) {
    return "${baseURL}/DeleteProduct/$id";
  }
// ----------------x--------------------------
}