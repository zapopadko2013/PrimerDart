import 'dart:async';
import 'dart:core';
import 'dart:math';
import 'package:uuid/uuid.dart';

/// Value object representing a valid UUIDv4.
class UserId {
  /// Creates a new [UserId] after validating it is a 36-character UUIDv4.
  UserId(String id) {
    final regex = RegExp(
        r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
        caseSensitive: false);
    if (!regex.hasMatch(id)) {
      throw ArgumentError.value(id, 'id', 'Must be a valid UUIDv4');
    }
    _id = id;
  }

  late final String _id;

  /// Returns the string representation of this UUID.
  String get value => _id;

  @override
  String toString() => _id;
}

/// Value object representing a validated user name.
class UserName {
  /// Creates a [UserName] with 4-32 alphabetical letters.
  UserName(String name) {
    if (name.length < 4 || name.length > 32) {
      throw ArgumentError.value(name, 'name', 'Must be 4-32 characters long');
    }
    if (!RegExp(r'^[A-Za-z]+$').hasMatch(name)) {
      throw ArgumentError.value(name, 'name', 'Must contain only letters');
    }
    _name = name;
  }

  late final String _name;

  String get value => _name;

  @override
  String toString() => _name;
}

/// Value object representing a user biography.
class UserBio {
  /// Creates a [UserBio] of maximum 255 characters.
  UserBio(String bio) {
    if (bio.length > 255) {
      throw ArgumentError.value(bio, 'bio', 'Must be <= 255 characters');
    }
    _bio = bio;
  }

  late final String _bio;

  String get value => _bio;

  @override
  String toString() => _bio;
}

/// Represents a user entity with validated fields.
class User {
  /// Creates a [User].
  const User({
    required this.id,
    this.name,
    this.bio,
  });

  /// Unique identifier of the user (UUIDv4).
  final UserId id;

  /// User name (4-32 alphabetical letters).
  final UserName? name;

  /// User biography (<= 255 characters).
  final UserBio? bio;
}

/// Simulated backend storing users.
class Backend {
  final Map<String, User> _store = {};

  /// Returns a user by [id].
  Future<User> getUser(UserId id) async {
    return _store[id.value] ?? User(id: id);
  }

  /// Updates user fields.
  Future<void> putUser(UserId id, {UserName? name, UserBio? bio}) async {
    final old = _store[id.value];
    _store[id.value] = User(
      id: id,
      name: name ?? old?.name,
      bio: bio ?? old?.bio,
    );
  }
}

/// High-level service for working with [User]s.
class UserService {
  /// Creates a [UserService] backed by [backend].
  UserService(this.backend);

  /// Backend instance.
  final Backend backend;

  /// Fetches a [User] by [id].
  Future<User> get(UserId id) async {
    return backend.getUser(id);
  }

  /// Updates a [User].
  Future<void> update(User user) async {
    await backend.putUser(
      user.id,
      name: user.name,
      bio: user.bio,
    );
  }
}

void main() async {
  final backend = Backend();
  final service = UserService(backend);

  // Example usage:
  final uuid = Uuid().v4();
  final userId = UserId(uuid);
  final name = UserName('Alice');
  final bio = UserBio('I am a Dart developer.');

  final user = User(id: userId, name: name, bio: bio);

  await service.update(user);

  final fetched = await service.get(userId);
  print('User id: ${fetched.id}, name: ${fetched.name}, bio: ${fetched.bio}');
}
