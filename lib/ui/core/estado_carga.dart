/// Situación de una pantalla que obtiene datos.
enum EstadoCarga {
  /// La petición está en curso.
  cargando,

  /// Hay datos que mostrar.
  datos,

  /// La petición ha terminado bien, pero no hay ningún resultado.
  vacio,

  /// La petición ha fallado.
  error,
}
