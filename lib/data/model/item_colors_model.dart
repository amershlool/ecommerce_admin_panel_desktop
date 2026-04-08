class ItemColorsModel {
  int? colorId;
  String? colorName;
  String? colorHex;

  ItemColorsModel({this.colorId,  this.colorName, this.colorHex});

  ItemColorsModel.fromJson(Map<String, dynamic> json) {
    colorId = json['color_id'];
    colorName = json['color_name'];
    colorHex = json['color_hex'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['color_id'] = this.colorId;
    data['color_name'] = this.colorName;
    data['color_hex'] = this.colorHex;
    return data;
  }
}
