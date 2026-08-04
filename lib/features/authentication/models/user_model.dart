import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {

  final String id;
  String name;
  final String userName;
  final String email;
  String phoneNumber;
  String profilePicture;
  String userRole;
  String publicId;

  UserModel({
    required this.id,
    required this.name,
    required this.userName,
    required this.email,
    required this.phoneNumber,
    required this.profilePicture,
    required this.userRole,
    this.publicId = ''
  });

  // Function for fullName
  //String get fullName => '$firstName $lastName';
  //static List<String> splitName(fullName) => fullName.split('');

  // static function to create an empty user model
  static UserModel empty() =>
      UserModel(
          id: '',
          name: '',
          userName: '',
          email: '',
          phoneNumber: '',
          profilePicture: '',
          userRole: '',

      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'userName': userName,
      'email': email,
      'phoneNumber': phoneNumber,
      'profilePicture': profilePicture,
      'userRole': userRole,
      'publicId': publicId,
    };
  }

  factory UserModel.fromSnapshot(DocumentSnapshot <Map<String, dynamic>> document){
    if (document.data() != null) {
      final data = document.data()!;
      return UserModel(
          id: document.id,
          name: data['name'] ?? '',
          userName: data['userName'] ?? '',
          email: data['email'] ?? '',
          phoneNumber: data['phoneNumber'] ?? '',
          profilePicture: data['profilePicture'] ?? '',
          userRole: data['userRole'] ?? '',
          publicId: data['publicId'] ?? '',
      );
    }else{
      return UserModel.empty();
    }
  }

}