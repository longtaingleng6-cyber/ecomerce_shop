import 'package:dart_frog/dart_frog.dart';

Response onRequest(RequestContext context) =>
    SwaggerController.onRequest(context);

class SwaggerController {
  static Response onRequest(RequestContext context) {
    final spec = {
      'openapi': '3.0.0',
      'info': {
        'title': 'E-commerce API',
        'version': '1.0.0',
      },
      'servers': [
        {'url': 'http://localhost:8099'},
      ],
      'paths': {
        '/auth/register': {
          'post': {'summary': 'Register an account'},
        },
        '/auth/login': {
          'post': {'summary': 'Log in to an account'},
        },
        '/products': {
          'get': {'summary': 'List products'},
          'post': {'summary': 'Create product'},
        },
        '/products/{id}': {
          'get': {'summary': 'Get product by id'},
          'put': {'summary': 'Update product'},
          'delete': {'summary': 'Delete product'},
        },
        '/users': {
          'get': {'summary': 'List users'},
          'post': {'summary': 'Create user'},
        },
        '/users/{id}': {
          'get': {'summary': 'Get user by id'},
          'put': {'summary': 'Update user'},
          'delete': {'summary': 'Delete user'},
        },
        '/orders': {
          'get': {'summary': 'List orders'},
          'post': {'summary': 'Create order'},
        },
        '/orders/{id}': {
          'get': {'summary': 'Get order by id'},
          'put': {'summary': 'Update order'},
          'delete': {'summary': 'Delete order'},
        },
        '/payments': {
          'get': {'summary': 'List payments'},
          'post': {'summary': 'Create payment'},
        },
        '/payments/{id}': {
          'get': {'summary': 'Get payment by id'},
          'put': {'summary': 'Update payment'},
          'delete': {'summary': 'Delete payment'},
        },
      },
    };
    return Response.json(body: spec);
  }
}
