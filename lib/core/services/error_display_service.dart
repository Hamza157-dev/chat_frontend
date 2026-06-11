import 'package:chat_user/core/networking/error/api_exception.dart';
import 'package:flutter/material.dart';

/// Centralized service to show API and other errors to the user.
/// Use this instead of showing errors on each screen.
class ErrorDisplayService {
  ErrorDisplayService(this._scaffoldMessengerKey);

  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey;

  /// Shows a message in a SnackBar (e.g. Joi validation message from API).
  void show(String message) {
    _scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  /// Shows an error: uses [ApiException.message] when available, otherwise [error].toString().
  void showError(Object error) {
    final message = error is ApiException ? error.message : error.toString();
    show(message);
  }
}
