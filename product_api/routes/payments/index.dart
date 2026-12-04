import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/controllers/payment_controller.dart';
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method ==HttpMethod.get){
    return PaymentController.index(context);
  }
  if(context.request.method == HttpMethod.post){
    return PaymentController.create(context);
  }
  return Response.json(body:{'message': 'Method not allowed'},statusCode:405,);
}
