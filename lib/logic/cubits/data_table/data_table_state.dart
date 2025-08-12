part of 'data_table_cubit.dart';

class DataTableState extends Equatable {
  final String tableContent;
  final bool withSearch;

  DataTableState({required this.tableContent,required this.withSearch});

  factory DataTableState.initial()=> DataTableState(tableContent: 'Courses',withSearch: true);

  @override
  String toString() {
    return 'DataTableState{tableContent: $tableContent, withSearch $withSearch}';
  }

  DataTableState copyWith({
    String? tableContent,
    bool? withSearch,
  }) {
    return DataTableState(
      tableContent: tableContent ?? this.tableContent,
      withSearch: withSearch?? this.withSearch,
    );
  }

  @override
  List<Object> get props => [tableContent, withSearch];
}