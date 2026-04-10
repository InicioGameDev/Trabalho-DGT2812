import 'package:flutter/material.dart';

// Ponto de entrada do aplicativo
void main() => runApp(const ExploreMundoApp());

class ExploreMundoApp extends StatelessWidget {
  const ExploreMundoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explore Mundo',
      // Remove a etiqueta de debug no canto superior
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
    // Cor principal para os ícones e detalhes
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

    // 2. REQUISITO: Banner de Destaque
    // Ao invés de uma imagem local, utilizei o Image.network para facilidade
    // Mas você pode colocar 'images/lake.jpg' usando Image.asset conforme o roteiro
    Widget bannerSection = Image.network(
      'https://images.unsplash.com/photo-1510414842594-a61c69b5ae57?q=80&w=2070&auto=format&fit=crop',
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
    );

    // 3. Seção de Título Adaptada para um Destino de Viagem (Fernando de Noronha)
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
          const Text('4.9'), // Avaliação adaptada
        ],
      ),
    );

    // Método auxiliar (do passo 6 da aula) para gerar os botões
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

    // Seção de Botões (adaptados)
    Widget buttonSection = Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        buildButtonColumn(color, Icons.call, 'CONTATO'),
        buildButtonColumn(color, Icons.event_available, 'RESERVAR'),
        buildButtonColumn(color, Icons.share, 'COMPARTILHAR'),
      ],
    );

    // Seção de Texto (adaptada para agência Explore Mundo)
    Widget textSection = Container(
      padding: const EdgeInsets.all(32),
      child: const Text(
        'Descubra o paraíso na terra em Fernando de Noronha. '
        'Com praias de águas cristalinas, vida marinha exuberante '
        'e paisagens de tirar o fôlego, é o destino perfeito '
        'para quem busca relaxamento ou aventura. A agência Explore Mundo '
        'oferece pacotes exclusivos e informações detalhadas para você aproveitar ao máximo sua viagem!',
        softWrap: true,
        textAlign: TextAlign.justify,
      ),
    );

    return Scaffold(
      // 4. REQUISITO: Barra de Navegação (AppBar)
      appBar: AppBar(
        title: const Text('Explore Mundo'),
      ),
      // Complemento à barra de navegação: Menu Drawer Lateral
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
      // 5. Organizando em ListView conforme Aula 9 para rolagem em dispositivos menores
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
