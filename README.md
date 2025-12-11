# StoreBounty SDK

A Flutter SDK for StoreBounty marketplace integration with standardized pagination support.

## Features

- Product management with paginated API calls
- Standardized pagination parameters and responses
- Built-in error handling and logging
- Type-safe models for all API responses

## Getting started

Add this package to your `pubspec.yaml`:

```yaml
dependencies:
  storebounty_sdk: ^1.0.0
```

## Usage

### Paginated Product Fetching

```dart
import 'package:storebounty_sdk/storebounty_sdk.dart';

// Basic usage with default pagination (page: 0, size: 20)
final response = await productsService.getProducts();

// Custom pagination parameters
final customResponse = await productsService.getProducts(
  params: ProductsQueryParams(
    page: 1,
    size: 50,
    collectionId: 'collection-123',
  ),
);

// Access pagination info
print('Total products: ${response.total}');
print('Current page: ${response.page}');
print('Has next page: ${response.hasNext}');
print('Products: ${response.products.length}');
```

### Pagination Standard

All paginated endpoints follow this standard:

- **ProductsQueryParams**: Input parameters for pagination
  - `page`: Page number (0-based, default: 0)
  - `size`: Items per page (default: 20)
  - `collectionId`: Optional collection filter

- **PaginatedResponse**: Standardized response format
  - `products`: List of items for current page
  - `total`: Total number of items
  - `page`: Current page number
  - `size`: Items per page
  - `hasNext`: Boolean indicating if next page exists
  - `hasPrevious`: Boolean indicating if previous page exists

## Additional information

For more examples, see the `/example` folder. Report issues on GitHub.
