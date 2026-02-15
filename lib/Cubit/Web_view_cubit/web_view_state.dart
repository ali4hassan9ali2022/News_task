abstract class WebViewState {}

class WebViewInitial extends WebViewState {}

class WebViewLoading extends WebViewState {}

class WebViewSuccess extends WebViewState {}

class WebViewFailure extends WebViewState {
  final String errorMessage;
  WebViewFailure(this.errorMessage);
}
