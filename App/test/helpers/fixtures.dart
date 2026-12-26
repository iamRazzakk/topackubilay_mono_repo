import 'dart:convert';
import 'dart:io';

/// Loads a JSON fixture captured from the real backend by
/// `tool/capture_fixtures.mjs` (the `data` part of the envelope).
dynamic loadFixture(String name) =>
    jsonDecode(File('test/fixtures/$name.json').readAsStringSync());

Map<String, dynamic> loadFixtureMap(String name) =>
    (loadFixture(name) as Map).cast<String, dynamic>();

/// Wraps [data] in the backend envelope `{ success, message, data }`.
Map<String, dynamic> envelope(Object? data, {String message = 'OK'}) => {
  'success': true,
  'message': message,
  'data': data,
};
