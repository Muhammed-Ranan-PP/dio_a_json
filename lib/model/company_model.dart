import 'package:dio_a_json/model/address_model.dart';

class CompanyModel {
  String name;
  String department;
  String title;
  AddressModel address;
  CompanyModel({
    required this.name,
    required this.department,
    required this.title,
    required this.address
  });
  factory CompanyModel.fromJson(Map<String,dynamic>json){
    return CompanyModel(
      name: json['name'],
       department: json['department'],
        title: json['title'],
         address: AddressModel.fromJson(json['address']));
  }
}