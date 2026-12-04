import 'dart:convert';
import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/models/payment.dart';
import 'package:product_api/services/payment_service.dart';
class PaymentController {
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
    final payments = PaymentService().getAll();
    return Response.json(
      body: {
        'data': payments.map((payment) => payment.toJson()).toList(),
        'count': payments.length,
      },
    );
  }
  static Future<Response> show(RequestContext context, String id) async {
    final payment = PaymentService().getById(id);
    if (payment == null) {
      return Response.json(
        body: {'message': 'Payment not found'},
        statusCode: 404,
      );
    }

    return Response.json(body: {'data': payment.toJson()});
  }
  static Future<Response> create(RequestContext context) async {
    try {
      final body = await _readBody(context);
      final payment = Payment.fromJson(body);
      final created = PaymentService().create(payment);
      return Response.json(
        body: {
          'message': 'Payment created successfully',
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
        body: {'message': 'Invalid payment payload'},
        statusCode: 400,
      );
    }
  }
  static Future<Response> update(RequestContext context, String id) async {
    try {
      final body = await _readBody(context);
      final payload = Payment.fromJson(body);
      final updated = PaymentService().update(id, payload);
      if (updated == null) {
        return Response.json(
          body: {'message': 'Payment not found'},
          statusCode: 404,
        );
      }

      return Response.json(
        body: {
          'message': 'Payment updated successfully',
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
        body: {'message': 'Invalid payment payload'},
        statusCode: 400,
      );
    }
  }
  static Response delete(RequestContext context, String id) {
    final removed = PaymentService().delete(id);
    if (!removed) {
      return Response.json(
        body: {'message': 'Payment not found'},
        statusCode: 404,
      );
    }

    return Response.json(
      body: {'message': 'Payment removed successfully'},
    );
  }
}
