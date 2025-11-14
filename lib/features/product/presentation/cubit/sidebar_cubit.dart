import 'package:bloc/bloc.dart';

class SidebarCubit extends Cubit<bool> {
  SidebarCubit() : super(true);

  void toggle() => emit(!state);
}