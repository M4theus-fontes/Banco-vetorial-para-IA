# Banco de Dados Vetorizado para IA (PostgreSQL + pgvector)

Infraestrutura **Plug & Play** com PostgreSQL 16 + pgvector para projetos de IA com busca semântica e RAG (Retrieval-Augmented Generation).

---

## 🚀 Subir a infraestrutura

```bash
docker-compose up -d
```

## 🛑 Destruir a infraestrutura (apaga os dados)

```bash
docker-compose down -v
```

## ✅ Verificar se o pgvector está ativo

```bash
docker exec ia-vector-db psql -U admin -d vector_db -c "\dx"
```

A extensão `vector` deve aparecer na listagem.

---

## 🔑 Credenciais padrão

| Parâmetro | Valor |
|---|---|
| Usuário | `admin` |
| Senha | `senha123` |
| Banco | `vector_db` |
| Porta | `5432` |

> ⚠️ Altere a senha em ambientes de produção.

---

## 📁 Estrutura do repositório

```
.
├── docker-compose.yml   # Define o serviço PostgreSQL + pgvector
├── init.sql             # Executado automaticamente na 1ª inicialização
└── README.md            # Este arquivo
```

---

## 🐛 Troubleshooting

| Erro | Causa | Solução |
|---|---|---|
| Porta 5432 em uso | PostgreSQL local rodando | Mude para `5433:5432` no YAML |
| Extensão `vector` não encontrada | Imagem errada | Use `pgvector/pgvector:pg16` |
| `init.sql` não executou | Container já existia | `docker-compose down -v && docker-compose up -d` |
| Banco recusa conexão | Inicialização lenta | Aguarde 5s e tente novamente |

---

## 📖 Referências

- [pgvector — repositório oficial](https://github.com/pgvector/pgvector)
- [12-Factor App](https://12factor.net/)
- [PostgreSQL Docs](https://www.postgresql.org/docs/)
