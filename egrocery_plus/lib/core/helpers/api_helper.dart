import 'package:dio/dio.dart';
import 'package:egrocery_plus/core/helpers/hive_helper.dart';

///This class is the app interface with the server.
///Will help me in APIs interactions.
class ApiHelper {
  // APIs base url to reach the server.
  static final String baseURL =
      "https://ecommerce-5rfssu72u-ahmed-allams-projects-14fb3aa3.vercel.app/";

  // This is our API working opbject, initialized with the base URL.
  static final Dio _API_REF = Dio()..options.baseUrl = baseURL;

  static final String _login = "login"; // user login target path.
  static final String _register = "register"; // user registration target path.
  static final String _categories =
      "categories"; // products categories target path.
  static final String _products = "products"; // products  target path.
  static final String _orders = "orders/user";

  ///This method performs user authentication by passing to it the
  ///user'e email and their password.
  static Future<Response> userLogin({
    required String email,
    required String password,
  }) async {
    return await _API_REF.post(
      _login,
      data: {"email": email, "password": password},
    );
  }

  ///This method performs new user registration on the app.
  static Future<Response> userRegister({
    required String email,
    required String password,
    required String name,
  }) async {
    return await _API_REF.post(
      _register,
      data: {
        "name": name,
        "email": email,
        "password": password,

        /* Some static data just for learning purposes. */
        "phone": "+1234567892",
        "image":
            "https://i.etsystatic.com/31548528/r/il/ffde13/5804742914/il_fullxfull.5804742914_ap2d.jpg",
      },
    );
  }

  ///Fetches the products categories from the server.
  static Future<Response> getCategories() async {
    return await _API_REF.get(_categories);
  }

  ///Fetches the products themselves from the server.
  static Future<Response> getProducts() async {
    return await _API_REF.get(_products);
  }
  // print("=======================================");
  // print(HiveHelper.uid);
  // print(HiveHelper.userToken);
  // print(await HiveHelper.getToken());
  // print("=======================================");

  ///Get the orders of each user.
  // static Future<Response> getUserOrders() async {
  //   return _API_REF.get(
  //     // "$_orders/${HiveHelper.getUID()}",
  //     "orders/user/1",
  //     queryParameters: {
  //       'Authorization': 'Bearer ${HiveHelper.userToken}',
  //       'Accept-Language': 'en',
  //     },
  //   );
  // }

  ///Fetch orders of the current logged in user.
  static Future<Response> fetchOrdersByUser() async {
    return await _API_REF.get(
      "$_orders/${HiveHelper.uid}",
      options: Options(
        headers: {
          'Authorization': 'Bearer ${HiveHelper.userToken}',
          'Accept-Language': 'en',
        },
      ),
    );
  }
}
