class BankModel {
  String cardType;
  BankModel({
    required this.cardType
  });
  factory BankModel.fromJson(Map<String,dynamic>json){
    return BankModel(cardType: json['cardType']);
  }
}