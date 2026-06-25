// lib/common/auth/auth_event.dart
import 'dart:async';

enum AuthEvent { logout }

// 어떤 Provider도 import 하지 않는 순수 Dart 객체
final authEventController = StreamController<AuthEvent>.broadcast();