import 'package:iosapp/domain/entities/message.dart';


class YesNoModel {
  final String answer;
  final bool forced;
  final String image;

  YesNoModel({
    required this.answer,
    required this.forced,
    required this.image,
  });

  factory YesNoModel.fromJsonMap(Map<String, dynamic> json) => YesNoModel(
    /* 
      Map<String, dynamic> json
      Este JSON podría ser representado en Dart como:
      Map<String, dynamic> json = {
        "name": "Juan",
        "age": 30,
        "isStudent": false
      };
    */
    answer: json["answer"],
    forced: json["forced"],
    image: json["image"],
  );

  Map<String, dynamic> toJson()=>{
    "answer": answer,
    "forced": forced,
    "image": image,
  };

  Message toMessageEntity()=> Message(
    text: answer == 'yes' ? 'Sí' : answer == 'no' ? 'No' : 'Quizás',
    fromWho: FromWho.other,
    imageUrl: image,
  );
}
  