import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taptaptest/features/product/presentation/bloc/product_bloc.dart';
import 'package:taptaptest/features/product/presentation/widgets/product_form_modal.dart';
import 'package:taptaptest/features/product/presentation/widgets/responsive_product_table.dart';

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Products',
          style: theme.appBarTheme.titleTextStyle,
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0.r),
            child: FilledButton.icon(
              icon: const Icon(Icons.add),
              label: Text(
                'Add Product',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (dialogContext) {
                    return BlocProvider.value(
                      value: BlocProvider.of<ProductBloc>(context),
                      child: const ProductFormModal(),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state.status == ProductStatus.initial || (state.status == ProductStatus.loading && state.products.isEmpty)) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == ProductStatus.failure) {
            return Center(
              child: Text(
                'Failed to load products: ${state.error}',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            );
          }
          return Padding(
            padding: EdgeInsets.all(16.0.r),
            child: Column(
              children: [
                _buildFilterBar(context, state),
                SizedBox(height: 16.h),
                if (state.status == ProductStatus.loading)
                  const LinearProgressIndicator(),
                  
                Expanded(
                  child: ResponsiveProductTable(state: state),
                ),
                
                SizedBox(height: 16.h),
                _buildPaginationControls(context, state),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilterBar(BuildContext context, ProductState state) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final TextEditingController searchController = TextEditingController(text: state.currentSearchQuery);
    
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              hintText: 'Search by name...',
              hintStyle: theme.inputDecorationTheme.hintStyle,
              prefixIcon: const Icon(Icons.search),
            ),
            onSubmitted: (query) {
              context.read<ProductBloc>().add(UpdateSearchQuery(query));
            },
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          flex: 1,
          child: DropdownButtonFormField<String>(
            value: state.currentCategory,
            decoration: InputDecoration(
              labelText: 'Category',
              labelStyle: textTheme.bodyLarge,
            ),
            items: state.categories.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(
                  category,
                  style: textTheme.bodyMedium,
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                searchController.clear();
                context.read<ProductBloc>().add(UpdateCategory(value));
              }
            },
          ),
        ),
      ],
    );
  }
  Widget _buildPaginationControls(BuildContext context, ProductState state) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Page ${state.currentPage} of ${state.totalPages} (${state.totalProducts} items)',
          style: textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        
        Row(
          children: [
            OutlinedButton(
              onPressed: state.currentPage > 1
                  ? () {
                      context.read<ProductBloc>().add(ChangePage(state.currentPage - 1));
                    }
                  : null,
              child: const Icon(Icons.chevron_left),
            ),
            SizedBox(width: 16.w),
            OutlinedButton(
              onPressed: state.currentPage < state.totalPages
                  ? () {
                      context.read<ProductBloc>().add(ChangePage(state.currentPage + 1));
                    }
                  : null,
              child: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ],
    );
  }
}