import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/controllers/order_controller.dart';
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.get) {
    return OrderController.index(context);
  }
  if (context.request.method == HttpMethod.post) {
    return OrderController.create(context);
  }
  return Response.json(body:{'message': 'Method not allowed'},statusCode:405,);
}
