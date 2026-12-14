import '../models/plantilla_dto.dart';
import '../models/usuario_dto.dart';

class MemesLocalService {
  const MemesLocalService();

  List<UsuarioDto> leerUsuarios() => const [
    UsuarioDto(codigo: 1, alias: 'ana', nombre: 'Ana', email: 'ana@memelab.es'),
    UsuarioDto(codigo: 2, alias: 'pau', nombre: 'Pau', email: 'pau@memelab.es'),
    UsuarioDto(
      codigo: 3,
      alias: 'lucia',
      nombre: 'Lucía',
      email: 'lucia@memelab.es',
    ),
  ];

  List<PlantillaDto> leerPlantillas() => const [
    PlantillaDto(
      codigo: 1,
      titulo: 'One Does Not Simply',
      url: 'https://i.imgflip.com/1bij.jpg',
    ),
    PlantillaDto(
      codigo: 2,
      titulo: 'Disaster Girl',
      url: 'https://i.imgflip.com/23ls.jpg',
    ),
    PlantillaDto(
      codigo: 3,
      titulo: 'Ancient Aliens',
      url: 'https://i.imgflip.com/26am.jpg',
    ),
    PlantillaDto(
      codigo: 4,
      titulo: 'Bad Luck Brian',
      url: 'https://i.imgflip.com/1bip.jpg',
    ),
    PlantillaDto(
      codigo: 5,
      titulo: 'Roll Safe',
      url: 'https://i.imgflip.com/1h7in3.jpg',
    ),
    PlantillaDto(
      codigo: 6,
      titulo: 'Hide the Pain Harold',
      url: 'https://i.imgflip.com/gk5el.jpg',
    ),
    PlantillaDto(
      codigo: 7,
      titulo: 'Futurama Fry',
      url: 'https://i.imgflip.com/1bgw.jpg',
    ),
    PlantillaDto(
      codigo: 8,
      titulo: 'Waiting Skeleton',
      url: 'https://i.imgflip.com/2fm6x.jpg',
    ),
  ];
}
