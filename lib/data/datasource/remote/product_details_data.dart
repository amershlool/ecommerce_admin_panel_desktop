import 'package:adminluxeaura/core/class/crud.dart';
import 'package:adminluxeaura/linkapi.dart';

class ProductDetailsData {
  Crud crud;

  ProductDetailsData(this.crud);

  viewItemDetails(String itemId)async{
    var response = await crud.postData(AppLink.detailsItem, {
      "item_id": itemId
    });
    return response.fold((l) => l, (r) => r);

  }
}
