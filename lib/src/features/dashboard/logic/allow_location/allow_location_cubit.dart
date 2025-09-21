import 'package:fluttertoast/fluttertoast.dart';
import 'package:weather_app/imports_bindings.dart';

part 'allow_location_state.dart';
part 'allow_location_cubit.freezed.dart';

class AllowLocationCubit extends Cubit<AllowLocationState> {
  AllowLocationCubit() : super(const AllowLocationState());

  /// ---------- Check Location Permission ---------- \\\
  Future<void> handleLocationAccess() async {
    emit(state.copyWith(isLoading: true));
    try {
      await LocationService().getPostion();
      emit(state.copyWith(handleLocationAccess: true));
    } on ApiException catch (e) {
      await Fluttertoast.showToast(msg: e.msg);
    } finally {
      emit(state.copyWith(isLoading: false));
    }
  }
}
