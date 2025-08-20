#language: pt
Funcionalidade: Login

  Contexto:
    Dado que a modal esteja sendo exibida

    @fecharModal
  Cenario: Fechar modal ao clicar fora da mesma
    Quando for realizado um clique fora do modal
    Entao a janela modal deve ser fechada

  Cenario: Fechar a modal ao clicar no icone fechar
    Quando for realizado um clique no icone de fechar modal
    Entao a janela modal deve ser fechada

  Cenario: Link Create New Account
    Quando for realizado um clique no link Create New Account
    Entao a pagina Create New Account deve ser exibida

  Esquema do Cenario: Realizar login com <identificacao>
    Quando os campos de login sejam Preenchidas de seguintes forma
      | login    | <login>    |
      | password | <password> |
      | remember | <remember> |
    Quando for realizado o clique no botao sign in
    Entao deve ser possivel logar no sistema

    Exemplos:
      | identificacao       | login   | password | remember |
      | todos os campos     | chronos | senha    | false    |
      | campos obrigatorios | chronos | senha    | true     |

  Esquema do Cenario: Realizar login com <identificacao>
    Quando os campos de login sejam Preenchidas de seguintes forma
      | login    | <login>    |
      | password | <password> |
      | remember | <remember> |
    Quando for realizado o clique no botao sign in
    Entao o sistema devera exibir uma mensagem de erro

    Exemplos:
      | identificacao    | login    | password | remember |
      | usuario invalido | invalido | senha    | false    |
      | senha invalida   | chronos  | invalida | false    |

  Esquema do Cenario: Realizar login com <identificacao>
    Quando os campos de login sejam Preenchidas de seguintes forma
      | login    | <login>    |
      | password | <password> |
      | remember | <remember> |
    Quando for realizado o clique no botao sign in
    Entao o botao sign in deve permanecer desabilitado

    Exemplos:
      | identificacao  | login   | password | remember |
      | usuario branco |         | senha    | false    |
      | senha branco   | chronos |          | false    |


