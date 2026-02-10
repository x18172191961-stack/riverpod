import 'package:my_app/entity/product_entity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:dio/dio.dart';

part 'products.g.dart';


@riverpod
Future<List<ProductEntity>> products(ProductsRef ref) async {
  String url = "https://wpapi.ducafecat.tech/products";
  Response response = await Dio().get(url);

  List<ProductEntity> list = [];
  for (var item in response.data) {
    list.add(ProductEntity.fromJson(item));
  }

  return list;
}


