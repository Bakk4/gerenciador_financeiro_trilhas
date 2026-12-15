import 'dart:io';

import 'package:gerenciador_financeiro/gerenciador_financeiro.dart';
import 'package:gerenciador_financeiro/movimentacao.dart';

Future<void> main() async {
  GerenciadorFinanceiro gerenciador =
      GerenciadorFinanceiro();

  bool executando = true;

  print('');
  print('========================================');
  print('        MEU GERENCIADOR FINANCEIRO      ');
  print('========================================');
  print('');
  print(
    'Controle suas receitas, despesas '
    'e acompanhe seu saldo.',
  );

  while (executando) {
    try {
      mostrarMenu();

      String opcao =
          stdin.readLineSync()?.trim() ??
              '';

      switch (opcao) {
        case '1':
          cadastrarMovimentacao(
            gerenciador,
          );
          break;

        case '2':
          listarMovimentacoes(
            gerenciador.movimentacoes,
          );
          break;

        case '3':
          filtrarMovimentacoes(
            gerenciador,
          );
          break;

        case '4':
          removerMovimentacao(
            gerenciador,
          );
          break;

        case '5':
          await gerenciador
              .carregarResumo();
          break;

        case '6':
          executando = false;

          print('');
          print(
            'Gerenciador encerrado.',
          );

          print(
            'Até a próxima!',
          );
          break;

        default:
          print('');
          print(
            'Opção inválida. '
            'Escolha uma opção de 1 a 6.',
          );
      }
    } catch (erro) {
      print('');
      print(
        'Ocorreu um erro: $erro',
      );
    }
  }
}

void mostrarMenu() {
  print('');
  print('========================================');
  print('                  MENU                  ');
  print('========================================');

  print('');
  print('1 - Cadastrar movimentação');
  print('2 - Consultar movimentações');
  print('3 - Filtrar movimentações');
  print('4 - Remover movimentação');
  print('5 - Consultar resumo financeiro');
  print('6 - Sair');

  print('');

  stdout.write(
    'Escolha uma opção: ',
  );
}

void cadastrarMovimentacao(
  GerenciadorFinanceiro gerenciador,
) {
  print('');
  print('========================================');
  print('       CADASTRAR MOVIMENTAÇÃO           ');
  print('========================================');
  print('');

  String descricao =
      lerTextoObrigatorio(
    'Descrição: ',
  );

  double valor =
      lerValorPositivo();

  TipoMovimentacao tipo =
      lerTipoMovimentacao();

  String categoria =
      lerTextoObrigatorio(
    'Categoria: ',
  );

  try {
    gerenciador.adicionarMovimentacao(
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );

    print('');
    print(
      'Movimentação cadastrada com sucesso!',
    );
  } catch (erro) {
    print('');
    print(
      'Não foi possível cadastrar: $erro',
    );
  }
}

String lerTextoObrigatorio(
  String mensagem,
) {
  while (true) {
    stdout.write(mensagem);

    String texto =
        stdin.readLineSync()?.trim() ??
            '';

    if (texto.isNotEmpty) {
      return texto;
    }

    print(
      'Este campo não pode ficar vazio.',
    );
  }
}

double lerValorPositivo() {
  while (true) {
    stdout.write(
      'Valor: R\$ ',
    );

    String entrada =
        stdin.readLineSync()?.trim() ??
            '';

    entrada =
        entrada.replaceAll(',', '.');

    try {
      double valor =
          double.parse(entrada);

      if (!valor.isFinite ||
          valor <= 0) {
        print(
          'Digite um valor positivo e válido.',
        );

        continue;
      }

      return valor;
    } catch (erro) {
      print(
        'Valor inválido. '
        'Digite apenas números.',
      );
    }
  }
}

TipoMovimentacao
    lerTipoMovimentacao() {
  while (true) {
    print('');
    print('Tipo da movimentação:');
    print('1 - Receita');
    print('2 - Despesa');

    stdout.write(
      'Escolha: ',
    );

    String tipo =
        stdin.readLineSync()?.trim() ??
            '';

    if (tipo == '1') {
      return TipoMovimentacao.receita;
    }

    if (tipo == '2') {
      return TipoMovimentacao.despesa;
    }

    print(
      'Opção inválida. Digite 1 ou 2.',
    );
  }
}

void listarMovimentacoes(
  List<Movimentacao> movimentacoes,
) {
  print('');
  print('========================================');
  print('           MOVIMENTAÇÕES                ');
  print('========================================');

  if (movimentacoes.isEmpty) {
    print('');
    print(
      'Nenhuma movimentação encontrada.',
    );

    return;
  }

  for (Movimentacao movimentacao
      in movimentacoes) {
    print('');
    print('----------------------------------------');
    print(movimentacao);
  }
}

void filtrarMovimentacoes(
  GerenciadorFinanceiro gerenciador,
) {
  print('');
  print('========================================');
  print('              FILTROS                   ');
  print('========================================');

  print('');
  print('1 - Filtrar por tipo');
  print('2 - Filtrar por categoria');

  print('');

  stdout.write(
    'Escolha uma opção: ',
  );

  String opcao =
      stdin.readLineSync()?.trim() ??
          '';

  if (opcao == '1') {
    TipoMovimentacao tipo =
        lerTipoMovimentacao();

    List<Movimentacao> resultado =
        gerenciador.filtrarPorTipo(
      tipo,
    );

    listarMovimentacoes(
      resultado,
    );
  } else if (opcao == '2') {
    String categoria =
        lerTextoObrigatorio(
      'Digite a categoria: ',
    );

    List<Movimentacao> resultado =
        gerenciador
            .filtrarPorCategoria(
      categoria,
    );

    listarMovimentacoes(
      resultado,
    );
  } else {
    print('');
    print(
      'Opção de filtro inválida.',
    );
  }
}

void removerMovimentacao(
  GerenciadorFinanceiro gerenciador,
) {
  print('');
  print('========================================');
  print('        REMOVER MOVIMENTAÇÃO            ');
  print('========================================');

  if (gerenciador
      .movimentacoes.isEmpty) {
    print('');
    print(
      'Não existem movimentações '
      'para remover.',
    );

    return;
  }

  listarMovimentacoes(
    gerenciador.movimentacoes,
  );

  print('');

  stdout.write(
    'Digite o ID que deseja remover: ',
  );

  String entrada =
      stdin.readLineSync()?.trim() ??
          '';

  try {
    int id =
        int.parse(entrada);

    bool removido =
        gerenciador
            .removerMovimentacao(id);

    if (removido) {
      print('');
      print(
        'Movimentação removida '
        'com sucesso!',
      );
    } else {
      print('');
      print(
        'Nenhuma movimentação '
        'encontrada com esse ID.',
      );
    }
  } catch (erro) {
    print('');
    print(
      'ID inválido. Digite um número inteiro.',
    );
  }
}