import 'package:e_commerce_app/redux/reducer.dart';
import 'package:e_commerce_app/redux/state.dart';
import 'package:redux/redux.dart';

final store = Store<AppState>(appReducer, initialState: AppState());
