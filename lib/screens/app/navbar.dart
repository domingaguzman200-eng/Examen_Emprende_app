import 'package:flutter/material.dart';
import 'package:dominga/screens/app/1eventos.dart';
import 'package:dominga/screens/app/2comunidad.dart';
import 'package:dominga/screens/app/3home.dart';
import 'package:dominga/screens/app/4asesoria.dart';
import 'package:dominga/screens/app/cursos.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:dominga/screens/login.dart';
import 'package:dominga/screens/app/navbar.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _currentIndex = 2;

  final List<Widget> _screens = [
    const EventosPage(),
    const ComunidadScreen(),
    const HomeScreenApp(),
    const AsesoriaScreen(),
    const CursosPage(),
  ];

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
  }

  void _signOut() async {
    await GoogleSignIn.instance.signOut();
    await FirebaseAuth.instance.signOut();

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _currentIndex == 2
          ? AppBar(
              leading: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.asset('assets/images/Logoapp.png'),
              ),

              centerTitle: true,

              title: const Text('Emprende +'),
              actions: [
                IconButton(
                  icon: Icon(
                    Icons.logout,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  onPressed: _signOut,
                ),
                IconButton(
                  icon: Icon(
                    Icons.person,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  onPressed: _signOut,
                ),
              ],
            )
          : null,
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Theme.of(context).hintColor,
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(
            icon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/eventoslogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).hintColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            activeIcon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/eventoslogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Eventos',
          ),
          BottomNavigationBarItem(
            icon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/comunidadlogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).hintColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            activeIcon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/comunidadlogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Comunidad',
          ),
          BottomNavigationBarItem(
            icon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/homelogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).hintColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            activeIcon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/homelogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/asesoriaslogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).hintColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            activeIcon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/asesoriaslogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Asesorías',
          ),
          BottomNavigationBarItem(
            icon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/cursoslogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).hintColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            activeIcon: SizedBox(
              width: 24,
              height: 24,
              child: SvgPicture.asset(
                'assets/images/nav/cursoslogo.svg',
                colorFilter: ColorFilter.mode(
                  Theme.of(context).primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: 'Cursos',
          ),
        ],
      ),
    );
  }
}
