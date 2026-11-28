import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  // The box will store all that data inside.
  static final String userStorageBox = "storageBox";

  // to store user's data.
  static final String tokenKey = "tokenKey";
  static final String emailKey = "emailKey";
  static final String passwordKey = "passwordKey";
  static final String fullnameKey = "fullnameKey";
  static final String uidKey = "uidKey";
  static final String locsKey = "locsKey";
  static List<Map<String, dynamic>> locations = [];

  //! This is because the API has no way to fetch known emails on the server.
  static final String knownEmailsKey = "knownEmailsKey";
  static List<String> knownEmails = [];

  ///Load the emails from the local storage to that defined list.
  static Future<List<String>> loadKnownEmails() async {
    knownEmails = await Hive.box(userStorageBox).get(knownEmailsKey) ?? [];
    return knownEmails;
  }

  ///Add a know email to our list.
  static void addKnownEmail(String email) async {
    knownEmails.add(email);
    await Hive.box(userStorageBox).put(knownEmailsKey, knownEmails);
  }

  ///Check either this email is known or not.
  static bool isKnownEmail(String email) {
    return knownEmails.contains(email);
  }

  ///Store the tokens of users signed in successfuly on the disk.
  static void storeToken(String token) async {
    await Hive.box(userStorageBox).put(tokenKey, token);
  }

  ///Store the tokens of users signed in successfuly on the disk.
  static Future<String> getToken() async {
    return await Hive.box(userStorageBox).get(tokenKey);
  }

  ///Store user's ID.
  static void storeUID(int uid) async {
    await Hive.box(userStorageBox).put(uidKey, uid);
  }

  ///Restore user's id from local storage.
  static Future<int> getUID() async {
    return await Hive.box(userStorageBox).get(uidKey);
  }

  ///Store the user's email after being verified.
  static void storeEmail(String email) async {
    await Hive.box(userStorageBox).put(emailKey, email);
  }

  ///Return back the user's email.
  static Future<String> getEmail() async {
    return await Hive.box(userStorageBox).get(emailKey);
  }

  //! I know this is not a logic of storing user's data,
  //!  but this app is for educational purposes, not for production.
  static void storePassword(String password) async {
    await Hive.box(userStorageBox).put(passwordKey, password);
  }

  ///Restore user's password back.
  static Future<String> getPassword() async {
    return await Hive.box(userStorageBox).get(passwordKey);
  }

  ///Store new user's full name.
  static void storeFullname(String name) async {
    await Hive.box(userStorageBox).put(fullnameKey, name);
    print('===========================');
    print(await Hive.box(userStorageBox).get(fullnameKey));
    print('===========================');
  }

  ///Get new user's stored name.
  static Future<String> getFullname() async {
    return await Hive.box(userStorageBox).get(fullnameKey);
  }

  ///Store user's locations.
  static void storeAddress(Map<String, dynamic> location) async {
    locations.add(location);
    await Hive.box(userStorageBox).put(locsKey, locations);
  }

  ///Retrieve user's stored locations.
  ///Keys' names are (label), (address).
  static Future<List<dynamic>> loadAddresses() async {
    locations = List<Map<String, dynamic>>.from(
      await Hive.box(
        userStorageBox,
      ).get(locsKey).map((e) => Map<String, dynamic>.from(e)).toList(),
    );
    return locations;
  }

  ///Delete an address at index position.
  static void deleteAddress(int index) async {
    locations.removeAt(index);
    await Hive.box(userStorageBox).put(locsKey, locations);
  }
}
