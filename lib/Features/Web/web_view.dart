import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/Cubit/Theme_cubit.dart/theme_cubit.dart';
import 'package:news/Cubit/Web_view_cubit/web_view_cubit.dart';
import 'package:news/Cubit/Web_view_cubit/web_view_state.dart';
import 'package:news/Features/Home/Widgets/build_home.dart';
import 'package:webview_flutter/webview_flutter.dart';

class NewsWebView extends StatelessWidget {
  const NewsWebView({super.key, required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    var themeCubit = BlocProvider.of<ThemeCubit>(context);
    var isDark = themeCubit.themeMode == ThemeMode.dark;
    return BlocProvider(
      create: (_) => WebViewCubit()..init(url),
      child: BlocBuilder<WebViewCubit, WebViewState>(
        builder: (context, state) {
          final cubit = context.read<WebViewCubit>();

          return WillPopScope(
            onWillPop: () async {
              if (await cubit.canGoBack()) {
                cubit.goBack();
                return false;
              }
              return true;
            },
            child: Scaffold(
              drawer: buildDrawer(size: size, themeCubit: themeCubit),

              body: Stack(
                children: [
                  WebViewWidget(controller: cubit.controller),
                  if (state is WebViewLoading)
                    const Center(child: CircularProgressIndicator()),
                  if (state is WebViewFailure)
                    Center(child: Text(state.message)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
