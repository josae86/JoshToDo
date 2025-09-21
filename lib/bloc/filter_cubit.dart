import 'package:bloc/bloc.dart';

enum Filter { all, completed, pending }

class FilterCubit extends Cubit<Filter> {
  FilterCubit() : super(Filter.all);

  void setFilter(Filter filter) => emit(filter);
}
