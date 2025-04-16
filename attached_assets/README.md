# Sistema de Armário Policial

Um script para FiveM que implementa armários policiais usando ox_inventory e ox_lib.

## Características

- Acesso a equipamentos e armas policiais em locais designados
- Acesso baseado em patente e corporação policial
- Sistema de permissões detalhado para diferentes tipos de equipamentos
- Integração com ox_inventory para gerenciamento de itens
- Interface de usuário amigável usando ox_lib
- Sistema de munições integrado com as armas
- Notificações visuais para o usuário
- Blips no mapa para fácil localização dos armários

## Dependências

- ox_lib
- ox_inventory
- qb-core

## Instalação

1. Coloque a pasta `police-locker` no diretório de recursos do seu servidor
2. Adicione `ensure police-locker` ao seu server.cfg
3. Certifique-se de que as dependências necessárias estejam instaladas e funcionando
4. Reinicie seu servidor

## Configuração

Você pode modificar o arquivo `config.lua` para:
- Alterar localizações dos armários
- Ajustar requisitos de patente para itens específicos
- Adicionar ou remover itens do armário
- Configurar quais corporações têm acesso a quais armários
- Personalizar as armas e equipamentos disponíveis

## Uso

Policiais podem se aproximar dos locais de armário e pressionar E para acessar o menu do armário.
A partir daí, eles podem selecionar diferentes categorias de equipamentos com base em sua patente e corporação.
