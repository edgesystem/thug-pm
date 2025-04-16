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
- Sistema de cooldown para evitar abuso
- Animações de coleta de itens

## Dependências

- ox_lib
- ox_inventory
- qb-core

## Instalação

1. Coloque a pasta `police-locker` no diretório de recursos do seu servidor
2. Adicione `ensure police-locker` ao seu server.cfg
3. Certifique-se de que as dependências necessárias estejam instaladas e funcionando
4. Certifique-se de que os itens configurados existem no seu ox_inventory
5. Reinicie seu servidor

## Configuração

Você pode modificar o arquivo `config.lua` para:
- Alterar localizações dos armários
- Ajustar requisitos de patente para itens específicos
- Adicionar ou remover itens do armário
- Configurar quais corporações têm acesso a quais armários
- Personalizar as armas e equipamentos disponíveis
- Configurar tipos de munição
- Ajustar tempos de cooldown

## Configuração de Itens e Armas

Este script utiliza os nomes de itens do ox_inventory. Certifique-se de que:

1. As armas estão configuradas como `WEAPON_NOME` (maiúsculas)
2. As munições estão configuradas de acordo com os tipos do ox_inventory (como ammo-9, ammo-rifle, etc.)
3. Os itens especiais e equipamentos correspondem exatamente aos nomes dos seus itens no ox_inventory

## Uso

Policiais podem se aproximar dos locais de armário e pressionar E para acessar o menu do armário.
A partir daí, eles podem selecionar diferentes categorias de equipamentos com base em sua patente e corporação.

## Comandos

- `/resetarcooldown [id]` - Reseta os cooldowns de todos ou de um jogador específico (apenas para administradores)
- `/armariopolicial` - Teleporta para o armário policial mais próximo (apenas para testes, ativo apenas quando Debug = true)