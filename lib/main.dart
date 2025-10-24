import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Netflix Clone - Diseño',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.redAccent,
        textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: const NetflixHomePage(),
    );
  }
}

class NetflixHomePage extends StatefulWidget {
  const NetflixHomePage({super.key});

  @override
  State<NetflixHomePage> createState() => _NetflixHomePageState();
}

class _NetflixHomePageState extends State<NetflixHomePage> {
  final TextEditingController _emailController = TextEditingController();
  final List<bool> _faqOpen = List<bool>.filled(6, false);
  // Lista editable de imágenes para la sección "Tendencias".
  // Puedes cambiar estas strings por URLs de red o por rutas de assets
  // usando el prefijo "asset:", por ejemplo: 'asset:assets/images/my.jpg'
  final List<String> posterImages = [
    'https://occ-0-1918-1740.1.nflxso.net/dnm/api/v6/6AYY37jfdO6hpXcMjf9Yu5cnmO0/AAAABWSxlcZRdPAUa4CkkpAJ8lbS06KsxBRST3GCVVUGoOMH6tlnxvkBJxnLX0nJyKsRw-nKfYoNyt1b5BMWaMGo3sb4PCEuryqpAD01.webp?r=9bb',
    'https://occ-0-1918-1740.1.nflxso.net/dnm/api/v6/mAcAr9TxZIVbINe88xb3Teg5_OA/AAAABWLB11I7xTRVz1gngScCwP5G_RQDD6VXq1I5snui01DSwflIOVavNYGUxCDvBvImW5aTsK4SVur4IZ_O0YfCwFFXRoIdsgQQasQ.webp?r=61f',
    'https://occ-0-1918-1740.1.nflxso.net/dnm/api/v6/6AYY37jfdO6hpXcMjf9Yu5cnmO0/AAAABW_beZG00N1WjSF_Un1FFvv6FTiZ5GGdIXRwlVX29JMhMqoaU8SZK64oT8tZxKlvDMVpYVAdf_GiD6zh5NqDRu9mplzNu9Sa8865.webp?r=dc4',
    'https://occ-0-1918-1740.1.nflxso.net/dnm/api/v6/mAcAr9TxZIVbINe88xb3Teg5_OA/AAAABQ85SaCgHhzf4AkBNc5iupj57jFw44S_7EigsLuLZG-4CFiOQRApNqjpjfBqfzKRYvLo4dhIsX9sw0aR_dkA_wXobkdNfNDZzQiroROE5-g0vBIN4ezqFF5ldx8XVLtS-eyJ.webp?r=dda',
    'https://occ-0-1918-1740.1.nflxso.net/dnm/api/v6/mAcAr9TxZIVbINe88xb3Teg5_OA/AAAABXqDod3hQSqf6trbduYtv0fIKeKw5ncJ35kJWjJxiIy8ncW8NYOEM9aYbdxVoiwQIelwgHx1BCq1WP58D6RFN-_CrVeJhWMZnwI.webp?r=394',
    'https://occ-0-1918-1740.1.nflxso.net/dnm/api/v6/mAcAr9TxZIVbINe88xb3Teg5_OA/AAAABYBpmDFAGm8gwxmljQsdx_Xh6GeD_cIQKCViYiF_uJ5ZAJ6wx95NDTmNKs60VkoKMf9Q4gYvgCUoxT5pH7qmGnhOINTKFkVwjmd681CB-6QTGX5k818HmfQUpyCJ90TBt5w7.webp?r=faa',
    'https://occ-0-1918-1740.1.nflxso.net/dnm/api/v6/mAcAr9TxZIVbINe88xb3Teg5_OA/AAAABco97KxYWZahE10uym2OqgIT9RWTpHV8KXSO79euOayiAn1Yad7n81gCTrdo2ewkyFTPO7tlK6rqEAIWjIhYt6qb4H7Gh0O3Uh2beaSYljak0Qzd4PUDj9BVFHn9amnUNTtw.webp?r=f46',
    'https://occ-0-1918-1740.1.nflxso.net/dnm/api/v6/mAcAr9TxZIVbINe88xb3Teg5_OA/AAAABfCqi5z1G5TuicCJVAFJQuOWXIPG7TSbsPhjRT6QSu9Pv-5vFaJreU6ygw0qXrZ83cA72MfJ1n8b0Tolg4hKpNuexMWj_cia4COhGqtcU9DHWTl018FHTz_JV9YB7gxDc3gW.webp?r=58c',
  ];

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTopBar(context),
            _buildHero(context),
            const SizedBox(height: 24),
            _buildTrending(context),
            const SizedBox(height: 24),
            _buildReasons(context),
            const SizedBox(height: 24),
            _buildFAQ(context),
            const SizedBox(height: 24),
            _buildEmailCTA(context),
            const SizedBox(height: 24),
            _buildFooter(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Row(
        children: [
          Text(
            'NETFLIX',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.red[700],
              fontSize: 22,
            ),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red[700]),
            child: const Text('Iniciar sesión'),
          ),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isNarrow = width < 700;

    return Stack(
      children: [
        Container(
          height: isNarrow ? 420 : 520,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/netflix.jpg'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.25),
                BlendMode.darken,
              ),
            ),
          ),
        ),
        Container(
          height: isNarrow ? 420 : 520,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.black.withOpacity(0.55),
                Colors.black.withOpacity(0.9),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        Positioned.fill(
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isNarrow ? 20 : 80),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Películas y series ilimitadas\ny mucho más',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: isNarrow ? 28 : 44,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '¿Quieres ver Netflix ya? Ingresa tu email para crear una cuenta o reiniciar tu membresía de Netflix.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: isNarrow ? 14 : 18,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildEmailRow(isNarrow),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmailRow(bool isNarrow) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: isNarrow ? 600 : 900),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.white24),
              ),
              child: TextField(
                controller: _emailController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Email',
                  hintStyle: TextStyle(color: Colors.white54),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[700],
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Comenzar', style: TextStyle(fontSize: 16)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrending(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Tendencias',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: MediaQuery.of(context).size.width < 700 ? 160 : 260,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final image = index < posterImages.length
                  ? posterImages[index]
                  : posterImages[index % posterImages.length];
              return _buildPosterCard(context, index + 1, imageUrl: image);
            },
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemCount: posterImages.length,
          ),
        ),
      ],
    );
  }

  /// Construye una tarjeta de póster.
  ///
  /// [imageUrl] puede ser:
  /// - una URL de red (ej: https://...)
  /// - una ruta de asset prefijada con "asset:", por ejemplo 'asset:assets/images/p.jpg'
  Widget _buildPosterCard(
    BuildContext context,
    int number, {
    required String imageUrl,
  }) {
    final width = MediaQuery.of(context).size.width;
    // ancho responsivo: en pantallas grandes hacemos pósters más anchos
    final cardWidth = (width < 700)
        ? 120.0
        : (width * 0.14).clamp(140.0, 220.0);
    final cardHeight = cardWidth * 1.5;
    final numberFontSize = (width < 700)
        ? 36.0
        : (width * 0.06).clamp(48.0, 84.0);

    ImageProvider imageProvider;
    if (imageUrl.startsWith('asset:')) {
      imageProvider = AssetImage(imageUrl.replaceFirst('asset:', ''));
    } else {
      imageProvider = NetworkImage(imageUrl);
    }

    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: cardWidth,
          height: cardHeight,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
            boxShadow: [
              BoxShadow(
                color: Colors.black54,
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
        ),
        // Texto con contorno: primero dibujamos stroke (negro), luego relleno (blanco)
        Positioned(
          left: 8,
          bottom: 8,
          child: Stack(
            children: [
              // Stroke
              Text(
                '$number',
                style: TextStyle(
                  fontSize: numberFontSize,
                  fontWeight: FontWeight.bold,
                  foreground: Paint()
                    ..style = PaintingStyle.stroke
                    ..strokeWidth = (numberFontSize / 12).clamp(2.0, 6.0)
                    ..color = Colors.black,
                ),
              ),
              // Fill
              Text(
                '$number',
                style: TextStyle(
                  fontSize: numberFontSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(blurRadius: 6, color: Colors.black45)],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReasons(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        'title': 'Disfruta en tu TV',
        'subtitle':
            'Ve en smart TV, PlayStation, Xbox, Chromecast, Apple TV y más',
        'icon': Icons.tv,
      },
      {
        'title': 'Descarga tus series para verlas offline',
        'subtitle':
            'Guarda tu contenido favorito y siempre tendrás algo para ver.',
        'icon': Icons.download,
      },
      {
        'title': 'Disfruta donde quieras',
        'subtitle':
            'Películas y series ilimitadas en tu teléfono, tablet, laptop y TV.',
        'icon': Icons.devices,
      },
      {
        'title': 'Crea perfiles para niños',
        'subtitle':
            'Los niños vivirán aventuras con sus personajes favoritos en un espacio diseñado para ellos.',
        'icon': Icons.child_care,
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...items.map(
            (it) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _GradientReasonCard(
                title: it['title']!,
                subtitle: it['subtitle']!,
                icon: it['icon'] as IconData,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQ(BuildContext context) {
    final faqs = [
      '¿Qué es Netflix?',
      '¿Cuánto cuesta Netflix?',
      '¿Dónde puedo ver Netflix?',
      '¿Cómo cancelo?',
      '¿Qué puedo ver en Netflix?',
      '¿Es bueno Netflix para los niños?',
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Preguntas frecuentes',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Card(
            color: Colors.grey[850],
            margin: EdgeInsets.zero,
            child: ExpansionPanelList(
              expandedHeaderPadding: EdgeInsets.zero,
              expansionCallback: (panelIndex, isExpanded) =>
                  setState(() => _faqOpen[panelIndex] = !isExpanded),
              children: List.generate(faqs.length, (index) {
                return ExpansionPanel(
                  canTapOnHeader: true,
                  backgroundColor: Colors.grey[850],
                  headerBuilder: (context, isOpen) => ListTile(
                    title: Text(
                      faqs[index],
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ),
                  body: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16.0,
                      vertical: 12,
                    ),
                    child: Text(
                      'Respuesta de ejemplo para "${faqs[index]}". Aquí iría un texto descriptivo o pasos para el usuario.',
                      style: const TextStyle(color: Colors.white60),
                    ),
                  ),
                  isExpanded: _faqOpen[index],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailCTA(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Text(
            '¿Quieres ver Netflix ya? Ingresa tu email para crear una cuenta o reiniciar tu membresía de Netflix.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          _buildEmailRow(MediaQuery.of(context).size.width < 700),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final cols = [
      [
        'Preguntas frecuentes',
        'Cuenta',
        'Relaciones con inversionistas',
        'Canjear tarjetas de regalo',
        'Formas de ver',
        'Privacidad',
      ],
      [
        'Centro de ayuda',
        'Prensa',
        'Empleo',
        'Comprar tarjetas de regalo',
        'Términos de uso',
        'Preferencias de cookies',
      ],
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Wrap(
            spacing: 40,
            runSpacing: 12,
            children: cols.map((col) {
              return SizedBox(
                width: 220,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: col
                      .map(
                        (link) => TextButton(
                          onPressed: () {},
                          child: Text(
                            link,
                            style: const TextStyle(color: Colors.white70),
                          ),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            alignment: Alignment.centerLeft,
                          ),
                        ),
                      )
                      .toList(),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              DropdownButton<String>(
                value: 'Español',
                dropdownColor: Colors.grey[900],
                items: const [
                  DropdownMenuItem(value: 'Español', child: Text('Español')),
                ],
                onChanged: (_) {},
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Netflix Perú', style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(
            'Esta página está protegida por Google reCAPTCHA para comprobar que no eres un robot. Más info.',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _GradientReasonCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _GradientReasonCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          colors: [Colors.deepPurple.shade900, Colors.black87],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(subtitle, style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.pinkAccent,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
