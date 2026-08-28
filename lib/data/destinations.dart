import '../models/destination.dart';

const List<Destination> destinations = <Destination>[
  Destination(
    id: 'patagonia',
    name: 'Patagônia Essencial',
    location: 'El Calafate e El Chaltén, Argentina',
    description:
        'Montanhas imponentes, lagos cristalinos e geleiras em uma jornada '
        'inesquecível pelo extremo sul da América.',
    imageAsset: 'assets/images/explore_mundo_patagonia_banner.png',
    rating: 4.9,
    reviewCount: 328,
    price: 8490,
    duration: '8 dias / 7 noites',
    highlights: <String>[
      'Visita ao Glaciar Perito Moreno',
      'Trilhas guiadas em El Chaltén',
      'Hospedagem com café da manhã',
    ],
  ),
  Destination(
    id: 'fernando-de-noronha',
    name: 'Fernando de Noronha',
    location: 'Pernambuco, Brasil',
    description:
        'Mar turquesa, praias preservadas e experiências em meio à natureza '
        'em um dos destinos mais desejados do Brasil.',
    imageAsset: 'assets/images/explore_mundo_praia_tropical_banner.png',
    rating: 4.9,
    reviewCount: 412,
    price: 7290,
    duration: '6 dias / 5 noites',
    highlights: <String>[
      'Passeio de barco pela ilha',
      'Trilha com mirantes naturais',
      'Tempo livre para praias e mergulho',
    ],
  ),
  Destination(
    id: 'paraty',
    name: 'Encantos de Paraty',
    location: 'Rio de Janeiro, Brasil',
    description:
        'História, cultura e natureza se encontram entre o centro colonial, '
        'ilhas de águas calmas e a exuberância da Mata Atlântica.',
    imageAsset: 'assets/images/explore_mundo_colonial_banner.png',
    rating: 4.8,
    reviewCount: 276,
    price: 3890,
    duration: '5 dias / 4 noites',
    highlights: <String>[
      'Caminhada guiada pelo centro histórico',
      'Passeio de escuna pela baía',
      'Experiência gastronômica caiçara',
    ],
  ),
];
