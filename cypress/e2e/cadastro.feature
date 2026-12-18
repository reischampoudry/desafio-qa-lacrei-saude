
# language: en

Feature: Cadastro da pessoa usuária

  Scenario: Realizar cadastro com dados válidos
    Given que a pessoa usuária acessa a página de cadastro
    When preenche todos os campos obrigatórios corretamente
    And informa um e-mail válido
    And confirma o e-mail corretamente
    And informa uma senha que atende aos requisitos
    And confirma a senha corretamente
    And aceita os termos de uso e a política de privacidade
    And confirma que possui 18 anos ou mais
    Then o sistema deve permitir o envio do cadastro
    And apresentar a mensagem de confirmação do envio

  Scenario: Tentar realizar cadastro com campos obrigatórios vazios
    Given que a pessoa usuária acessa a página de cadastro
    When deixa os campos obrigatórios vazios
    Then o sistema deve indicar os campos obrigatórios
    And impedir o envio do cadastro

  Scenario: Tentar cadastrar com e-mails diferentes
    Given que a pessoa usuária está na página de cadastro
    When informa um e-mail no campo E-mail
    And informa outro endereço no campo Confirmar e-mail
    Then o sistema deve informar que os e-mails não correspondem
    And impedir a conclusão do cadastro

  Scenario: Tentar cadastrar com senhas diferentes
    Given que a pessoa usuária está na página de cadastro
    When informa uma senha válida
    And informa uma senha diferente no campo de confirmação
    Then o sistema deve informar que as senhas são incompatíveis
    And impedir a conclusão do cadastro

  Scenario: Tentar cadastrar sem aceitar os termos de uso
    Given que a pessoa usuária preenche os demais campos obrigatórios corretamente
    When deixa desmarcada a opção de concordância com os termos de uso e a política de privacidade
    And tenta enviar o cadastro
    Then o sistema deve informar que é necessário aceitar os termos
    And impedir o envio do cadastro

  Scenario: Tentar cadastrar sem confirmar a idade mínima
    Given que a pessoa usuária preenche os demais campos obrigatórios corretamente
    When deixa desmarcada a opção de confirmação de idade mínima de 18 anos
    And tenta enviar o cadastro
    Then o sistema deve informar que é necessário confirmar a idade mínima
    And impedir o envio do cadastro

  Scenario: Confirmar cadastro por meio do link enviado por e-mail
    Given que a pessoa usuária realizou o cadastro com dados válidos
    And recebeu o e-mail de confirmação
    When acessa o link de verificação recebido
    Then o sistema deve confirmar a conta
    And redirecionar a pessoa usuária para a tela de login

  Scenario: Realizar login após confirmar o cadastro
    Given que a pessoa usuária confirmou sua conta pelo link recebido por e-mail
    And está na tela de login
    When informa suas credenciais válidas
    And clica no botão Entrar
    Then o sistema deve autenticar a pessoa usuária
    And direcioná-la para a área Buscar Profissionais

  Scenario: Buscar profissional após realizar login
    Given que a pessoa usuária está autenticada na plataforma
    And está na página Buscar Profissionais
    When informa o nome ou especialidade de uma pessoa profissional
    And clica em Pesquisar
    Then o sistema deve apresentar os profissionais correspondentes à pesquisa

  Scenario: Pesquisar por profissional sem resultados correspondentes
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa um termo que não corresponde a nenhum profissional disponível
    And clica em Pesquisar
    Then o sistema deve informar que não encontrou resultados
