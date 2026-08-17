import 'package:flutter/material.dart';

void main() {
  runApp(const EstoqueSapatosApp());
}

// ============================================================
// MODELO DE FILTRO
// ============================================================

class FiltroModel {
  String categoria;
  String tamanho;
  String status;

  // Parâmetros nomeados
  FiltroModel({
    required this.categoria,
    required this.tamanho,
    required this.status,
  });

  @override
  String toString() {
    return 'FiltroModel('
        'categoria: $categoria, '
        'tamanho: $tamanho, '
        'status: $status'
        ')';
  }
}

// ============================================================
// MODELO DO SAPATO
// ============================================================

class Sapato {
  final String nome;
  final String categoria;
  final String tamanho;
  final String status;
  final double preco;
  final int estoque;
  final IconData icone;

  const Sapato({
    required this.nome,
    required this.categoria,
    required this.tamanho,
    required this.status,
    required this.preco,
    required this.estoque,
    required this.icone,
  });
}

// ============================================================
// APLICAÇÃO
// ============================================================

class EstoqueSapatosApp extends StatelessWidget {
  const EstoqueSapatosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StockShoes',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5B3CC4),
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      ),
      home: const HomePage(),
    );
  }
}

// ============================================================
// TELA PRINCIPAL
// ============================================================

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // ==========================================================
  // FILTRO ATUAL
  // ==========================================================

  FiltroModel filtroAtual = FiltroModel(
    categoria: 'Todos',
    tamanho: 'Todos',
    status: 'Todos',
  );

  // ==========================================================
  // LISTA DE PRODUTOS
  // ==========================================================

  final List<Sapato> sapatos = const [

    Sapato(
      nome: 'Nike Air Max',
      categoria: 'Tênis',
      tamanho: '40',
      status: 'Disponível',
      preco: 599.90,
      estoque: 15,
      icone: Icons.directions_run,
    ),

    Sapato(
      nome: 'Adidas Ultraboost',
      categoria: 'Tênis',
      tamanho: '41',
      status: 'Baixo estoque',
      preco: 749.90,
      estoque: 3,
      icone: Icons.directions_run,
    ),

    Sapato(
      nome: 'Sapato Social Classic',
      categoria: 'Social',
      tamanho: '42',
      status: 'Disponível',
      preco: 399.90,
      estoque: 8,
      icone: Icons.business_center,
    ),

    Sapato(
      nome: 'Bota Adventure',
      categoria: 'Bota',
      tamanho: '40',
      status: 'Esgotado',
      preco: 499.90,
      estoque: 0,
      icone: Icons.hiking,
    ),

    Sapato(
      nome: 'Sandália Comfort',
      categoria: 'Sandália',
      tamanho: '38',
      status: 'Disponível',
      preco: 199.90,
      estoque: 20,
      icone: Icons.accessibility_new,
    ),

    Sapato(
      nome: 'Nike Revolution',
      categoria: 'Tênis',
      tamanho: '39',
      status: 'Baixo estoque',
      preco: 349.90,
      estoque: 4,
      icone: Icons.directions_run,
    ),

    Sapato(
      nome: 'Oxford Premium',
      categoria: 'Social',
      tamanho: '41',
      status: 'Disponível',
      preco: 459.90,
      estoque: 7,
      icone: Icons.business_center,
    ),

    Sapato(
      nome: 'Bota Mountain',
      categoria: 'Bota',
      tamanho: '42',
      status: 'Disponível',
      preco: 549.90,
      estoque: 6,
      icone: Icons.hiking,
    ),

    Sapato(
      nome: 'Tênis Casual Street',
      categoria: 'Tênis',
      tamanho: '38',
      status: 'Disponível',
      preco: 289.90,
      estoque: 12,
      icone: Icons.directions_run,
    ),

    Sapato(
      nome: 'Sandália Elegance',
      categoria: 'Sandália',
      tamanho: '39',
      status: 'Esgotado',
      preco: 229.90,
      estoque: 0,
      icone: Icons.accessibility_new,
    ),
  ];

  // ==========================================================
  // PRODUTOS FILTRADOS
  // ==========================================================

  List<Sapato> get sapatosFiltrados {

    return sapatos.where((sapato) {

      // Filtro de categoria
      final bool categoriaOK =
          filtroAtual.categoria == 'Todos' ||
          sapato.categoria == filtroAtual.categoria;

      // Filtro de tamanho
      final bool tamanhoOK =
          filtroAtual.tamanho == 'Todos' ||
          sapato.tamanho == filtroAtual.tamanho;

      // Filtro de status
      final bool statusOK =
          filtroAtual.status == 'Todos' ||
          sapato.status == filtroAtual.status;

      return categoriaOK && tamanhoOK && statusOK;

    }).toList();
  }

  // ==========================================================
  // ABRIR TELA DE FILTROS
  // ==========================================================

  Future<void> abrirFiltros() async {

    // ========================================================
    // CRIA O OBJETO FILTROMODEL
    // ========================================================

    final FiltroModel filtro = filtroAtual;

    // ========================================================
    // NAVIGATOR.PUSH + AWAIT
    // ========================================================

    final bool? resultado = await Navigator.push<bool>(
      context,

      MaterialPageRoute(
        builder: (context) => const FiltroPage(),

        // ====================================================
        // ENVIO DO OBJETO PARA A OUTRA TELA
        // ====================================================

        settings: RouteSettings(
          arguments: filtro,
        ),
      ),
    );

    // Segurança
    if (!mounted) return;

    // ========================================================
    // FILTROS APLICADOS
    // ========================================================

    if (resultado == true) {

      // Como o objeto foi alterado na tela de filtros,
      // agora atualizamos a tela principal.

      setState(() {});

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${sapatosFiltrados.length} produto(s) encontrado(s).',
          ),
          backgroundColor: Colors.green,
        ),
      );
    }

    // ========================================================
    // FILTROS CANCELADOS
    // ========================================================

    else if (resultado == false) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Filtros cancelados.',
          ),
        ),
      );
    }

    // ========================================================
    // NULL = BOTÃO VOLTAR
    // ========================================================

    else {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Tela fechada sem aplicar os filtros.',
          ),
        ),
      );
    }
  }

  // ==========================================================
  // LIMPAR FILTROS
  // ==========================================================

  void limparFiltros() {

    setState(() {

      filtroAtual = FiltroModel(
        categoria: 'Todos',
        tamanho: 'Todos',
        status: 'Todos',
      );

    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Filtros removidos.',
        ),
      ),
    );
  }

  // ==========================================================
  // INTERFACE
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    final produtos = sapatosFiltrados;

    return Scaffold(

      // ======================================================
      // APP BAR
      // ======================================================

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              'StockShoes',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              'Controle inteligente de estoque',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),

        actions: [

          IconButton(
            onPressed: () {},

            icon: const Icon(
              Icons.notifications_none,
            ),
          ),

          const SizedBox(
            width: 8,
          ),
        ],
      ),

      // ======================================================
      // BODY
      // ======================================================

      body: ListView(

        padding: const EdgeInsets.fromLTRB(
          20,
          10,
          20,
          30,
        ),

        children: [

          // ===================================================
          // BANNER
          // ===================================================

          Container(

            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(

              gradient: const LinearGradient(
                colors: [
                  Color(0xFF5B3CC4),
                  Color(0xFF8064E8),
                ],
              ),

              borderRadius:
                  BorderRadius.circular(24),

              boxShadow: [

                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 7),
                ),
              ],
            ),

            child: Row(

              children: [

                Container(

                  width: 60,
                  height: 60,

                  decoration: BoxDecoration(
                    color:
                        Colors.white.withOpacity(0.18),
                    borderRadius:
                        BorderRadius.circular(18),
                  ),

                  child: const Icon(
                    Icons.shopping_bag,
                    color: Colors.white,
                    size: 32,
                  ),
                ),

                const SizedBox(
                  width: 16,
                ),

                const Expanded(

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Text(
                        'Bem-vindo! 👋',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),

                      SizedBox(
                        height: 4,
                      ),

                      Text(
                        'Controle seu estoque',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(
                        height: 4,
                      ),

                      Text(
                        'Encontre rapidamente seus produtos.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(
            height: 25,
          ),

          // ===================================================
          // RESUMO
          // ===================================================

          const Text(
            'Resumo do estoque',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 15,
          ),

          Row(

            children: [

              Expanded(
                child: _infoCard(
                  titulo: 'Produtos',
                  valor: '${sapatos.length}',
                  icone: Icons.inventory_2,
                  cor: Colors.blue,
                ),
              ),

              const SizedBox(
                width: 10,
              ),

              Expanded(
                child: _infoCard(
                  titulo: 'Disponíveis',
                  valor: '5',
                  icone: Icons.check_circle,
                  cor: Colors.green,
                ),
              ),

              const SizedBox(
                width: 10,
              ),

              Expanded(
                child: _infoCard(
                  titulo: 'Atenção',
                  valor: '2',
                  icone: Icons.warning,
                  cor: Colors.orange,
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 28,
          ),

          // ===================================================
          // TÍTULO + BOTÃO FILTRO
          // ===================================================

          Row(

            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

            children: [

              const Text(
                'Produtos',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              ElevatedButton.icon(

                onPressed: abrirFiltros,

                icon: const Icon(
                  Icons.filter_alt,
                  size: 18,
                ),

                label: const Text(
                  'Filtros',
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 12,
          ),

          // ===================================================
          // FILTROS ATIVOS
          // ===================================================

          if (filtroAtual.categoria != 'Todos' ||
              filtroAtual.tamanho != 'Todos' ||
              filtroAtual.status != 'Todos')

            Container(

              margin: const EdgeInsets.only(
                bottom: 15,
              ),

              padding: const EdgeInsets.all(14),

              decoration: BoxDecoration(
                color: const Color(0xFFEDE9FE),
                borderRadius:
                    BorderRadius.circular(15),
              ),

              child: Row(

                children: [

                  const Icon(
                    Icons.filter_alt,
                    color: Color(0xFF5B3CC4),
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  Expanded(

                    child: Text(
                      'Categoria: ${filtroAtual.categoria}\n'
                      'Tamanho: ${filtroAtual.tamanho}\n'
                      'Status: ${filtroAtual.status}',

                      style: const TextStyle(
                        color: Color(0xFF5B3CC4),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  IconButton(

                    onPressed: limparFiltros,

                    icon: const Icon(
                      Icons.close,
                    ),
                  ),
                ],
              ),
            ),

          // ===================================================
          // RESULTADO DA BUSCA
          // ===================================================

          Text(
            '${produtos.length} produto(s) encontrado(s)',

            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

          const SizedBox(
            height: 12,
          ),

          // ===================================================
          // PRODUTOS
          // ===================================================

          if (produtos.isEmpty)

            Container(

              padding:
                  const EdgeInsets.all(40),

              child: const Column(

                children: [

                  Icon(
                    Icons.search_off,
                    size: 65,
                    color: Colors.grey,
                  ),

                  SizedBox(
                    height: 15,
                  ),

                  Text(
                    'Nenhum produto encontrado.',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(
                    height: 6,
                  ),

                  Text(
                    'Tente alterar os filtros.',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )

          else

            ...produtos.map(
              (sapato) => _produtoCard(sapato),
            ),
        ],
      ),
    );
  }

  // ==========================================================
  // CARD DE RESUMO
  // ==========================================================

  Widget _infoCard({
    required String titulo,
    required String valor,
    required IconData icone,
    required Color cor,
  }) {

    return Container(

      padding:
          const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(18),

        boxShadow: [

          BoxShadow(
            color:
                Colors.black.withOpacity(0.04),

            blurRadius: 10,
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Icon(
            icone,
            color: cor,
            size: 25,
          ),

          const SizedBox(
            height: 8,
          ),

          Text(
            valor,
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: cor,
            ),
          ),

          Text(
            titulo,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // CARD DO PRODUTO
  // ==========================================================

  Widget _produtoCard(Sapato sapato) {

    Color statusCor;

    if (sapato.status == 'Disponível') {
      statusCor = Colors.green;
    } else if (sapato.status == 'Baixo estoque') {
      statusCor = Colors.orange;
    } else {
      statusCor = Colors.red;
    }

    return Container(

      margin:
          const EdgeInsets.only(bottom: 14),

      padding:
          const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
            BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(
            color:
                Colors.black.withOpacity(0.04),

            blurRadius: 10,

            offset:
                const Offset(0, 4),
          ),
        ],
      ),

      child: Row(

        children: [

          Container(

            width: 65,
            height: 65,

            decoration: BoxDecoration(

              color:
                  const Color(0xFFF0EDFF),

              borderRadius:
                  BorderRadius.circular(16),
            ),

            child: Icon(
              sapato.icone,

              size: 32,

              color:
                  const Color(0xFF5B3CC4),
            ),
          ),

          const SizedBox(
            width: 14,
          ),

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  sapato.nome,

                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 5,
                ),

                Text(
                  '${sapato.categoria} • '
                  'Tamanho ${sapato.tamanho}',

                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                Row(

                  children: [

                    Container(

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),

                      decoration: BoxDecoration(

                        color:
                            statusCor.withOpacity(0.1),

                        borderRadius:
                            BorderRadius.circular(8),
                      ),

                      child: Text(
                        sapato.status,

                        style: TextStyle(
                          color: statusCor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(
                      width: 8,
                    ),

                    Text(
                      '${sapato.estoque} unidades',

                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(
            width: 8,
          ),

          Text(
            'R\$ ${sapato.preco.toStringAsFixed(2).replaceAll('.', ',')}',

            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// TELA DE FILTROS
// ============================================================

class FiltroPage extends StatefulWidget {
  const FiltroPage({super.key});

  @override
  State<FiltroPage> createState() => _FiltroPageState();
}

class _FiltroPageState extends State<FiltroPage> {

  String categoriaSelecionada = 'Todos';

  String tamanhoSelecionado = 'Todos';

  String statusSelecionado = 'Todos';

  FiltroModel? filtroRecebido;

  // ==========================================================
  // RECEBER FILTROMODEL
  // ==========================================================

  @override
  void didChangeDependencies() {

    super.didChangeDependencies();

    final Object? argumentos =
        ModalRoute.of(context)?.settings.arguments;

    // ========================================================
    // VERIFICAR SE RECEBEU FILTROMODEL
    // ========================================================

    if (argumentos is FiltroModel) {

      filtroRecebido = argumentos;

      categoriaSelecionada =
          argumentos.categoria;

      tamanhoSelecionado =
          argumentos.tamanho;

      statusSelecionado =
          argumentos.status;
    }
  }

  // ==========================================================
  // APLICAR FILTROS
  // ==========================================================

  void aplicarFiltros() {

    // ========================================================
    // VERIFICAR OBJETO
    // ========================================================

    if (filtroRecebido == null) {

      Navigator.pop(
        context,
        false,
      );

      return;
    }

    // ========================================================
    // ALTERAR O OBJETO RECEBIDO
    // ========================================================

    filtroRecebido!.categoria =
        categoriaSelecionada;

    filtroRecebido!.tamanho =
        tamanhoSelecionado;

    filtroRecebido!.status =
        statusSelecionado;

    // ========================================================
    // MOSTRAR NO CONSOLE
    // ========================================================

    print('====================================');
    print('FILTRO APLICADO');
    print('====================================');
    print(filtroRecebido);
    print('====================================');

    // ========================================================
    // RETORNAR TRUE
    // ========================================================

    Navigator.pop(
      context,
      true,
    );
  }

  // ==========================================================
  // CANCELAR
  // ==========================================================

  void cancelar() {

    Navigator.pop(
      context,
      false,
    );
  }

  // ==========================================================
  // INTERFACE
  // ==========================================================

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          'Filtros do estoque',
        ),

        centerTitle: true,
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.stretch,

          children: [

            // =================================================
            // CABEÇALHO
            // =================================================

            Container(

              padding:
                  const EdgeInsets.all(22),

              decoration: BoxDecoration(

                color:
                    const Color(0xFFEDE9FE),

                borderRadius:
                    BorderRadius.circular(22),
              ),

              child: const Column(

                children: [

                  Icon(
                    Icons.filter_alt,
                    size: 50,
                    color: Color(0xFF5B3CC4),
                  ),

                  SizedBox(
                    height: 12,
                  ),

                  Text(
                    'Filtrar produtos',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF35227A),
                    ),
                  ),

                  SizedBox(
                    height: 6,
                  ),

                  Text(
                    'Escolha os critérios para '
                    'filtrar seu estoque.',

                    textAlign:
                        TextAlign.center,

                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =================================================
            // CATEGORIA
            // =================================================

            const Text(
              'Categoria',

              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            DropdownButtonFormField<String>(

              value:
                  categoriaSelecionada,

              decoration:
                  const InputDecoration(

                border:
                    OutlineInputBorder(),

                prefixIcon:
                    Icon(Icons.category),

                labelText:
                    'Selecione uma categoria',
              ),

              items: const [

                DropdownMenuItem(
                  value: 'Todos',
                  child:
                      Text('Todas'),
                ),

                DropdownMenuItem(
                  value: 'Tênis',
                  child:
                      Text('Tênis'),
                ),

                DropdownMenuItem(
                  value: 'Social',
                  child:
                      Text('Social'),
                ),

                DropdownMenuItem(
                  value: 'Sandália',
                  child:
                      Text('Sandália'),
                ),

                DropdownMenuItem(
                  value: 'Bota',
                  child:
                      Text('Bota'),
                ),
              ],

              onChanged: (valor) {

                setState(() {

                  categoriaSelecionada =
                      valor ?? 'Todos';

                });
              },
            ),

            const SizedBox(
              height: 22,
            ),

            // =================================================
            // TAMANHO
            // =================================================

            const Text(
              'Tamanho',

              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            DropdownButtonFormField<String>(

              value:
                  tamanhoSelecionado,

              decoration:
                  const InputDecoration(

                border:
                    OutlineInputBorder(),

                prefixIcon:
                    Icon(Icons.straighten),

                labelText:
                    'Selecione um tamanho',
              ),

              items: const [

                DropdownMenuItem(
                  value: 'Todos',
                  child:
                      Text('Todos'),
                ),

                DropdownMenuItem(
                  value: '38',
                  child:
                      Text('38'),
                ),

                DropdownMenuItem(
                  value: '39',
                  child:
                      Text('39'),
                ),

                DropdownMenuItem(
                  value: '40',
                  child:
                      Text('40'),
                ),

                DropdownMenuItem(
                  value: '41',
                  child:
                      Text('41'),
                ),

                DropdownMenuItem(
                  value: '42',
                  child:
                      Text('42'),
                ),
              ],

              onChanged: (valor) {

                setState(() {

                  tamanhoSelecionado =
                      valor ?? 'Todos';

                });
              },
            ),

            const SizedBox(
              height: 22,
            ),

            // =================================================
            // STATUS
            // =================================================

            const Text(
              'Status do estoque',

              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            DropdownButtonFormField<String>(

              value:
                  statusSelecionado,

              decoration:
                  const InputDecoration(

                border:
                    OutlineInputBorder(),

                prefixIcon:
                    Icon(Icons.inventory),

                labelText:
                    'Selecione o status',
              ),

              items: const [

                DropdownMenuItem(
                  value: 'Todos',
                  child:
                      Text('Todos'),
                ),

                DropdownMenuItem(
                  value: 'Disponível',
                  child:
                      Text('Disponível'),
                ),

                DropdownMenuItem(
                  value: 'Baixo estoque',
                  child:
                      Text('Baixo estoque'),
                ),

                DropdownMenuItem(
                  value: 'Esgotado',
                  child:
                      Text('Esgotado'),
                ),
              ],

              onChanged: (valor) {

                setState(() {

                  statusSelecionado =
                      valor ?? 'Todos';

                });
              },
            ),

            const SizedBox(
              height: 30,
            ),

            // =================================================
            // RESUMO
            // =================================================

            Container(

              padding:
                  const EdgeInsets.all(16),

              decoration:
                  BoxDecoration(

                color:
                    Colors.grey.shade100,

                borderRadius:
                    BorderRadius.circular(15),
              ),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const Text(
                    'Resumo dos filtros',

                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  Text(
                    'Categoria: '
                    '$categoriaSelecionada',
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Tamanho: '
                    '$tamanhoSelecionado',
                  ),

                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    'Status: '
                    '$statusSelecionado',
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =================================================
            // APLICAR
            // =================================================

            SizedBox(

              height: 55,

              child:
                  ElevatedButton.icon(

                onPressed:
                    aplicarFiltros,

                icon:
                    const Icon(
                      Icons.check_circle,
                    ),

                label:
                    const Text(
                      'Aplicar filtros',

                      style:
                          TextStyle(
                        fontSize: 16,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
              ),
            ),

            const SizedBox(
              height: 12,
            ),

            // =================================================
            // CANCELAR
            // =================================================

            SizedBox(

              height: 55,

              child:
                  OutlinedButton.icon(

                onPressed:
                    cancelar,

                icon:
                    const Icon(
                      Icons.close,
                    ),

                label:
                    const Text(
                      'Cancelar',

                      style:
                          TextStyle(
                        fontSize: 16,
                      ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}