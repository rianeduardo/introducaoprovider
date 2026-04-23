# Gerenciador de tarefas com _Dashboard_ & _Provider_

Especificações dos **Requisitos de Software _(SRE)_**

>_Documentação Baseada na ISO/IEEE/IEC 29418:2018_

## 1. Identificação do Projeto

**Projeto:** Gerenciador de Tarefas com Dashboard

**Versão:** 1.0.0  <!-- Primeiro Nº Major Update, Segundo Nº Minor Update,Terceiro Nº Patch -->

**Data:** 2026-04-23

## 2. Introdução ao Projeto

## 2.1 Propósito

_Descrever os requisitos do projeto "GTD", aplicação mobile desenvolvida em **Flutter** com uso de **Provider** & **MVC Structure**

# 2.2 Escopo

O Sistema permitirá:

- Cadastrar tarefas

- Visualizar uma lista de tarefas

- Alterar o estado da tarefa

- Remover tarefas concluídas

- Visualizar indicadores consolidados em um Dashboard

Conceito do Projeto:

- Modelagem de dados

- Separação entre interface e regras de negócio (MVC)

- Gerenciamento de estado com Provider

## 2.3 Acrônimos e Siglas

- **GTD:** Gerenciador de Tarefas com Dashboard

## 2.4 Visão Geral

Este documento apresenta a descrição geral do sistema, os requisitos funcionais e não-funcionais e regras de negócio

## 3. Requisitos

## 3.1 Requisitos Funcionais

- **RF01:** O sistema deve permitir ao usuário cadastrar novas tarefas, incluindo título, descrição e data de vencimento.
- **RF02:** O sistema deve exibir uma lista de todas as tarefas cadastradas, com informações como título, status e data de vencimento.
- **RF03:** O sistema deve permitir ao usuário alterar o estado de uma tarefa (ex.: pendente, em andamento, concluída).
- **RF04:** O sistema deve permitir ao usuário remover tarefas concluídas da lista.
- **RF05:** O sistema deve exibir um dashboard com indicadores consolidados, como número total de tarefas, tarefas concluídas, tarefas pendentes e taxa de conclusão.

## 3.2 Requisitos Não-Funcionais

- **RNF01:** A aplicação deve ser responsiva e funcionar adequadamente em dispositivos móveis Android e iOS.
- **RNF02:** A aplicação deve utilizar o Provider para gerenciamento de estado, garantindo eficiência e separação de responsabilidades.
- **RNF03:** A aplicação deve seguir a arquitetura MVC (Model-View-Controller), com separação clara entre modelos de dados, interfaces e controladores.
- **RNF04:** Os dados das tarefas devem ser persistidos localmente no dispositivo, utilizando SharedPreferences ou similar, para manter o estado entre sessões.
- **RNF05:** A interface deve ser intuitiva e seguir as diretrizes de design do Material Design do Flutter.

## 4. Regras de negócio

- **RN01:** Cada tarefa deve possuir um identificador único gerado automaticamente pelo sistema.
- **RN02:** O status de uma tarefa pode ser: "Pendente", "Em Andamento" ou "Concluída".
- **RN03:** Apenas tarefas com status "Concluída" podem ser removidas pelo usuário.
- **RN04:** O dashboard deve calcular os indicadores em tempo real com base nas tarefas atuais, atualizando automaticamente quando houver mudanças no estado das tarefas.
- **RN05:** Tarefas devem ter pelo menos um título obrigatório; descrição e data de vencimento são opcionais.