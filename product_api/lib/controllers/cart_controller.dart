import 'dart:convert';

import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/models/cart.dart';
import 'package:product_api/services/cart_service.dart';

class CartController {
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
    final carts = CartService().getAll();
    return Response.json(
      body: {
        'data': carts.map((cart) => cart.toJson()).toList(),
        'count': carts.length,
      },
    );
  }

  static Future<Response> show(RequestContext context, String id) async {
    final cart = CartService().getById(id);
    if (cart == null) {
      return Response.json(
        body: {'message': 'Cart not found'},
        statusCode: 404,
      );
    }

    return Response.json(body: {'data': cart.toJson()});
  }

  static Future<Response> create(RequestContext context) async {
    try {
      final body = await _readBody(context);
      final cart = Cart.fromJson(body);
      final created = CartService().create(cart);
      return Response.json(
        body: {
          'message': 'Cart created successfully',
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
        body: {'message': 'Invalid cart payload'},
        statusCode: 400,
      );
    }
  }

  static Future<Response> update(RequestContext context, String id) async {
    try {
      final body = await _readBody(context);
      final payload = Cart.fromJson(body);
      final updated = CartService().update(id, payload);
      if (updated == null) {
        return Response.json(
          body: {'message': 'Cart not found'},
          statusCode: 404,
        );
      }

      return Response.json(
        body: {
          'message': 'Cart updated successfully',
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
        body: {'message': 'Invalid cart payload'},
        statusCode: 400,
      );
    }
  }

  static Response delete(RequestContext context, String id) {
    final removed = CartService().delete(id);
    if (!removed) {
      return Response.json(
        body: {'message': 'Cart not found'},
        statusCode: 404,
      );
    }

    return Response.json(
      body: {'message': 'Cart removed successfully'},
    );
  }
}
