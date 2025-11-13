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
      // --- YAHAN DEKHEIN: FIX ho gaya ---
      body: BlocBuilder<ProductBloc, ProductState>( 
        builder: (context, state) {
// ... (rest of the file is unchanged) ...
          // Handle Loading State
          if (state.status == ProductStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          // Handle Failure State
          if (state.status == ProductStatus.failure) {
            // --- YAHAN DEKHEIN ---
            // Explicitly style the error text
            return Center(
              child: Text(
                'Failed to load products: ${state.error}',
                // Using a style that stands out, like bodyLarge, and applying the theme's error color
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            );
          }

          // --- YAHAN DEKHEIN: FIX SHURU ---
          // Handle Success State
          // Wrap the entire Column in a single Padding
          return Padding(
            padding: EdgeInsets.all(16.0.r),
            child: Column(
              children: [
                // Filter and Search Bar
                _buildFilterBar(context, state),
                
                // Add vertical spacing between filter bar and table
                SizedBox(height: 16.h),

                // Responsive Product List
                Expanded(
                  // Remove the Padding from here
                  child: ResponsiveProductTable(state: state),
                ),
              ],
            ),
          );
          // --- YAHAN DEKHEIN: FIX KHATAM ---
        },
      ),
    );
  }

  /// Builds the search and category filter bar
  Widget _buildFilterBar(BuildContext context, ProductState state) {
    // --- 1. Get theme data ---
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    // --- YAHAN DEKHEIN: Remove the outer Padding widget ---
    return Row(
      children: [
        // Search
        Expanded(
          flex: 2,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search by name...',
              // --- UPDATE ---
              // Explicitly apply the hintStyle from the theme
              hintStyle: theme.inputDecorationTheme.hintStyle,
              prefixIcon: const Icon(Icons.search),
            ),
            onChanged: (query) {
              context.read<ProductBloc>().add(ProductSearched(query));
            },
          ),
        ),
        // This SizedBox is correctly scaled
        SizedBox(width: 16.w),
        // Category Filter
        Expanded(
          flex: 1,
          child: DropdownButtonFormField<String>(
            value: state.currentCategory,
            decoration: InputDecoration(
              labelText: 'Category',
              // --- UPDATE ---
              // Explicitly apply a style for the label
              // (Using bodyLarge as it's a good default for form fields)
              labelStyle: textTheme.bodyLarge,
            ),
            items: state.categories.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(
                  category,
                  // --- UPDATE ---
                  // Explicitly apply a style for the item in the list
                  style: textTheme.bodyMedium,
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                // Send filter event to the BLoC
                context.read<ProductBloc>().add(ProductFiltered(category: value));
              }
            },
          ),
        ),
      ],
    );
  }
}