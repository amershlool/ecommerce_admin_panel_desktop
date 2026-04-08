import 'package:adminluxeaura/core/class/crud.dart';
import 'package:adminluxeaura/linkapi.dart';

class UserOrdersData {
  Crud crud;

  UserOrdersData(this.crud);

  viewOrdersUserData(String userId)async{
    var response = await crud.postData(AppLink.viewOrdersUser, {
      "userId": userId
    });
    return response.fold((l) => l, (r) => r);

  }
}
