import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:taptaptest/core/navigation/app_router.dart';
import 'package:taptaptest/core/theme/app_theme.dart';
import 'package:taptaptest/core/storage/app_storage.dart';
import 'package:taptaptest/features/product/data/datasources/product_api_datasource.dart';
import 'package:taptaptest/features/product/data/repositories/product_repository_impl.dart';
import 'package:taptaptest/features/product/domain/entities/product.dart';
import 'package:taptaptest/features/product/presentation/bloc/product_bloc.dart';
import 'package:http/http.dart' as http;

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

late final ValueNotifier<bool> authNotifier;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.initialize();
  final bool isLoggedIn = AppStorage.isLoggedIn();
  authNotifier = ValueNotifier(isLoggedIn);
  runApp(const MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = AppRouter.buildRouter(authNotifier);
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ProductRepository>(
      create: (context) =>
          ProductRepositoryImpl(ProductApiDataSource(client: http.Client())),
      child: BlocProvider<ProductBloc>(
        create: (context) =>
            ProductBloc(productRepository: context.read<ProductRepository>())
              ..add(FetchProducts()),
        child: ValueListenableBuilder<ThemeMode>(
          valueListenable: themeNotifier,
          builder: (_, themeMode, __) {
            
            return MaterialApp.router(
              title: 'Product Dashboard',
              
              theme: ThemeData(brightness: Brightness.light),
              darkTheme: ThemeData(brightness: Brightness.dark),
              
              themeMode: themeMode,
              debugShowCheckedModeBanner: false,
              routerConfig: _router, 
              
              builder: (context, child) {
                
                final mediaQuery = MediaQuery.of(context);
                final shortestSide = mediaQuery.size.shortestSide;
                final isTablet = shortestSide > 600;
                final isLandscape =
                    mediaQuery.orientation == Orientation.landscape;

                Size designSize;
                if (isTablet) {
                  designSize = isLandscape
                      ? const Size(1194, 834) 
                      : const Size(834, 1194);
                } else {
                  designSize = isLandscape
                      ? const Size(926, 428) 
                      : const Size(428, 926);
                }

                return ScreenUtilInit(
                  designSize: designSize,
                  minTextAdapt: true,
                  splitScreenMode: true,
                  
                  builder: (context, _) {
                    
                    return Theme(
                      data: themeMode == ThemeMode.light
                          ? AppTheme.lightTheme
                          : AppTheme.darkTheme,
                      child: child!,
                    );
                  },
                  child: child, 
                );
              },
            );
          },
        ),
      ),
    );
  }
}