import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/product_api.dart';
import '../models/added_product.dart';

sealed class AddProductState {
  const AddProductState();
}

final class AddProductIdle extends AddProductState {
  const AddProductIdle();
}

final class AddProductSending extends AddProductState {
  const AddProductSending();
}

final class AddProductSuccess extends AddProductState {
  const AddProductSuccess(this.product);
  final AddedProduct product;
}

final class AddProductError extends AddProductState {
  const AddProductError(this.message);
  final String message;
}

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit(this._api) : super(const AddProductIdle());
  final ProductApi _api;

  Future<void> submit({
    required String title,
    required double price,
    required String description,
  }) async {
    if (state is AddProductSending) return;
    emit(const AddProductSending());
    try {
      final product = await _api.addProduct(
        title: title,
        price: price,
        description: description,
      );
      if (!isClosed) emit(AddProductSuccess(product));
    } on ApiException catch (e) {
      if (!isClosed) emit(AddProductError(e.message));
    }
  }
}
