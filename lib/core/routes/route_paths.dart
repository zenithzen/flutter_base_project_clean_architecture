class RoutePaths {
  static const splash = '/';
  static const home = '/home';
  static const settings = '/settings';
  static const details = '/details/:data';
  static const login = '/login';
  static const register = '/register';
  
  static String detailsWithId(String id) {
    return '/details/$id';
  }
}