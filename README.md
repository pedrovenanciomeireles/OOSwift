# Relatório de Desenvolvimento – Academia Pokémon

## Autor

* Pedro Henrique Venancio Meireles

---

# 1. Objetivo do Projeto

O projeto teve como objetivo desenvolver um sistema de gerenciamento para uma academia utilizando a linguagem Swift e os conceitos de Programação Orientada a Objetos.

Para tornar o projeto mais criativo, utilizamos a temática Pokémon, adaptando planos, cargos e atividades para elementos do universo Pokémon.

---

# 2. Etapas do Desenvolvimento

## Primeira Entrega

Na primeira etapa foram desenvolvidas as estruturas básicas do sistema.

Foram criados:

* Enumeração para níveis dos alunos:

  * Iniciante
  * Intermediário
  * Avançado

* Enumeração para categorias de aulas:

  * Musculação
  * Spinning
  * Yoga
  * Funcional
  * Luta

Também foi criada a entidade Plano, utilizando a linha evolutiva do Geodude:

* Plano Geodude
* Plano Graveler
* Plano Golem

Além disso, foi implementada a hierarquia de pessoas:

* Pessoa
* Aluno
* Instrutor

---

## Segunda Entrega

Na segunda etapa foram utilizados protocolos para modelar comportamentos.

Foi criado o protocolo Manutencao para representar equipamentos que podem receber manutenção.

Também foi criada a entidade EquipamentoPokemon, responsável por armazenar histórico de manutenção e controlar falhas.

Na modelagem das aulas, substituímos a herança por protocolos, criando:

* TurmaColetiva
* TreinoPersonal

As turmas coletivas passaram a controlar:

* Capacidade mínima
* Capacidade máxima
* Inscrições duplicadas

---

## Terceira Entrega

Na terceira etapa foi criada a classe AcademiaPokemon, funcionando como a central do sistema.

Ela passou a armazenar:

* Alunos
* Instrutores
* Equipamentos
* Aulas

Também foram implementadas:

* Validação de matrícula duplicada
* Validação de e-mail duplicado
* Manutenção em lote
* Agendamento de personal condicionado ao plano do aluno

---

## Entrega Final

Na entrega final foram implementados testes completos do sistema.

Foram simulados:

* Cadastros válidos
* Cadastros duplicados
* Turmas lotadas
* Equipamentos defeituosos
* Tentativas de uso indevido de personal trainer

Também foram criadas métricas utilizando extensões e demonstrações de polimorfismo.

---

# 3. Dificuldades Encontradas

As principais dificuldades foram:

* Entender a utilização de protocolos em Swift.
* Implementar tratamento de erros utilizando throws e do-catch.
* Organizar corretamente as relações entre alunos, instrutores e aulas.
* Garantir que as regras de negócio fossem respeitadas.

---

# 4. Erros Encontrados e Soluções

## Duplicidade de cadastro

Inicialmente o sistema permitia cadastrar alunos repetidos.

Solução:
Foi implementada a validação por matrícula e e-mail.

---

## Turmas excedendo a capacidade

No início era possível inserir alunos sem limite.

Solução:
Foi criado o controle de capacidade máxima.

---

## Equipamentos defeituosos

A manutenção era realizada mesmo em equipamentos defeituosos.

Solução:
Foi utilizado tratamento de exceções com throws.

---

## Agendamento de personal

O sistema permitia personal para qualquer aluno.

Solução:
Foi criada a verificação do plano contratado antes do agendamento.

---

# 5. Novidades Aprendidas

Durante o projeto foram aprendidos diversos conceitos novos:

* Classes
* Herança
* Protocolos
* Polimorfismo
* Extensões
* Dicionários
* Tratamento de erros
* Encapsulamento
* Estruturas chave-valor

Esses conceitos foram fundamentais para a construção do sistema.

---

# 6. Conclusão

O projeto permitiu aplicar na prática conceitos importantes de Programação Orientada a Objetos utilizando Swift.

A temática Pokémon tornou o desenvolvimento mais intuitivo e interessante, mantendo todos os requisitos técnicos solicitados pela disciplina.

---

# 7. Diagrama de Classes

![Diagrama UML](DiagramaClasses.png)
