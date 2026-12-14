class UsuarioDto {
  const UsuarioDto({
    required this.codigo,
    required this.alias,
    required this.nombre,
    required this.email,
  });

  final int codigo;
  final String alias;
  final String nombre;
  final String email;
}
