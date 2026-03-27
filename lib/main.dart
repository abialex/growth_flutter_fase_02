import 'package:flutter/material.dart';

import 'core/container.dart';
import 'core/errors/failures.dart';
import 'data/models/auth/auth_model_response.dart';
import 'data/models/cart/cart_model_response.dart';
import 'data/models/user/user_model_response.dart';
import 'data/services/fake_store_api_service.dart';

part 'pages/login_page.dart';
part 'pages/carts_page.dart';
part 'pages/users_page.dart';
part 'pages/shared_widgets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Growth Flutter Fase 02',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _pageController = PageController();
  final _currentPage = ValueNotifier<int>(0);

  late final FakeStoreApiService _service;

  final _loginState = ValueNotifier<ViewState<AuthModelResponse>>(ViewState.loading());
  final _cartsState = ValueNotifier<ViewState<List<CartModelResponse>>>(ViewState.loading());
  final _usersState = ValueNotifier<ViewState<List<UserModelResponse>>>(ViewState.loading());

  @override
  void initState() {
    super.initState();
    _service = getIt<FakeStoreApiService>();
    _fetchLogin();
    _fetchCarts();
    _fetchUsers();
  }

  Future<void> _fetchLogin() async {
    final result = await _service.login(username: 'mor_2314', password: '83r5^_');
    _loginState.value = result.fold(
      (failure) => ViewState.error(failure),
      (auth)    => ViewState.success(auth),
    );
  }

  Future<void> _fetchCarts() async {
    final result = await _service.getCarts();
    _cartsState.value = result.fold(
      (failure) => ViewState.error(failure),
      (carts)   => ViewState.success(carts),
    );
  }

  Future<void> _fetchUsers() async {
    final result = await _service.getUsers();
    _usersState.value = result.fold(
      (failure) => ViewState.error(failure),
      (users)   => ViewState.success(users),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _currentPage.dispose();
    _loginState.dispose();
    _cartsState.dispose();
    _usersState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titles = ['Login', 'Carts', 'Users'];

    return Scaffold(
      appBar: AppBar(
        title: ValueListenableBuilder<int>(
          valueListenable: _currentPage,
          builder: (context, page, _) => Text(titles[page]),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(titles.length, (i) {
              return ValueListenableBuilder<int>(
                valueListenable: _currentPage,
                builder: (context, page, _) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.only(bottom: 8, left: 4, right: 4),
                    width: page == i ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: page == i
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                },
              );
            }),
          ),
        ),
      ),
      body: PageView(
        controller: _pageController,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (i) => _currentPage.value = i,
        children: [
          ValueListenableBuilder<ViewState<AuthModelResponse>>(
            valueListenable: _loginState,
            builder: (context, state, _) => _LoginPage(
              loading: state.loading,
              auth: state.data,
              error: state.error,
            ),
          ),
          ValueListenableBuilder<ViewState<List<CartModelResponse>>>(
            valueListenable: _cartsState,
            builder: (context, state, _) => _CartsPage(
              loading: state.loading,
              carts: state.data,
              error: state.error,
            ),
          ),
          ValueListenableBuilder<ViewState<List<UserModelResponse>>>(
            valueListenable: _usersState,
            builder: (context, state, _) => _UsersPage(
              loading: state.loading,
              users: state.data,
              error: state.error,
            ),
          ),
        ],
      ),
    );
  }
}

class ViewState<T> {
  final bool loading;
  final T? data;
  final Failure? error;

  ViewState._({this.loading = false, this.data, this.error});

  factory ViewState.loading() => ViewState._(loading: true);
  factory ViewState.success(T data) => ViewState._(data: data);
  factory ViewState.error(Failure error) => ViewState._(error: error);
}

