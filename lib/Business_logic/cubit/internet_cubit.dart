import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'internet_state.dart';

class InternetCubit extends Cubit<InternetState> {
  final Connectivity _connectivity;
  late final Stream<List<ConnectivityResult>> _connectivityStream;

  InternetCubit(this._connectivity) : super(InternetLoading()) {
    _connectivityStream = _connectivity.onConnectivityChanged;
    _connectivityStream.listen((results) {
      // results is a List<ConnectivityResult>
      final result = results.isNotEmpty ? results.first : ConnectivityResult.none;

      if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi) {
        emit(InternetConnected());
      } else {
        emit(InternetDisconnected());
      }
    });
  }
}
