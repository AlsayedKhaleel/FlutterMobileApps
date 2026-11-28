class ProductsResponseModel {
  int? statusCode;
  String? message;
  List<ProductModel>? data;

  ProductsResponseModel.fomJson(Map<String, dynamic> json) {
    statusCode = json['status_code'];
    message = json['message'];
    if (json['data'] != null) {
      data = List<Map<String, dynamic>>.from(
        json['data']['products'],
      ).map((e) => ProductModel.fomJson(e)).toList();
    } else {
      data = null;
    }
  }
}

///Class that maintains the data of the product.
class ProductModel {
  int? id;
  String? name;
  String? description;
  double? price;
  int? categoryId;
  String? image;
  int? stock;
  double? rating;
  int? reviews;
  String? brand;
  String? createdAt;

  ProductModel.fomJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    price = json['price'];
    categoryId = json['categoryId'];
    image = json['image'];
    stock = json['stock'];
    rating = json['rating'];
    reviews = json['reviews'];
    brand = json['brand'];
    createdAt = json['createdAt'];
  }
}
