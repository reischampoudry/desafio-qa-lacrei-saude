
# language: en

Feature: Recuperação de senha

  Scenario: Acessar a página de recuperação de senha
    Given que a pessoa usuária está na tela de login
    When clica em "Esqueci minha senha"
    Then o sistema deve apresentar a página de recuperação de senha

  Scenario: Solicitar recuperação de senha sem informar e-mail
    Given que a pessoa usuária está na página de recuperação de senha
    When deixa o campo de e-mail vazio
    And tenta solicitar a recuperação
    Then o sistema deve informar que o campo é obrigatório
    And impedir o envio da solicitação

  Scenario: Solicitar recuperação de senha com e-mail inválido
    Given que a pessoa usuária está na página de recuperação de senha
    When informa um endereço de e-mail em formato inválido
    And solicita a recuperação
    Then o sistema deve apresentar uma mensagem de validação do formato do e-mail
    And impedir o envio da solicitação

  Scenario: Solicitar recuperação de senha com e-mail válido
    Given que a pessoa usuária está na página de recuperação de senha
    When informa um endereço de e-mail válido
    And solicita a recuperação
    Then o sistema deve apresentar a página de confirmação
    And informar que um e-mail foi enviado para redefinição de senha

  Scenario: Visualizar confirmação da solicitação de recuperação
    Given que a pessoa usuária solicitou a recuperação de senha com um e-mail válido
    When o sistema processa a solicitação
    Then deve apresentar a mensagem "Verifique seu e-mail para redefinir a senha"
    And informar que o link de redefinição é válido por 24 horas

  Scenario: Solicitar reenvio do link de recuperação
    Given que a pessoa usuária está na página de confirmação da recuperação de senha
    When clica em "Reenviar"
    Then o sistema deve apresentar a mensagem "Link reenviado para o seu e-mail"

  Scenario: Retornar à tela inicial após solicitar recuperação de senha
    Given que a pessoa usuária está na página de confirmação da recuperação de senha
    When clica em "Voltar para a tela inicial"
    Then o sistema deve direcionar a pessoa usuária para a página inicial
