# Trabalho Prático - Desenvolvimento de App Flutter: Explore Mundo

**Autor:** Carlos Henrique ferreira
**Data:** 10 de Abril de 2026

## 1. Contextualização
Este projeto foi desenvolvido como entrega final do módulo prático de aplicativos, contendo os conhecimentos apresentados nas microatividades e o desafio final. Trabalhamos na confecção do aplicativo da agência **"Explore Mundo"**, que possui o objetivo de facilitar a pesquisa e a reserva de pacotes de viagem e explorar destinos desejados.

## 2. Conteúdo do Repositório

O repositório está subdividido em pastas correspondentes às entregas passo-a-passo e a formatação final:

- **Microatividade_2:** Estruturas base de `MaterialApp`, `Scaffold` e `AppBar`.
- **Microatividade_3:** Organização de layouts com composições utilizando `Row` e `Column`.
- **Microatividade_4:** Renderização de listas verticalizadas com interatividade básica utilizando widget `ListView`.
- **Microatividade_5:** Sobreposição de Widgets (ex: visual ou efeitos) usando o `Stack`.
- **Trabalho_Pratico:** A versão final do aplicativo "Explore Mundo". Adaptação completa do layout padrão englobando tudo que as microatividades abordaram.

## 3. Características Desenvolvidas no App (Explore Mundo)

Atendendo a demanda do objetivo da Agência Explore Mundo, nosso código-solução possui os seguintes elementos integrados ao `ListView`:

1. **Barra de Navegação (`AppBar` + `Drawer`)**: Composto pelo menu lateral oferecendo fácil acesso nas divisórias do site como "Destinos", "Pacotes", "Contato" e "Sobre Nós".
2. **Pesquisa Rápida (`TextField`)**: Alocada no topo para viabilizar consultas diretas, proporcionando agilidade em reservas.
3. **Banner de Destaque (`Image.network`)**: Foto principal cobrindo toda a largura horizontal visando criar um primeiro impacto e reter o interesse visual no ambiente (usamos o destino "Fernando de Noronha" como isca visual atraente).
4. **Seção de Título e Interações (Row/Columns)**: Layout customizado para identificar o nome e localização do destino, apresentar as estrelas da agência (reviews) e dispor botões diretos de ação (`Contato`, `Reservar`, `Compartilhar`).

## 4. Como Executar os Projetos
Para cada uma das pastas do repositório, caso queira visualizá-las individualmente no Flutter SDK:
1. Certifique-se de que o **Flutter SDK** está corretamente instalado na variável PATH.
2. Com o prompt, navegue até a pasta desejada (ex: `cd Trabalho_Pratico`).
3. Rode `flutter create .` (para que o Flutter construa os arquivos nativos de Android, iOS e Web baseando-se no `lib/main.dart` disponibilizado).
4. Rode `flutter run` com um Simulador Android (ex: Genymotion / AVD) ou utilizando o Google Chrome para testar a renderização visual do aplicativo.
