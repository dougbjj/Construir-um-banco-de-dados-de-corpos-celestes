import sqlite3

# 1. Conexão e Criação do Banco
def criar_banco():
    # Cria o arquivo 'espaco.db'
    conexao = sqlite3.connect('espaco.db')
    cursor = conexao.cursor()

    # 2. Definição do Esquema (Tabela)
    cursor.execute('''
    CREATE TABLE IF NOT EXISTS corpos_celestes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        tipo TEXT NOT NULL,          -- Ex: Planeta, Estrela, Galáxia
        massa_kg REAL,
        distancia_terra_ly REAL,     -- Distância em anos-luz
        descoberta_ano INTEGER
    )
    ''')

    # 3. Inserção de Dados (Exemplos)
    dados = [
        ('Sol', 'Estrela', 1.989e30, 0.0000158, None),
        ('Júpiter', 'Planeta', 1.898e27, 0.0000632, 1610),
        ('Andrômeda', 'Galáxia', 1.5e12, 2537000, 964)
    ]
    
    cursor.executemany('''
        INSERT INTO corpos_celestes (nome, tipo, massa_kg, distancia_terra_ly, descoberta_ano) 
        VALUES (?, ?, ?, ?, ?)
    ''', dados)

    conexao.commit()
    return conexao

# 4. Consulta de Dados
def consultar_corpos(conexao):
    cursor = conexao.cursor()
    cursor.execute("SELECT nome, tipo FROM corpos_celestes WHERE tipo = 'Estrela'")
    
    print("Estrelas no Banco de Dados:")
    for linha in cursor.fetchall():
        print(f"- {linha[0]} ({linha[1]})")

# Execução
if __name__ == "__main__":
    conn = criar_banco()
    consultar_corpos(conn)
    conn.close() # Sempre encerre a conexão
