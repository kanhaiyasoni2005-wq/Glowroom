class ServiceModel{
  final String name;
  final String desc;
  final String image;
  final double price;

  const ServiceModel({required this.desc,required this.image, required this.name, required this.price});

  factory ServiceModel.fromjson(Map<String,dynamic> json){
    return ServiceModel(desc: json["desc"], image: json["image"], name: json["name"], price: json["price"]);
  }

Map<String,dynamic> tojson(){
  return {
 "desc": desc,
  "name": name,
  "image": image,
  "price": price,
  };
 
}

}