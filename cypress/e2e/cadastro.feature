
# language: pt

Funcionalidade: Cadastro da pessoa usuária

  Cenário: Realizar cadastro com dados válidos
    Dado que a pessoa usuária acessa a página de cadastro
    Quando preenche todos os campos obrigatórios corretamente
    E informa um e-mail válido
    E confirma o e-mail corretamente
    E informa uma senha que atende aos requisitos
    E confirma a senha corretamente
    E aceita os termos de uso e a política de privacidade
    E confirma que possui 18 anos ou mais
    Então o sistema deve permitir o envio do cadastro
    E apresentar a mensagem de confirmação do envio

  Cenário: Tentar realizar cadastro com campos obrigatórios vazios
    Dado que a pessoa usuária acessa a página de cadastro
    Quando deixa os campos obrigatórios vazios
    Então o sistema deve indicar os campos obrigatórios
    E impedir o envio do cadastro

  Cenário: Tentar cadastrar com e-mails diferentes
    Dado que a pessoa usuária está na página de cadastro
    Quando informa um e-mail no campo E-mail
    E informa outro endereço no campo Confirmar e-mail
    Então o sistema deve informar que os e-mails não correspondem
    E impedir a conclusão do cadastro

  Cenário: Tentar cadastrar com senhas diferentes
    Dado que a pessoa usuária está na página de cadastro
    Quando informa uma senha válida
    E informa uma senha diferente no campo de confirmação
    Então o sistema deve informar que as senhas são incompatíveis
    E impedir a conclusão do cadastro

  Cenário: Tentar cadastrar sem aceitar os termos de uso
    Dado que a pessoa usuária preenche os demais campos obrigatórios corretamente
    Quando deixa desmarcada a opção de concordância com os termos de uso e a política de privacidade
    E tenta enviar o cadastro
    Então o sistema deve informar que é necessário aceitar os termos
    E impedir o envio do cadastro

  Cenário: Tentar cadastrar sem confirmar a idade mínima
    Dado que a pessoa usuária preenche os demais campos obrigatórios corretamente
    Quando deixa desmarcada a opção de confirmação de idade mínima de 18 anos
    E tenta enviar o cadastro
    Então o sistema deve informar que é necessário confirmar a idade mínima
    E impedir o envio do cadastro

  Cenário: Confirmar cadastro por meio do link enviado por e-mail
    Dado que a pessoa usuária realizou o cadastro com dados válidos
    E recebeu o e-mail de confirmação
    Quando acessa o link de verificação recebido
    Então o sistema deve confirmar a conta
    E redirecionar a pessoa usuária para a tela de login

  Cenário: Realizar login após confirmar o cadastro
    Dado que a pessoa usuária confirmou sua conta pelo link recebido por e-mail
    E está na tela de login
    Quando informa suas credenciais válidas
    E clica no botão Entrar
    Então o sistema deve autenticar a pessoa usuária
    E direcioná-la para a área Buscar Profissionais

  Cenário: Buscar profissional após realizar login
    Dado que a pessoa usuária está autenticada na plataforma
    E está na página Buscar Profissionais
    Quando informa o nome ou especialidade de uma pessoa profissional
    E clica em Pesquisar
    Então o sistema deve apresentar os profissionais correspondentes à pesquisa

  Cenário: Pesquisar por profissional sem resultados correspondentes
    Dado que a pessoa usuária está na página Buscar Profissionais
    Quando informa um termo que não corresponde a nenhum profissional disponível
    E clica em Pesquisar
    Então o sistema deve informar que não encontrou resultados
