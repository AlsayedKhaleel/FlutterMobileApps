///Represents the returned response of the API against 'categories' path.
class CategoriesResponseModel {
  int? statusCode;
  List<CategoryModel>? categories;
  String? message;

  CategoriesResponseModel.fromJson(Map<String, dynamic> json) {
    statusCode = json['status_code'];
    message = json['message'];
    categories = json['data'] != null
        ? List<Map<String, dynamic>>.from(
            json['data'],
          ).map((e) => CategoryModel.fromJson(e)).toList()
        : null;
  }
}

///Category model.
class CategoryModel {
  int? id;
  String? name;
  String? description;
  String? image;

  CategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
  }
}
