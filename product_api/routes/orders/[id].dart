import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/controllers/order_controller.dart';
Future<Response> onRequest(RequestContext context, String id) async {
  if (context.request.method == HttpMethod.get) {
    return OrderController.show(context, id);
  }
  if (context.request.method == HttpMethod.put) {
    return OrderController.update(context, id);
  }
  if (context.request.method == HttpMethod.delete) {
    return OrderController.delete(context, id);
  }
  return Response.json(body:{'message':'Method not allowed'},statusCode:405,);
}
