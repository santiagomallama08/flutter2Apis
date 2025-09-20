// lib/services/graphql_service.dart
import 'package:gql/language.dart';               // parseString
import 'package:gql_exec/gql_exec.dart';         // Request, Operation, Response
import 'package:gql_http_link/gql_http_link.dart';// HttpLink
import '../models/user.dart';

class GraphQLService {
  final HttpLink link = HttpLink('https://graphqlzero.almansi.me/api');

  Future<List<User>> getUsers() async {
    const query = r'''
      query {
        users(options: {paginate: {page: 1, limit: 3}}) {
          data {
            id
            name
            email
          }
        }
      }
    ''';

    final request = Request(
      operation: Operation(document: parseString(query)),
    );

    final List<User> users = [];
    final Stream<Response> stream = link.request(request);

    await for (final response in stream) {
      if (response.errors != null && response.errors!.isNotEmpty) {
        throw Exception(response.errors!.map((e) => e.message).join(', '));
      }
      final data = response.data;
      if (data != null) {
        final List list = data['users']['data'] as List;
        users.addAll(list.map((e) => User.fromJson(e)));
      }
    }

    return users;
  }
}
