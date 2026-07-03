import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:shopy_mws/network.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<GetHome>(_onGetHome);
  }

  final ApiClient apiclient = ApiClient();

  List<Map<String, dynamic>> responsedata = [];

  Future<void> _onGetHome(
    GetHome event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());

    try {
      final response = await apiclient.getData('/products');

      print("Response: $response");

      if (response is List) {
        responsedata = List<Map<String, dynamic>>.from(response);
      }
      else {
        throw Exception("Unexpected Error");
      }

      print("First Product: ${responsedata[0]['title']}");

      emit(HomeSuccess());
    } catch (e, s) {
      debugPrint("Error: $e");
      emit(Homefailiure());
    }
  }
}