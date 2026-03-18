import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:bloc_api/features/posts/models/post_data_ui_model.dart';
import 'package:bloc_api/features/posts/repos/posts_repo.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'posts_event.dart';
part 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  PostsBloc() : super(PostsInitial()) {
    on<PostsInitialFetchEvent>(postsInitialFetchEvent);
  }

  FutureOr<void> postsInitialFetchEvent(
    PostsInitialFetchEvent event,
    Emitter<PostsState> emit,
  ) async {
    List<PostDataUiModel> posts = await PostsRepo.fetchPost();
    emit(PostFetchingSuccessfulState(posts: posts));
  }
}
