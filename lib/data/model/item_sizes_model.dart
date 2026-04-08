class ItemSizesModel {
  int? sizeId;
  String? sizeName;

  ItemSizesModel({this.sizeId,  this.sizeName});

  ItemSizesModel.fromJson(Map<String, dynamic> json) {
    sizeId = json['size_id'];
    sizeName = json['size_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['size_id'] = this.sizeId;
    data['size_name'] = this.sizeName;
    return data;
  }
}
