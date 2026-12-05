import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../routers.dart';
import '../../theme/theme_toggle_action.dart';
import 'bloc/home_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AutoService'),
        actions: const [
          ThemeToggleAction(),
        ],
      ),
      body: _selectedIndex == 0 ? _buildHomeBody() : _buildProfileBody(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Главная',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeBody() {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        switch (state) {
          case HomeInitial():
            return const Center(child: Text('Данные ещё не загружены'));

          case HomeLoading():
            return const Center(child: CircularProgressIndicator());

          case HomeError(:final message):
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    message,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context
                        .read<HomeBloc>()
                        .add(const RefreshHomeDataEvent()),
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            );

          case HomeLoaded(:final brands):
            return _buildLoadedBody(brands);
        }
      },
    );
  }

  Widget _buildLoadedBody(List brands) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        final crossAxisCount = isWide ? 2 : 1;
        final horizontalPadding = isWide ? 50.0 : 16.0;
        final verticalSpacing = isWide ? 24.0 : 12.0;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'АВтоТор',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(),
              Text(
                'Данное приложение позволит вам отслеживать состояние '
                    'вашего автомобиля во время ремонта в нашем сервисе',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: verticalSpacing,
                  crossAxisSpacing: 16,
                  childAspectRatio: isWide ? 2.5 : 2.8,
                ),
                itemCount: brands.length,
                itemBuilder: (context, index) {
                  final brand = brands[index];
                  return Card(
                    elevation: 4,
                    child: ListTile(
                      leading: Icon(brand.icon),
                      title: Text(
                        brand.title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        brand.shortDescription,
                        style: theme.textTheme.bodyMedium,
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          Routes.detail,
                          arguments: {
                            'title': brand.title,
                            'description': brand.fullDescription,
                            'icon': brand.icon,
                          },
                        );
                      },
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.star, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    'Ильин А.Е. ИКБО-60-23',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildProfileBody() {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 50,
            backgroundColor: theme.colorScheme.primary,
            child: Icon(
              Icons.person,
              size: 60,
              color: theme.colorScheme.onPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Ильин А.Е.',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ИКБО-60-23',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, Routes.profile);
            },
            icon: const Icon(Icons.edit),
            label: const Text('Редактировать профиль'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.login,
                    (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Выйти'),
          ),
        ],
      ),
    );
  }
}