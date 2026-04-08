import 'package:adminluxeaura/core/class/crud.dart';
import 'package:adminluxeaura/linkapi.dart';

class CategoriesData {
  Crud crud;

  CategoriesData(this.crud);

  viewCategoriesData()async{
    var response = await crud.postData(AppLink.viewCategories, {});
    return response.fold((l) => l, (r) => r);

  }
}
