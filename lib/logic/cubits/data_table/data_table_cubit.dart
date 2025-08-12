import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'data_table_state.dart';

class DataTableCubit extends Cubit<DataTableState> {
  DataTableCubit() : super(DataTableState.initial());

  void changeTable(String tableContent) async{
    emit(state.copyWith(tableContent: tableContent));
  }
  void changeSearch(bool withSearch) async {
    emit(state.copyWith(withSearch: withSearch));
  }
}
