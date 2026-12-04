import 'dart:convert';

import 'package:dart_frog/dart_frog.dart';
import 'package:product_api/models/auth.dart';
import 'package:product_api/models/user.dart';
import 'package:product_api/services/auth_service.dart';
import 'package:product_api/services/token_service.dart';
import 'package:product_api/services/user_service.dart';

class AuthController {
  static final _authService = AuthService();
  static final _userService = UserService();
  static final _tokenService = TokenService();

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

  static Future<Response> register(RequestContext context) async {
    try {
      final body = await _readBody(context);
      final name = body['name'];
      final email = body['email'];
      final password = body['password'];
      final phone = body['phone'];
      final address = body['address'];

      if (name is! String ||
          name.trim().isEmpty ||
          email is! String ||
          !_isValidEmail(email) ||
          password is! String ||
          password.isEmpty ||
          (phone != null && phone is! String) ||
          (address != null && address is! String)) {
        return Response.json(
          body: {
            'message':
                'Registration requires a name, valid email, and password.',
          },
          statusCode: 400,
        );
      }

      final normalizedEmail = email.trim().toLowerCase();
      if (_authService.getByEmail(normalizedEmail) != null) {
        return Response.json(
          body: {'message': 'An account with this email already exists.'},
          statusCode: 409,
        );
      }

      final now = DateTime.now();
      final user = _userService.create(
        User(
          name: name.trim(),
          email: normalizedEmail,
          phone: phone is String ? phone : null,
          address: address is String ? address : null,
          createdAt: now,
        ),
      );
      final token = _tokenService.generate();
      _authService.create(
        Auth(
          email: normalizedEmail,
          password: password,
          userId: user.id,
          token: token,
          createdAt: now,
        ),
      );

      return Response.json(
        body: {
          'message': 'Registered successfully',
          'data': {'token': token, 'user': user.toJson()},
        },
        statusCode: 201,
      );
    } on FormatException catch (error) {
      return Response.json(
        body: {'message': error.message},
        statusCode: 400,
      );
    }
  }

  static Future<Response> login(RequestContext context) async {
    try {
      final body = await _readBody(context);
      final email = body['email'];
      final password = body['password'];
      if (email is! String || !_isValidEmail(email) || password is! String) {
        return Response.json(
          body: {'message': 'A valid email and password are required.'},
          statusCode: 400,
        );
      }

      final auth = _authService.getByEmail(email);
      if (auth == null || auth.password != password || auth.id == null) {
        return _invalidCredentials();
      }

      final user = auth.userId == null
          ? null
          : _userService.getById(auth.userId!);
      if (user == null) {
        return _invalidCredentials();
      }

      final token = _tokenService.generate();
      _authService.update(auth.id!, auth.copyWith(token: token));

      return Response.json(
        body: {
          'message': 'Logged in successfully',
          'data': {'token': token, 'user': user.toJson()},
        },
      );
    } on FormatException catch (error) {
      return Response.json(
        body: {'message': error.message},
        statusCode: 400,
      );
    }
  }

  static bool _isValidEmail(String email) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email.trim());

  static Response _invalidCredentials() => Response.json(
    body: {'message': 'Invalid email or password.'},
    statusCode: 401,
  );

  static Response index(RequestContext context) {
    final auths = AuthService().getAll();
    return Response.json(
      body: {
        'data': auths.map((auth) => auth.toJson()).toList(),
        'count': auths.length,
      },
    );
  }

  static Future<Response> show(RequestContext context, String id) async {
    final auth = AuthService().getById(id);
    if (auth == null) {
      return Response.json(
        body: {'message': 'Auth not found'},
        statusCode: 404,
      );
    }

    return Response.json(body: {'data': auth.toJson()});
  }

  static Future<Response> create(RequestContext context) async {
    try {
      final body = await _readBody(context);
      final auth = Auth.fromJson(body);
      final created = AuthService().create(auth);
      return Response.json(
        body: {
          'message': 'Auth created successfully',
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
        body: {'message': 'Invalid auth payload'},
        statusCode: 400,
      );
    }
  }

  static Future<Response> update(RequestContext context, String id) async {
    try {
      final body = await _readBody(context);
      final payload = Auth.fromJson(body);
      final updated = AuthService().update(id, payload);
      if (updated == null) {
        return Response.json(
          body: {'message': 'Auth not found'},
          statusCode: 404,
        );
      }

      return Response.json(
        body: {
          'message': 'Auth updated successfully',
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
        body: {'message': 'Invalid auth payload'},
        statusCode: 400,
      );
    }
  }

  static Response delete(RequestContext context, String id) {
    final removed = AuthService().delete(id);
    if (!removed) {
      return Response.json(
        body: {'message': 'Auth not found'},
        statusCode: 404,
      );
    }

    return Response.json(
      body: {'message': 'Auth removed successfully'},
    );
  }
}
