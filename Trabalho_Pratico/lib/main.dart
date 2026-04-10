import 'package:flutter/material.dart';

void main() => runApp(const ExploreMundoApp());

class ExploreMundoApp extends StatelessWidget {
  const ExploreMundoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explore Mundo',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ExploreMundoHome(),
    );
  }
}

class ExploreMundoHome extends StatelessWidget {
  const ExploreMundoHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color color = Theme.of(context).primaryColor;

    // 1. REQUISITO: Pesquisa Rápida
    Widget searchBar = Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Pesquise destinos, pacotes...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          filled: true,
          fillColor: Colors.grey[100],
        ),
      ),
    );

    // 2. REQUISITO: Banner de Destaque usando imagem online
    Widget bannerSection = Image.network(
      'https://images.unsplash.com/photo-1559128010-7c1ad6e1b6a5?q=80&w=2073&auto=format&fit=crop',
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        height: 240, 
        color: Colors.grey, 
        child: const Center(child: Text('Erro ao carregar imagem'))
      ),
    );

    // 3. Seção de Título Adaptada para um Destino da Explore Mundo (Fernando de Noronha)
    Widget titleSection = Container(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: const Text(
                    'Fernando de Noronha',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
                Text(
                  'Pernambuco, Brasil',
                  style: TextStyle(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.star,
            color: Colors.red[500],
          ),
          const Text('4.9'), 
        ],
      ),
    );

    Column buildButtonColumn(Color color, IconData icon, String label) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          Container(
            margin: const EdgeInsets.only(top: 8),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: color,
              ),
            ),
          ),
        ],
      );
    }

    // Seção de Botões (adaptados para a Agência)
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        buildButtonColumn(color, Icons.call, 'CONTATO'),
        buildButtonColumn(color, Icons.event_available, 'RESERVAR'),
        buildButtonColumn(color, Icons.share, 'COMPARTILHAR'),
      ],
    );

    // Seção de Texto adaptada
    Widget textSection = Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'Descubra o paraíso na terra em Fernando de Noronha. '
        'Com praias de águas cristalinas, vida marinha exuberante '
        'e paisagens de tirar o fôlego, é o destino perfeito '
        'para quem busca relaxamento ou aventura. A Explore Mundo '
        'oferece pacotes exclusivos para a sua viagem dos sonhos.',
        softWrap: true,
        textAlign: TextAlign.justify,
      ),
    );

    return Scaffold(
      // 4. REQUISITO: Barra de Navegação (AppBar)
      appBar: AppBar(
        title: const Text('Explore Mundo'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                'Menu Navegação',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.flight),
              title: const Text('Destinos'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.card_travel),
              title: const Text('Pacotes de Viagem'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.contact_mail),
              title: const Text('Contato'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('Sobre Nós'),
              onTap: () {},
            ),
          ],
        ),
      ),
      // Módulo 9 manda substituir Column por ListView aqui
      body: ListView(
        children: [
          searchBar,
          bannerSection,
          titleSection,
          buttonSection,
          textSection,
        ],
      ),
    );
  }
}
