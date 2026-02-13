abstract class WebViewState {}

class WebViewInitial extends WebViewState {}

class WebViewLoading extends WebViewState {}

class WebViewLoaded extends WebViewState {}

class WebViewFailure extends WebViewState {
  final String message;
  WebViewFailure(this.message);
}
