import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taptaptest/core/navigation/app_router.dart';
import 'package:taptaptest/core/theme/app_theme.dart';
import 'package:taptaptest/features/product/data/datasources/product_api_datasource.dart';
import 'package:taptaptest/features/product/data/repositories/product_repository_impl.dart';
import 'package:taptaptest/features/product/domain/entities/product.dart';
import 'package:taptaptest/features/product/domain/repositories/product_repository.dart';
import 'package:taptaptest/features/product/presentation/bloc/product_bloc.dart';
import 'package:http/http.dart' as http;

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ProductRepository>(
      create: (context) =>
          ProductRepositoryImpl(ProductApiDataSource(client: http.Client())),
      child: BlocProvider<ProductBloc>(
        create: (context) =>
            ProductBloc(productRepository: context.read<ProductRepository>())
              ..add(ProductsFetched()),
        
        // --- YAHAN DEKHEIN: ScreenUtilInit ko MaterialApp ke bahar rakha hai ---
        child: ScreenUtilInit(
          // Default mobile-first design size
          designSize: const Size(430, 932),
          minTextAdapt: true,
          splitScreenMode: true,
          // Builder use karein taaki Material App ko context mil sake
          builder: (context, child) {
            
            // Yahan dynamic sizes set karne ki zaroorat nahi hai.
            // Hum `ScreenUtilInit` ko `MaterialApp` ke builder mein use karenge.
            // WAPIS PEHLE JAISA KAR RAHA HOON KYUNKI WOHI CORRECT THA.
            // GHALTI THEME FILE MEIN THI, MAIN.DART MEIN NAHI.
            
            // Yeh structure bilkul theek tha.
            return ValueListenableBuilder<ThemeMode>(
              valueListenable: themeNotifier,
              builder: (_, themeMode, __) {
                return MaterialApp.router(
                  title: 'Product Dashboard',
                  theme: AppTheme.lightTheme,
                  darkTheme: AppTheme.darkTheme,
                  themeMode: themeMode,
                  debugShowCheckedModeBanner: false,
                  routerConfig: AppRouter.router,
                  
                  // Yahi correct placement hai ScreenUtilInit ki
                  builder: (context, child) {
                    final mediaQuery = MediaQuery.of(context);
                    final shortestSide = mediaQuery.size.shortestSide;
                    final isTablet = shortestSide > 600;
                    final isLandscape =
                        mediaQuery.orientation == Orientation.landscape;

                    Size designSize;
                    if (isTablet) {
                      designSize = isLandscape
                          ? const Size(1366, 1024)
                          : const Size(1024, 1366);
                    } else {
                      designSize = isLandscape
                          ? const Size(932, 430)
                          : const Size(430, 932);
                    }

                    return ScreenUtilInit(
                      designSize: designSize,
                      minTextAdapt: true,
                      splitScreenMode: true,
                      // Yahan context use karein
                      child: child!,
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}