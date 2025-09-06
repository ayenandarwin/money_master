import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'http_provider.dart';

final httpProvider = Provider<HttpService>((ref) => DioHttpService());
