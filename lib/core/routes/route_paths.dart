class RoutePaths {
  static const splash = '/';
  static const home = '/home';
  static const details = '/details/:data';
   static const login = '/login';
  
  static String detailsWithId(String id) {
    return '/details/$id';
  }
}