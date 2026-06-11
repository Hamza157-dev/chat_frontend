import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:chat_user/core/networking/network_info/network_info.dart';

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  NetworkInfoImpl(this.connectivity);

  @override
  Future<bool> get isConnected async {
    // connectivity_plus v6+ returns List<ConnectivityResult>
    final results = await connectivity.checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  }

  @override
  Stream<bool> get onConnectivityChanged =>
      connectivity.onConnectivityChanged
          .map((results) => results.any((r) => r != ConnectivityResult.none));
}
