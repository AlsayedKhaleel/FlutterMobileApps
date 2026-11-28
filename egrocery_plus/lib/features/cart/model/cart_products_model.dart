class CartProductsModel {
  int? statusCode;
  String? message;
  Data? data;

  CartProductsModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['status_code'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  double? total;
  List<Item>? items;

  Data.fromJson(Map<String, dynamic> json) {
    total = json['total'] == 0 ? 0.0 : json['total'];
    items = json['items'] != null && json['items'].isNotEmpty
        ? List<Map<String, dynamic>>.from(
            json['items'],
          ).map((e) => Item.fromJson(e)).toList()
        : [];
  }
}

class Item {
  int? id;
  int? userId;
  int? productId;
  int? quantity;
  String? addedAt;
  Product? product;

  Item.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    productId = json['productId'];
    quantity = json['quantity'];
    addedAt = json['addedAt'];
    product = json['product'] != null
        ? Product.fromJson(json['product'])
        : null;
  }
}

class Product {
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

  Product.fromJson(Map<String, dynamic> json) {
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
