# Locadora de filmes

Sistema web simples para uma locadora (Ruby on Rails + SQLite). Sem login, roda local.

- **Clientes**: nome (obrigatório), telefone e e-mail opcionais. Cadastro, edição e exclusão.
- **Filmes**: título (obrigatório). A lista mostra se o filme está "Disponível" ou "Alugado".
- **Locações**: escolha cliente + filme. Botão "Devolver" na lista.
- **Regra**: um filme com locação em aberto (sem devolução) não pode ser alugado de novo até ser devolvido. A regra é uma validação do model `Rental`.

## Como rodar

Requer Ruby 3.4+ e SQLite.

```
bundle install
bin/rails db:setup
bin/rails server
```

Se já existir um banco local com dados, use `bin/rails db:reset` (apaga e recria o banco) no lugar de `db:setup`.

Abra http://localhost:3000.

## Testes

```
bin/rails test
```