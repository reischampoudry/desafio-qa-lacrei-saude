
# language: en

Feature: Busca e contato com profissionais de saúde

  Scenario: Consultar profissionais com o campo de busca vazio
    Given que a pessoa usuária está autenticada na plataforma
    And acessa a página Buscar Profissionais
    When clica em Pesquisar sem preencher o campo
    Then o sistema deve apresentar os profissionais disponíveis

  Scenario: Buscar profissional pelo nome
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa "Robert" no campo de pesquisa
    And clica em Pesquisar
    Then o sistema deve apresentar a profissional correspondente

  Scenario: Buscar profissional pelo nome e sobrenome
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa "Robert Test" no campo de pesquisa
    And clica em Pesquisar
    Then o sistema deve apresentar a Dra. Robert Test

  Scenario: Buscar profissional por especialidade
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa "Psicologia" no campo de pesquisa
    And clica em Pesquisar
    Then o sistema deve apresentar profissionais correspondentes à especialidade

  Scenario: Buscar profissional pelo termo indígena
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa "indígena" no campo de pesquisa
    And clica em Pesquisar
    Then o sistema deve apresentar o perfil da profissional correspondente à busca

  Scenario: Buscar profissional pelo termo mulher trans
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa "mulher trans" no campo de pesquisa
    And clica em Pesquisar
    Then o sistema deve apresentar o perfil da profissional correspondente à busca

  Scenario: Buscar profissional pelo termo bissexual
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa "bissexual" no campo de pesquisa
    And clica em Pesquisar
    Then o sistema deve apresentar o perfil da profissional correspondente à busca

  Scenario: Buscar profissional pelo termo particular
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa "particular" no campo de pesquisa
    And clica em Pesquisar
    Then o sistema deve apresentar profissionais correspondentes à modalidade particular

  Scenario: Buscar profissional pela localização
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa "SP" no campo de pesquisa
    And clica em Pesquisar
    Then o sistema deve apresentar profissionais correspondentes à localização pesquisada

  Scenario: Pesquisar profissional sem resultados
    Given que a pessoa usuária está na página Buscar Profissionais
    When informa um termo sem correspondência com profissionais disponíveis
    And clica em Pesquisar
    Then o sistema deve informar que não encontrou resultados

  Scenario: Acessar o contato de uma profissional
    Given que a pessoa usuária encontrou uma profissional na busca
    When acessa o perfil da profissional
    Then o sistema deve apresentar as opções de contato disponíveis

  Scenario: Acessar o agendamento de atendimento
    Given que a pessoa usuária está no perfil de uma profissional
    When acessa a opção de agendamento
    Then o sistema deve apresentar as opções de atendimento disponíveis

  Scenario: Contatar profissional pelo WhatsApp
    Given que a pessoa usuária está na página de contato da profissional
    When seleciona a opção WhatsApp
    Then o sistema deve direcionar a pessoa usuária ao WhatsApp

  Scenario: Verificar direcionamento da opção WhatsApp
    Given que a pessoa usuária seleciona a opção WhatsApp
    When o sistema tenta abrir o endereço de contato
    Then o sistema não deve apresentar uma página de erro 404

  Scenario: Contatar profissional pela opção telefone
    Given que a pessoa usuária está na página de contato da profissional
    When seleciona a opção Telefone
    Then o sistema deve apresentar o contato telefônico da profissional

  Scenario: Verificar apresentação das opções de contato telefônico
    Given que a pessoa usuária seleciona a opção Telefone
    When o sistema apresenta o contato telefônico
    Then deve permitir visualizar o número para realizar ou salvar o contato
