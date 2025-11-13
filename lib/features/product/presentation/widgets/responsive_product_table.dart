import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:taptaptest/features/product/presentation/bloc/product_bloc.dart';
import 'package:taptaptest/features/product/presentation/widgets/product_form_modal.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResponsiveProductTable extends StatelessWidget {
  final ProductState state;
  const ResponsiveProductTable({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        
        // --- YAHAN DEKHEIN: IMPORTANT FIX ---
        // Breakpoint ko raw pixels (800) par check karein, .w par nahi.
        // Yeh ab aapke main_layout.dart ke breakpoint se match karega.
        if (constraints.maxWidth > 800) {
          return _buildDataTable(context, state);
        } else {
          return _buildListView(context, state);
        }
      },
    );
  }

  Widget _buildDataTable(BuildContext context, ProductState state) {
    final currencyFormat = NumberFormat.simpleCurrency();
    final theme = Theme.of(context);
    final TextStyle? headingStyle = theme.dataTableTheme.headingTextStyle;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: [
              DataColumn(label: Text('ID', style: headingStyle)),
              DataColumn(label: Text('Name', style: headingStyle)),
              DataColumn(label: Text('Category', style: headingStyle)),
              DataColumn(label: Text('Price', style: headingStyle)),
              DataColumn(label: Text('Stock', style: headingStyle)),
              DataColumn(label: Text('Actions', style: headingStyle)),
            ],
            rows: state.filteredProducts.map((product) {
              return DataRow(
                cells: [
                  DataCell(Text(product.id.toString())),
                  DataCell(
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 200.w),
                      child:
                          Text(product.title, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                  DataCell(Text(product.category)),
                  DataCell(Text(currencyFormat.format(product.price))),
                  DataCell(_buildStockChip(context, product.stock)),
                  DataCell(
                    Row(
                      children: [
                        IconButton(
                          // --- YAHAN DEKHEIN: Icon update ---
                          icon: const Icon(Icons.edit), // Changed
                          tooltip: 'Edit',
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (dialogContext) => BlocProvider.value(
                                value: BlocProvider.of<ProductBloc>(context),
                                child: ProductFormModal(product: product),
                              ),
                            );
                          },
                        ),
                        IconButton(
                          icon: Icon(Icons.arrow_forward_ios, size: 16.sp),
                          tooltip: 'Details',
                          onPressed: () {
                            context.go('/products/${product.id}');
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildListView(BuildContext context, ProductState state) {
    final theme = Theme.of(context);
    final currencyFormat = NumberFormat.simpleCurrency();

    return ListView.builder(
      itemCount: state.filteredProducts.length,
      itemBuilder: (context, index) {
        final product = state.filteredProducts[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
          child: ListTile(
            title: Text(product.title, style: theme.textTheme.titleSmall),
            subtitle: Text(product.category, style: theme.textTheme.bodySmall),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  currencyFormat.format(product.price),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                _buildStockChip(context, product.stock, isMobile: true),
              ],
            ),
            onTap: () => context.go('/products/${product.id}'),
          ),
        );
      },
    );
  }

  Widget _buildStockChip(BuildContext context, int stock,
      {bool isMobile = false}) {
    final theme = Theme.of(context);
    final bool isLight = theme.brightness == Brightness.light;
    final bool inStock = stock > 0;

    final Color chipBg = inStock
        ? (isLight
            ? Colors.green.shade100
            : Colors.green.shade900.withOpacity(0.5))
        : (isLight
            ? Colors.red.shade100
            : theme.colorScheme.error.withOpacity(0.3));

    final Color chipFg = inStock
        ? (isLight ? Colors.green.shade800 : Colors.green.shade200)
        : (isLight ? Colors.red.shade800 : Colors.red.shade200);

    return Chip(
      label: Text(
        inStock ? 'In Stock' : 'Out of Stock',
        style: theme.textTheme.labelMedium!.copyWith(color: chipFg),
      ),
      backgroundColor: chipBg,
      side: BorderSide.none,
      padding: isMobile
          ? EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h)
          : EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      labelStyle: isMobile
          ? theme.textTheme.labelSmall!.copyWith(color: chipFg)
          : theme.textTheme.labelMedium!.copyWith(color: chipFg),
    );
  }
}