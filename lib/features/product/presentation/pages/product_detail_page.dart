import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:taptaptest/features/product/domain/entities/product.dart';
import 'package:taptaptest/features/product/presentation/bloc/product_bloc.dart';
import 'package:taptaptest/features/product/presentation/widgets/product_form_modal.dart';

class ProductDetailPage extends StatelessWidget {
  final int productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        final matchingProducts = state.products.where((p) => p.id == productId);
        final Product? product = matchingProducts.isEmpty
            ? null
            : matchingProducts.first;

        if (state.status == ProductStatus.loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (product == null) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: Text(
                'Product not found or still loading...',
                style: textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ),
          );
        }
        
        final bool inStock = product.stock > 0;
        final Color stockColor = inStock
            ? (theme.brightness == Brightness.light ? Colors.green.shade800 : Colors.green.shade300)
            : theme.colorScheme.error;


        return Scaffold(
          appBar: AppBar(
            title: Text(
              product.title,
              style: theme.appBarTheme.titleTextStyle,
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
          ),
          body: ListView(
            padding: EdgeInsets.all(24.0.r),
            children: [
              Card(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        NumberFormat.simpleCurrency().format(product.price),
                        style: textTheme.headlineSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Chip(
                        label: Text(
                          inStock ? 'In Stock' : 'Out of Stock',
                          style: textTheme.labelLarge?.copyWith(color: stockColor),
                        ),
                        backgroundColor: stockColor.withOpacity(0.15),
                        side: BorderSide.none,
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Card(
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    children: [
                      _buildInfoRow(
                        context,
                        Icons.category_outlined,
                        'Category',
                        product.category,
                      ),
                      Divider(height: 24.h),
                      _buildInfoRow(
                        context,
                        Icons.inventory_2_outlined,
                        'Stock Quantity',
                        '${product.stock.toString()} units',
                      ),
                      Divider(height: 24.h),
                      _buildInfoRow(
                        context,
                        Icons.tag,
                        'Product ID',
                        product.id.toString(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            icon: const Icon(Icons.edit),
            label: Text(
              'Edit Product',
              style: textTheme.labelLarge, 
            ),
            onPressed: () {
              showDialog(
                context: context,
                builder: (dialogContext) {
                  return BlocProvider.value(
                    value: BlocProvider.of<ProductBloc>(context),
                    child: ProductFormModal(product: product),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String title,
    String value,
  ) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Row(
      children: [
        Icon(
          icon,
          color: theme.colorScheme.primary,
          size: 20.sp,
        ),
        SizedBox(width: 16.w),
        Text(
          title,
          style: textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}