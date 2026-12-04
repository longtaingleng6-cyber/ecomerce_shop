import 'package:dart_frog/dart_frog.dart';

import 'swagger_spc.dart' as swagger_route;

Future<Response> onRequest(RequestContext context) async {
  final path = context.request.uri.path;

  if (path == '/swagger_spc' || path == '/swagger' || path == '/swagger-spc') {
    return swagger_route.SwaggerController.onRequest(context);
  }

  return Response.json(
    body: {
      'name': 'product_api',
      'message': 'Welcome to the e-commerce API',
      'version': '1.0.0',
      'routes': [
        '/products',
        '/products/:id',
        '/users',
        '/users/:id',
        '/orders',
        '/orders/:id',
        '/payments',
        '/payments/:id',
        '/carts',
        '/carts/:id',
        '/auth/register',
        '/auth/login',
        '/auths',
        '/auths/:id',
        '/swagger_spc',
      ],
    },
  );
}
