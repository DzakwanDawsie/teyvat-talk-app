/// Navigation routes for the app
enum NavigationRoute {
  home("/"),
  chat("/chat"),
  profile("/profile");

  const NavigationRoute(this.name);
  final String name;
}
