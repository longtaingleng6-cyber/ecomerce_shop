import 'dart:convert';

import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/models/user.dart';
import 'package:product_api/services/user_service.dart';
class UserController {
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
    final users = UserService().getAll();
    return Response.json(
      body: {
        'data': users.map((user) => user.toJson()).toList(),
        'count': users.length,
      },
    );
  }

  static Future<Response> show(RequestContext context, String id) async {
    final user = UserService().getById(id);
    if (user == null) {
      return Response.json(
        body: {'message': 'User not found'},
        statusCode: 404,
      );
    }

    return Response.json(body: {'data': user.toJson()});
  }

  static Future<Response> create(RequestContext context) async {
    try {
      final body = await _readBody(context);
      final user = User.fromJson(body);
      final created = UserService().create(user);
      return Response.json(
        body: {
          'message': 'User created successfully',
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
        body: {'message': 'Invalid user payload'},
        statusCode: 400,
      );
    }
  }
  static Future<Response> update(RequestContext context, String id) async {
    try {
      final body = await _readBody(context);
      final payload = User.fromJson(body);
      final updated = UserService().update(id, payload);
      if (updated == null) {
        return Response.json(
          body: {'message': 'User not found'},
          statusCode: 404,
        );
      }

      return Response.json(
        body: {
          'message': 'User updated successfully',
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
        body: {'message': 'Invalid user payload'},
        statusCode: 400,
      );
    }
  }
  static Response delete(RequestContext context, String id) {
    final removed = UserService().delete(id);
    if (!removed) {
      return Response.json(
        body: {'message': 'User not found'},
        statusCode: 404,
      );
    }

    return Response.json(
      body: {'message': 'User removed successfully'},
    );
  }
}
