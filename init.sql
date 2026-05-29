-- Habilita a extensão pgvector para suporte a vetores/embeddings
CREATE EXTENSION IF NOT EXISTS vector;

-- Tabela de exemplo para armazenar documentos com embeddings
CREATE TABLE IF NOT EXISTS documents (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    content TEXT,
    embedding vector(1536),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Índice otimizado para busca por similaridade de cosseno
CREATE INDEX IF NOT EXISTS idx_documents_embedding
    ON documents USING ivfflat (embedding vector_cosine_ops)
    WITH (lists = 100);

\echo 'Banco de dados inicializado com sucesso!'
\echo 'Extensão pgvector está ativa.'
