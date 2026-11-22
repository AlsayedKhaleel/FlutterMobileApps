class OrderModel {
  int? statusCode;
  List<Data?>? data;
  String? message;

  OrderModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['status_code'];
    data = json['data'] != null
        ? List<Map<String, dynamic>>.from(
            json['data'],
          ).map((e) => Data.fromJson(e)).toList()
        : null;
    message = json['message'];
  }
}

class Data {
  int? id;
  int? userId;
  double? total;
  String? status;
  String? createdAt;
  String? deliveredAt;
  List<Item>? items;

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    total = json['total'];
    status = json['status'];
    createdAt = json['createdAt'];
    deliveredAt = json['deliveredAt'];

    items = List<Item>.from(
      json['items'].map((e) => Item.fromJson(e)).toList(),
    );
  }
}

class Item {
  int? productId;
  int? quantity;
  double? price;
  Product? product;

  Item.fromJson(Map<String, dynamic> json) {
    productId = json['productId'];
    quantity = json['quantity'];
    price = json['price'];
    product = Product.fromJson(json['product']);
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

/*
{
    "status_code": 200,
    "data": [
        {
            "id": 1,
            "userId": 1,
            "items": [
                {
                    "productId": 2,
                    "quantity": 1,
                    "price": 899.99,
                    "product": {
                        "id": 2,
                        "name": "Samsung Galaxy S24",
                        "description": "Premium Android smartphone",
                        "price": 899.99,
                        "categoryId": 1,
                        "image": "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400&h=400&fit=crop",
                        "stock": 30,
                        "rating": 4.7,
                        "reviews": 987,
                        "brand": "Samsung",
                        "createdAt": "2024-01-10T09:00:00Z"
                    }
                },

                {
                    "productId": 5,
                    "quantity": 2,
                    "price": 79.99,
                    "product": {
                        "id": 5,
                        "name": "Levi's 501 Jeans",
                        "description": "Classic straight-leg jeans",
                        "price": 79.99,
                        "categoryId": 2,
                        "image": "https://images.unsplash.com/photo-1542272604-787c3835535d?w=400&h=400&fit=crop",
                        "stock": 75,
                        "rating": 4.3,
                        "reviews": 298,
                        "brand": "Levi's",
                        "createdAt": "2024-01-05T16:20:00Z"
                    }
                }
            ],

            "total": 1059.97,
            "status": "delivered",
            "shippingAddress": {
                "street": "123 Main St",
                "city": "New York",
                "state": "NY",
                "zipCode": "10001",
                "country": "USA"
            },
            "paymentMethod": "credit_card",
            "createdAt": "2024-01-18T14:22:00Z",
            "deliveredAt": "2024-01-22T16:45:00Z"
        }
    ],
    "message": "Order history retrieved successfully"
}
*/
