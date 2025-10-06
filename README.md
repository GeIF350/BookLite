# 📚 BookLite

BookLite é um aplicativo Flutter desenvolvido como projeto de programação.  
Ele simula uma **biblioteca digital**, permitindo ao usuário **visualizar, favoritar, cadastrar, editar e excluir livros**.  
A interface é inspirada no template **ReadFusion (FlutterFlow)** e utiliza **Provider** para gerenciamento de estado.

---

## 🧩 Funcionalidades Principais

✅ **Login Mock**
- Acesso com credenciais fixas:
  - **Email:** `devcooper@gmail.com`
  - **Senha:** `123456`

✅ **Onboarding**
- Três telas introdutórias com botão *Próximo* e *Pular*, levando ao login.

✅ **Listagem de Livros**
- Mostra todos os livros cadastrados (mock).
- Campo de busca por título, autor ou categoria.

✅ **Detalhe do Livro**
- Exibe título, autor, categoria e descrição.
- Permite editar ou excluir o livro.

✅ **CRUD Completo**
- Adicionar, editar e remover livros.
- Validação de formulário antes do envio.

✅ **Favoritos**
- O usuário pode favoritar/desfavoritar livros.
- Aba separada mostra apenas os favoritos.

✅ **Outras Telas**
- **Discover:** recomendações de livros.
- **Profile:** exibe informações do usuário e opções de perfil.

✅ **Feedbacks e UX**
- Snackbars informam o resultado das ações.
- Loading indicators durante operações assíncronas.
- Badges indicam número de favoritos.

✅ **Responsividade**
- Layout adaptável para web e mobile (testado no Chrome e emuladores Android).

✅ **Versão final controlada por Git**
- Tag `v0.9` para versão parcial.
- Tag `v1.0` para entrega final.

---

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Descrição |
|-------------|------------|
| **Flutter** | Framework principal de desenvolvimento |
| **Dart** | Linguagem de programação usada no Flutter |
| **Provider** | Gerenciamento de estado global |
| **UUID** | Geração de IDs únicos para livros mock |
| **CachedNetworkImage** | Cache de imagens de capas |
| **SharedPreferences** | (Opcional) Persistência simples de favoritos |

---

## ⚙️ Instalação e Execução

### 1️⃣ Instalar o Flutter

Siga o guia oficial:  
🔗 [https://flutter.dev/docs/get-started/install](https://flutter.dev/docs/get-started/install)

Depois de instalar, confirme no terminal:

```bash
flutter doctor
