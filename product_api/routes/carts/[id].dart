import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/controllers/cart_controller.dart';

Future<Response> onRequest(RequestContext context, String id) async {
  if (context.request.method == HttpMethod.get) {
    return CartController.show(context, id);
  }
  if (context.request.method == HttpMethod.put) {
    return CartController.update(context, id);
  }
  if (context.request.method == HttpMethod.delete) {
    return CartController.delete(context, id);
  }
  return Response.json(
    body: {'message': 'Method not allowed'},
    statusCode: 405,
  );
}
