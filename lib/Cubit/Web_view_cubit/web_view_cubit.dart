import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'web_view_state.dart';

class WebViewCubit extends Cubit<WebViewState> {
  WebViewCubit() : super(WebViewInitial());

  late WebViewController controller;

  void init(String url) {
    emit(WebViewLoading());

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) => emit(WebViewSuccess()),
          onWebResourceError: (error) =>
              emit(WebViewFailure(error.description)),
        ),
      )
      ..loadRequest(Uri.parse(url));
  }

  Future<bool> canGoBack() async {
    return await controller.canGoBack();
  }

  void goBack() {
    controller.goBack();
  }
}
