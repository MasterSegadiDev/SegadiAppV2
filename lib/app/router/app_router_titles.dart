class AppRouteTitles {
  AppRouteTitles._();

  static const Map<String, String> _titles = {
    '/home': 'Inicio',
    '/services': 'Servicios asignados',
    '/local-service': 'Servicios Locales Por Tramo',
    '/evidence/eir': 'Enviar Envidencia Entrega Contenedor',
    '/maintenance': 'Mantenimiento de unidades',
    '/maintenance-reports': 'Mis Reportes de mantenimiento',
    '/services-finished': 'Servicios finalizados',
    '/movement-container': 'Movimiento de Contenedores',
    '/container-movement-list': 'Listado movimiento de contenedores',
  };

  static String forPath(String path) {
    return _titles[path] ?? '';
  }
}
