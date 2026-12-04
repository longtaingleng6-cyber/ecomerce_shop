import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/controllers/auth_controller.dart';

Future<Response> onRequest(RequestContext context) async {
  if (context.request.method == HttpMethod.post) {
    return AuthController.register(context);
  }
  return Response.json(
    body: {'message': 'Method not allowed'},
    statusCode: 405,
  );
}
