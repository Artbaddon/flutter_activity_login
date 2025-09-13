import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  final String username;
  final Function(int) onItemSelected;
  final VoidCallback onLogout;
  final int currentIndex;

  const CustomDrawer({
    super.key,
    required this.username,
    required this.onItemSelected,
    required this.onLogout,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [_buildHeader(context), _buildMenuItems(context)],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DrawerHeader(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [scheme.primary, scheme.primaryContainer],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: scheme.onPrimary,
            child: Icon(Icons.person, size: 50, color: scheme.primary),
          ),
        
          Text(username,
              style: TextStyle(
                color: scheme.onPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              )),
          Text('usuario@demo.com',
              style: TextStyle(color: scheme.onPrimary.withOpacity(.7))),
        ],
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context) {
    return Column(
      children: [
        _buildListTile(context, Icons.home, 'Inicio', 0, currentIndex == 0),
        _buildListTile(
          context,
          Icons.person,
          'Mi Perfil',
          1,
          currentIndex == 1,
        ),
        _buildListTile(
          context,
          Icons.settings,
          'Configuración',
          2,
          currentIndex == 2,
        ),
        const Divider(),
        _buildListTile(
          context,
          Icons.notifications,
          'Notificaciones',
          3,
          false,
        ),
        _buildListTile(context, Icons.help, 'Ayuda', 4, false),
        _buildListTile(context, Icons.info, 'Acerca de', 5, false),
        const Divider(),
        _buildLogoutTile(context),
      ],
    );
  }

  Widget _buildListTile(
    BuildContext context,
    IconData icon,
    String title,
    int index,
    bool isSelected,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final Color activeColor = scheme.primary;
    final Color inactiveColor = scheme.onSurface.withOpacity(.7);
    return ListTile(
      leading: Icon(icon, color: isSelected ? activeColor : inactiveColor),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? activeColor : scheme.onSurface,
        ),
      ),
      trailing: isSelected
          ? Icon(
              Icons.arrow_forward,
              color: activeColor,
              size: 20,
            )
          : null,
      onTap: () => onItemSelected(index),
      selected: isSelected,
      selectedTileColor: activeColor.withOpacity(0.1),
    );
  }

  Widget _buildLogoutTile(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(Icons.logout, color: scheme.error),
      title: Text('Cerrar Sesión', style: TextStyle(color: scheme.error)),
      onTap: () {
        Navigator.pop(context); // Cerrar el drawer
        onLogout();
      },
    );
  }
}
