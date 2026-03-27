part of '../main.dart';

class _UsersPage extends StatelessWidget {
  final bool loading;
  final List<UserModelResponse>? users;
  final Failure? error;

  const _UsersPage({required this.loading, this.users, this.error});

  @override
  Widget build(BuildContext context) {
    if (loading) return const _LoadingView();
    if (error != null) return _ErrorView(message: error!.message, code: error!.code);

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: users!.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final user = users![i];
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('${user.id}')),
            title: Text('${user.name.firstname} ${user.name.lastname}'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('@${user.username}'),
                Text(user.email),
                Text(user.phone),
                Text('${user.address.city}, ${user.address.street} ${user.address.number}'),
              ],
            ),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}
