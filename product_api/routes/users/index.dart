import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/controllers/user_controller.dart';
Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.get){
    return UserController.index(context);
  }
  if (context.request.method == HttpMethod.post){
    return UserController.create(context);
  }
  return Response.json(body: {'message': 'Method not allowed'}, statusCode: 405,);
}
