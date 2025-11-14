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
    DataColumn _buildSortableColumn(
      String label,
      ProductSortColumn column,
    ) {
      return DataColumn(
        label: Row(
          children: [
            Text(label),
            if (state.sortColumn == column)
              Icon(
                state.sortAscending ? Icons.arrow_upward : Icons.arrow_downward,
                size: 16.sp,
                color: theme.colorScheme.primary,
              ),
          ],
        ),
        onSort: (columnIndex, ascending) {
          context.read<ProductBloc>().add(SortColumn(column));
        },
      );
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            sortColumnIndex: state.sortColumn?.index,
            sortAscending: state.sortAscending,
            columns: [
              _buildSortableColumn('ID', ProductSortColumn.id),
              _buildSortableColumn('Name', ProductSortColumn.name),
              _buildSortableColumn('Category', ProductSortColumn.category),
              _buildSortableColumn('Price', ProductSortColumn.price),
              _buildSortableColumn('Stock', ProductSortColumn.stock),
              const DataColumn(label: Text('Actions')),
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
                          icon: const Icon(Icons.edit),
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

    final listProducts = state.filteredProducts;
    return ListView.builder(
      itemCount: listProducts.length,
      itemBuilder: (context, index) {
        final product = listProducts[index];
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