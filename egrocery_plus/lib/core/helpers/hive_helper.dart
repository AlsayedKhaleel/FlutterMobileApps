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

  //! This is because the API has no way to fetch known emails on the server.
  static final String knownEmailsKey = "knownEmailsKey";
  static List<String> knownEmails = [];
  static List<Map<String, dynamic>> locations = [];

  //The API registered the new user for 10 minutes, then forgets it.
  //Do you think i should store this email with known ones???
  static String userEmail = "";
  static String userPassword = "";
  static String userToken = "";
  static int uid = 0;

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

  ///Store the email for later API registeratin.
  static void addEmail2Register(String email) {
    userEmail = email;
  }

  ///Store the tokens of users signed in successfuly on the disk.
  static void storeToken(String token) async {
    userToken = token;
    await Hive.box(userStorageBox).put(tokenKey, userToken);
  }

  ///Store the tokens of users signed in successfuly on the disk.
  static Future<String> getToken() async {
    userToken = await Hive.box(userStorageBox).get(tokenKey);
    return userToken;
  }

  ///Store user's ID.
  static void storeUID(int UID) async {
    uid = UID;
    await Hive.box(userStorageBox).put(uidKey, UID);
  }

  ///Restore user's id from local storage.
  static Future<int> getUID() async {
    uid = await Hive.box(userStorageBox).get(uidKey);
    return uid;
  }

  ///Store the user's email after being verified.
  static void storeEmail(String email) async {
    userEmail = email;
    await Hive.box(userStorageBox).put(emailKey, email);
  }

  ///Return back the user's email.
  static Future<String> getEmail() async {
    userEmail = await Hive.box(userStorageBox).get(emailKey);
    return userEmail;
  }

  //! I know this is not a logic of storing user's data,
  //!  but this app is for educational purposes, not for production.
  static void storePassword(String password) async {
    userPassword = password;
    await Hive.box(userStorageBox).put(passwordKey, password);
  }

  ///Restore user's password back.
  static Future<String> getPassword() async {
    userPassword = await Hive.box(userStorageBox).get(passwordKey);
    return userPassword;
  }

  ///Store new user's full name.
  static void storeFullname(String name) async {
    await Hive.box(userStorageBox).put(fullnameKey, name);
  }

  ///Get new user's stored name.
  static Future<String> getFullname() async {
    return await Hive.box(userStorageBox).get(fullnameKey);
  }

  ///Store user's locations.
  static void storeLocation(Map<String, dynamic> location) async {
    locations.add(location);
    await Hive.box(userStorageBox).put(locsKey, locations);
  }

  ///Retrieve user's stored locations.
  static Future<List<dynamic>> getLocations() async {
    locations = List<Map<String, dynamic>>.from(
      await Hive.box(
        userStorageBox,
      ).get(locsKey).map((e) => Map<String, dynamic>.from(e)).toList(),
    );
    return locations;
  }

  ///Delete a note at index position.
  static void deleteLocation(int index) async {
    locations.removeAt(index);
    await Hive.box(userStorageBox).put(locsKey, locations);
  }
}
