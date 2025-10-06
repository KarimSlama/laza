# 🛍️ Laza — E-commerce Mobile App (Flutter + Clean Architecture)

A **modern and scalable e-commerce mobile application** built with **Flutter**, following **Clean Architecture principles**, and powered by **Dio + Retrofit** for networking.  
Laza delivers a smooth, beautiful, and high-performance shopping experience for mobile users.

## 🚀 Overview

**Laza** is a full-featured e-commerce mobile app designed and developed to demonstrate best practices in architecture, UI/UX, and API integration.

This project goes beyond UI — it’s a **production-ready Flutter app** with a **modular structure**, **real API layer**, and **clean separation of concerns**.


## 🧱 Architecture — Clean, Modular & Scalable

The project follows **Clean Architecture** to ensure:
- Clear separation between **presentation**, **domain**, and **data** layers.
- Easy testing, maintenance, and scalability.
- Consistent dependency flow from outer to inner layers.



## ⚙️ Tech Stack

| Layer | Technologies |
|-------|---------------|
| **Frontend** | Flutter (Dart) |
| **Architecture** | Clean Architecture + Cubit (from `flutter_bloc`) |
| **Networking** | Dio + Retrofit |
| **Storage** | SharedPreferences |
| **Dependency Injection** | GetIt |
| **Backend API** | (custom backend for full control) |
| **State Management** | Cubit |
| **Model Generation** | Freezed + JsonSerializable |
| **Testing** | Flutter test, mocktail |
| **Version Control** | Git & GitHub |


## 📁 Project Structure

```

```

## 🧩 Key Features

### User Experience
- Modern & responsive UI based on [Laza UI Kit on Figma](https://www.figma.com/design/2byM3zrVp7uyzDO4TAyRlL/Laza---Ecommerce-Mobile-App-UI-Kit--Community-)
- Smooth animations & transitions
- Dark/Light theme support
- Accessible design (WCAG-compliant)

### Core App Features
-  Authentication (Login / Register / Logout)
-  Home screen with banners, categories, product grids
-  Add to Cart / Remove from Cart
-  Checkout & Payment flow (mocked or real API)
-  Product search & filters
-  Favorites / Wishlist
-  Profile management
-  Real-time API integration with Dio + Retrofit



## 🧠 Clean Architecture in Action

| Layer | Responsibility | Example |
|--------|----------------|----------|
| **Data** | Handles API calls, caching, repositories | `product_remote_data_source.dart`, `product_repository_impl.dart` |
| **Domain** | Defines entities & use cases | `get_product_details_usecase.dart` |
| **Presentation** | Cubits, UI, states, events | `product_cubit.dart`, `product_screen.dart` |

This structure keeps your code testable, maintainable, and easy to scale as the app grows.



## 🔌 API Integration (Dio + Retrofit)

Example of Retrofit interface for the Product module:

```dart
@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ProductService {
  factory ProductService(Dio dio, {String baseUrl}) = _ProductService;

  @GET('/products')
  Future<List<ProductModel>> getProducts();

  @GET('/products/{id}')
  Future<ProductModel> getProductDetails(@Path('id') int id);
}

```
And the dependency injection setup:

```
final getIt = GetIt.instance;

void setup() {
  getIt.registerLazySingleton<Dio>(() => Dio(BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
      )));
  getIt.registerLazySingleton<ProductService>(
      () => ProductService(getIt<Dio>()));
  getIt.registerFactory(() => ProductCubit(getIt()));
}
```

## 🧰 Installation & Setup

1. Clone the repository

```dart
git clone https://github.com/KarimSlama/laza_ecommerce.git
cd laza_ecommerce
```

2. Install dependencies

```dart
flutter pub get
```

3. Run the app
```dart
flutter run

```