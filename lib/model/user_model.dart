import 'package:dio_a_json/model/address_model.dart';
import 'package:dio_a_json/model/bank_model.dart';
import 'package:dio_a_json/model/company_model.dart';
import 'package:dio_a_json/model/hair_model.dart';

class UserModel {
  int id;
  String firstName;
  String lastname;
  int age;
  String email;
  String phone;
  String gender;
  AddressModel address;
  CompanyModel company;
  BankModel bank;
  HairModel hair;
  UserModel({
    required this.id,
    required this.firstName,
    required this.lastname,
    required this.age,
    required this.email,
    required this.phone,
    required this.gender,
    required this.address,
    required this.company,
    required this.bank,
    required this.hair
  });
  factory UserModel.fromJson(Map<String,dynamic>json){
    return  UserModel(
      id: json['id'],
       firstName: json['firstName'],
        lastname: json['lastName'],
         age: json['age'],
          email: json['email'],
           phone: json['phone'],
            gender: json['gender'],
             address: AddressModel.fromJson(json['address']),
              company: CompanyModel.fromJson(json['company']),
               bank: BankModel.fromJson(json['bank']),
                hair: HairModel.fromJson(json['hair']));
  }
}