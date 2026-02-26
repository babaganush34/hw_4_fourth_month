import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fourth_m_hw_4/data/api/api_todos.dart';
import 'package:fourth_m_hw_4/data/models/list_todos_model.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc(this._apiService) : super(TodoInitial()) {
    on<GetAllTodosEvent>(_getAllTodos);
    on<GetTodoByIdEvent>(_getTodoById);
  }

  final TodoApiService _apiService;

  Future<void> _getAllTodos(
    GetAllTodosEvent event,
    Emitter<TodoState> emit,
  ) async {
    emit(LoadingTodoState());
    try {
      final ListTodosModel listTodosModel = await _apiService.getListTodo();
      emit(LoadedAllTodosState(listTodosModel: listTodosModel));
    } catch (exception, stackTrace) {
      print(exception);
      print(stackTrace);
      emit(ErrorTodoState());
    }
  }

  Future<void> _getTodoById(
    GetTodoByIdEvent event,
    Emitter<TodoState> emit,
  ) async {
    emit(LoadingTodoState());
    try {
      final TodoModel todoModel = await _apiService.getTodo(id: event.id);
      emit(LoadedTodoState(todoModel: todoModel));
    } catch (exception, stackTrace) {
      print(exception);
      print(stackTrace);
      emit(ErrorTodoState());
    }
  }
}
