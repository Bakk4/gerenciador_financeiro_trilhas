enum TipoMovimentacao {
  receita,
  despesa,
}

class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final TipoMovimentacao tipo;
  final String categoria;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });

  String get tipoTexto {
    if (tipo == TipoMovimentacao.receita) {
      return 'Receita';
    }

    return 'Despesa';
  }

  @override
  String toString() {
    return '''
ID: $id
Descrição: $descricao
Tipo: $tipoTexto
Categoria: $categoria
Valor: ${formatarReal(valor)}
''';
  }
}

String formatarReal(double valor) {
  String valorFormatado = valor.toStringAsFixed(2);

  valorFormatado = valorFormatado.replaceAll('.', ',');

  return 'R\$ $valorFormatado';
}