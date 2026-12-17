import 'package:dio_a_json/model/coordinates_model.dart';

class  AddressModel {
  String address;
  String city;
  String state;
  String postalCode;
  CoordinatesModel coordinates;
  AddressModel({
    required this.address,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.coordinates
  });
  factory AddressModel.fromJson(Map<String,dynamic>json){
    return AddressModel(
      address: json['address'],
       city: json['city'],
        state: json['state'],
         postalCode: json['postalCode'],
          coordinates: CoordinatesModel.fromJson(json['coordinates']));
  }
}