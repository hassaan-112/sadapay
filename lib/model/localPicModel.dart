import 'dart:typed_data';

class Local_Picture{
  String ?id;
  Uint8List ?image;
  String ?title;
  String ?description;
  DateTime ?date;
  int ?isDeleted;

  Local_Picture({this.id,this.image,this.title,this.description,this.date,this.isDeleted});
  Local_Picture.fromMap(Map<String,dynamic> res){
    id=res["id"].toString();
    image=res["image"];
    title=res["title"];
    description=res["description"];
    date = DateTime.parse(res["datetime"]);
    isDeleted=res["is_deleted"];
  }

}