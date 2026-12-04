import 'dart:convert';
import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/models/product.dart';
import 'package:product_api/services/product_service.dart';
class ProductController {
  static Future<Map<String, dynamic>> _readBody(RequestContext context) async {
    final raw = await context.request.body();
    if (raw.isEmpty) {
      return <String, dynamic>{};
    }

    final decoded = jsonDecode(raw);
    if (decoded is Map) {
      return decoded.map((key, value) => MapEntry(key.toString(), value));
    }
    throw const FormatException('Request body must be a JSON object');
  }
  static Response index(RequestContext context) {
    final products = ProductService().getAll();
    return Response.json(
      body: {
        'data': products.map((product) => product.toJson()).toList(),
        'count': products.length,
      },
    );
  }
  static Future<Response> show(RequestContext context, String id) async {
    final product = ProductService().getById(id);
    if (product == null) {
      return Response.json(
        body: {'message': 'Product not found'},
        statusCode: 404,
      );
    }

    return Response.json(body: {'data': product.toJson()});
  }
  static Future<Response> create(RequestContext context) async {
    try {
      final body = await _readBody(context);
      final product = Product.fromJson(body);
      final created = ProductService().create(product);
      return Response.json(
        body: {
          'message': 'Product created successfully',
          'data': created.toJson(),
        },
        statusCode: 201,
      );
    } on FormatException catch (error) {
      return Response.json(
        body: {'message': error.message},
        statusCode: 400,
      );
    } catch (_) {
      return Response.json(
        body: {'message': 'Invalid product payload'},
        statusCode: 400,
      );
    }
  }
  static Future<Response> update(RequestContext context, String id) async {
    try {
      final body = await _readBody(context);
      final payload = Product.fromJson(body);
      final updated = ProductService().update(id, payload);
      if (updated == null) {
        return Response.json(
          body: {'message': 'Product not found'},
          statusCode: 404,
        );
      }

      return Response.json(
        body: {
          'message': 'Product updated successfully',
          'data': updated.toJson(),
        },
      );
    } on FormatException catch (error) {
      return Response.json(
        body: {'message': error.message},
        statusCode: 400,
      );
    } catch (_) {
      return Response.json(
        body: {'message': 'Invalid product payload'},
        statusCode: 400,
      );
    }
  }

  static Response delete(RequestContext context, String id) {
    final removed = ProductService().delete(id);
    if (!removed) {
      return Response.json(
        body: {'message': 'Product not found'},
        statusCode: 404,
      );
    }

    return Response.json(
      body: {'message': 'Product removed successfully'},
    );
  }
}
