import 'dart:convert';
import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/models/order.dart';
import 'package:product_api/services/order_service.dart';
class OrderController {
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
    final orders = OrderService().getAll();
    return Response.json(
      body: {
        'data': orders.map((order) => order.toJson()).toList(),
        'count': orders.length,
      },
    );
  }

  static Future<Response> show(RequestContext context, String id) async {
    final order = OrderService().getById(id);
    if (order == null) {
      return Response.json(
        body: {'message': 'Order not found'},
        statusCode: 404,
      );
    }

    return Response.json(body: {'data': order.toJson()});
  }

  static Future<Response> create(RequestContext context) async {
    try {
      final body = await _readBody(context);
      final order = Order.fromJson(body);
      final created = OrderService().create(order);
      return Response.json(
        body: {
          'message': 'Order created successfully',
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
        body: {'message': 'Invalid order payload'},
        statusCode: 400,
      );
    }
  }

  static Future<Response> update(RequestContext context, String id) async {
    try {
      final body = await _readBody(context);
      final payload = Order.fromJson(body);
      final updated = OrderService().update(id, payload);
      if (updated == null) {
        return Response.json(
          body: {'message': 'Order not found'},
          statusCode: 404,
        );
      }

      return Response.json(
        body: {
          'message': 'Order updated successfully',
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
        body: {'message': 'Invalid order payload'},
        statusCode: 400,
      );
    }
  }
  static Response delete(RequestContext context, String id) {
    final removed = OrderService().delete(id);
    if (!removed) {
      return Response.json(
        body: {'message': 'Order not found'},
        statusCode: 404,
      );
    }

    return Response.json(
      body: {'message': 'Order removed successfully'},
    );
  }
}
