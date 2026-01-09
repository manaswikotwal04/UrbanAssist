class ProjectModel {
  final String itemImage;
  final String itemTitle;
  final String itemPrice;
  final String itemEstTime;
  final String itemDiscription;
  String? id;
  final time;

  ProjectModel({
    required this.itemImage,
    required this.itemTitle,
    required this.itemPrice,
    required this.itemEstTime,
    required this.itemDiscription,
    this.id,
    required this.time

  });

  //Convert to map for firestore

  Map<String,dynamic> facialMap(){
    return{
      "itemImage": itemImage,
      "itemTitle": itemTitle,
      "itemPrice": itemPrice,
      "itemEstTime": itemEstTime,
      "itemDiscription": itemDiscription,
      "id":id,
    };
  }
}

