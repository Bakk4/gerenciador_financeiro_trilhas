import 'movimentacao.dart';

class GerenciadorFinanceiro {
  final List<Movimentacao> _movimentacoes = [];

  int _proximoId = 1;

  List<Movimentacao> get movimentacoes {
    return List.unmodifiable(_movimentacoes);
  }

  void adicionarMovimentacao({
    required String descricao,
    required double valor,
    required TipoMovimentacao tipo,
    required String categoria,
  }) {
    if (descricao.trim().isEmpty) {
      throw ArgumentError(
        'A descrição não pode ficar vazia.',
      );
    }

    if (categoria.trim().isEmpty) {
      throw ArgumentError(
        'A categoria não pode ficar vazia.',
      );
    }

    if (valor <= 0 || !valor.isFinite) {
      throw ArgumentError(
        'O valor deve ser positivo e válido.',
      );
    }

    Movimentacao novaMovimentacao = Movimentacao(
      id: _proximoId,
      descricao: descricao.trim(),
      valor: valor,
      tipo: tipo,
      categoria: categoria.trim(),
    );

    _movimentacoes.add(
      novaMovimentacao,
    );

    _proximoId++;
  }

  bool removerMovimentacao(int id) {
    int quantidadeAnterior =
        _movimentacoes.length;

    _movimentacoes.removeWhere(
      (movimentacao) =>
          movimentacao.id == id,
    );

    return _movimentacoes.length <
        quantidadeAnterior;
  }

  List<Movimentacao> filtrarPorTipo(
    TipoMovimentacao tipo,
  ) {
    return _movimentacoes
        .where(
          (movimentacao) =>
              movimentacao.tipo == tipo,
        )
        .toList();
  }

  List<Movimentacao> filtrarPorCategoria(
    String categoria,
  ) {
    return _movimentacoes
        .where(
          (movimentacao) =>
              movimentacao.categoria
                  .toLowerCase() ==
              categoria
                  .trim()
                  .toLowerCase(),
        )
        .toList();
  }

  double get totalReceitas {
    return _movimentacoes
        .where(
          (movimentacao) =>
              movimentacao.tipo ==
              TipoMovimentacao.receita,
        )
        .fold(
          0.0,
          (total, movimentacao) =>
              total + movimentacao.valor,
        );
  }

  double get totalDespesas {
    return _movimentacoes
        .where(
          (movimentacao) =>
              movimentacao.tipo ==
              TipoMovimentacao.despesa,
        )
        .fold(
          0.0,
          (total, movimentacao) =>
              total + movimentacao.valor,
        );
  }

  double get saldo {
    return totalReceitas -
        totalDespesas;
  }

  Map<String, double>
      get despesasPorCategoria {
    Map<String, double> resumo = {};

    for (Movimentacao movimentacao
        in _movimentacoes) {
      if (movimentacao.tipo ==
          TipoMovimentacao.despesa) {
        resumo[movimentacao.categoria] =
            (resumo[
                        movimentacao
                            .categoria] ??
                    0.0) +
                movimentacao.valor;
      }
    }

    return resumo;
  }

  Future<void> carregarResumo() async {
    print('');
    print('Carregando resumo financeiro...');

    await Future.delayed(
      const Duration(seconds: 2),
    );

    print('');
    print('========================================');
    print('          RESUMO FINANCEIRO             ');
    print('========================================');

    print('');
    print(
      'Total de receitas: '
      '${formatarReal(totalReceitas)}',
    );

    print(
      'Total de despesas: '
      '${formatarReal(totalDespesas)}',
    );

    print(
      'Saldo disponível: '
      '${formatarReal(saldo)}',
    );

    print('');
    print('Despesas por categoria:');

    Map<String, double> categorias =
        despesasPorCategoria;

    if (categorias.isEmpty) {
      print(
        'Nenhuma despesa cadastrada.',
      );
    } else {
      categorias.forEach(
        (categoria, valor) {
          print(
            '- $categoria: '
            '${formatarReal(valor)}',
          );
        },
      );
    }
  }
}