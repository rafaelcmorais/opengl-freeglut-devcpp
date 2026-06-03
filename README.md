# OpenGL + FreeGLUT local no Dev-C++

## Objetivo

Este repositório organiza um ambiente simples para usar **OpenGL com FreeGLUT no Dev-C++** em computadores Windows.

A proposta é permitir que alunos baixem o material, executem um script e tenham um projeto OpenGL funcionando sem precisar de permissão de administrador.

O projeto foi pensado para evitar configurações manuais em pastas protegidas do Windows, como:

```text
C:\Windows\System32
```

e também para evitar a instalação manual de bibliotecas dentro da pasta do Dev-C++.

---

## Aviso importante

Este é um material didático independente, criado para auxiliar estudos e aulas práticas de Computação Gráfica.

Este repositório não representa material oficial de nenhuma instituição de ensino.

---

## Para quem é este projeto

Este material foi pensado para aulas introdutórias de **Computação Gráfica** que usam:

* C/C++;
* OpenGL;
* FreeGLUT;
* Dev-C++;
* Windows.

---

## Requisitos

Antes de usar, é recomendado ter:

* Windows;
* Dev-C++ instalado;
* acesso à internet para baixar o repositório, caso esteja usando o ZIP do GitHub;
* permissão para executar arquivos `.bat` no computador.

Não é necessário usuário administrador.

---

## Como usar em 3 passos

1. Baixe este repositório em ZIP e extraia a pasta.
2. Confira ou edite o arquivo `main.cpp` na raiz, se quiser.
3. Execute o arquivo:

```text
setup_aula_cg_freeglut.bat
```

Depois disso, abra a pasta:

```text
Documentos\AULA_CG\ProjetoOpenGL
```

e use o projeto criado no Dev-C++.

---

## O que o script faz

O script:

* identifica a pasta onde está sendo executado;
* procura a FreeGLUT local em `vendor\freeglut-mingw`;
* copia a FreeGLUT para `Documentos\AULA_CG\freeglut`;
* cria a pasta `Documentos\AULA_CG\ProjetoOpenGL`;
* copia o `main.cpp` da raiz para o projeto gerado;
* cria o arquivo `CONFIGURACOES_DEVCPP.txt`;
* cria o arquivo `compilar_x64_estatico.bat`;
* cria o arquivo `compilar_32_estatico.bat`;
* cria o projeto `ProjetoOpenGL.dev`.

O script não copia arquivos para `C:\Windows\System32` e não instala bibliotecas dentro da pasta do Dev-C++.

---

## Estrutura do repositório

```text
computacao-grafica-opengl-devcpp/
|-- README.md
|-- LICENSE
|-- THIRD_PARTY_NOTICES.md
|-- RELEASE_CHECKLIST.md
|-- .gitignore
|-- setup_aula_cg_freeglut.bat
|-- main.cpp
|-- exemplo/
|   `-- main.cpp
|-- vendor/
|   `-- freeglut-mingw/
|       |-- Copying.txt
|       |-- Readme.txt
|       |-- libfreeglut.a
|       |-- bin/
|       |-- include/
|       `-- lib/
`-- docs/
    `-- COMO_USAR.md
```

---

## Usando um main.cpp próprio

Se existir um arquivo `main.cpp` na mesma pasta do script, o script usará esse arquivo no projeto criado em:

```text
Documentos\AULA_CG\ProjetoOpenGL
```

Isso permite editar o exemplo principal antes de executar o setup.

Se o arquivo `main.cpp` não existir, o script cria automaticamente um exemplo padrão.

---

## Configuração manual no Dev-C++

O projeto usa **linkagem estática**. Por isso, não é necessário copiar `freeglut.dll`.

No Dev-C++, acesse:

```text
Projeto > Opções do Projeto > Parâmetros
```

No campo **Compilador C++**, use:

```text
-I"C:/CAMINHO/DA/FREEGLUT/include" -DFREEGLUT_STATIC
```

No campo **Linker**, para Dev-C++ 64 bits, use:

```text
-L"C:/CAMINHO/DA/FREEGLUT/lib/x64" -lfreeglut_static -lglu32 -lopengl32 -lgdi32 -lwinmm
```

No campo **Linker**, para Dev-C++ 32 bits, use:

```text
-L"C:/CAMINHO/DA/FREEGLUT/lib" -lfreeglut_static -lglu32 -lopengl32 -lgdi32 -lwinmm
```

O arquivo `CONFIGURACOES_DEVCPP.txt`, criado pelo script, mostra os caminhos reais para o computador do aluno.

---

## Erros comuns

### O Dev-C++ não compila pelo projeto `.dev`

Use uma das opções criadas pelo script:

```text
compilar_x64_estatico.bat
compilar_32_estatico.bat
```

---

### Erro ao encontrar `GL/glut.h`

Confira se o campo **Compilador C++** contém o caminho correto para a pasta `include` da FreeGLUT.

Exemplo:

```text
-I"C:/CAMINHO/DA/FREEGLUT/include"
```

---

### Erro relacionado à FreeGLUT no linker

Confira se o campo **Linker** contém:

```text
-lfreeglut_static
```

e se o campo **Compilador C++** contém:

```text
-DFREEGLUT_STATIC
```

---

### Erro por arquitetura 32/64 bits

Se estiver usando Dev-C++ 64 bits, use:

```text
lib/x64
```

Se estiver usando Dev-C++ 32 bits, use:

```text
lib
```

---

### O script não encontra a biblioteca local

Confira se existe o arquivo:

```text
vendor\freeglut-mingw\include\GL\glut.h
```

---

## Créditos da FreeGLUT

A biblioteca FreeGLUT incluída em `vendor/freeglut-mingw` não foi criada pelo autor deste repositório.

Ela foi mantida localmente apenas para fins didáticos e para evitar que o material da aula dependa de links externos.

Créditos:

* Projeto FreeGLUT: <https://github.com/freeglut/freeglut>
* Pacote FreeGLUT para MinGW usado como referência: <https://github.com/sreeharibs/freeglut-mingw>

Os arquivos originais de licença e créditos foram preservados em:

* `vendor/freeglut-mingw/Copying.txt`
* `vendor/freeglut-mingw/Readme.txt`

---

## Licença

O material autoral deste repositório está sob a MIT License, incluindo:

* script de automação;
* documentação;
* organização didática;
* exemplo criado para a aula.

A pasta `vendor/freeglut-mingw` mantém os créditos e a licença própria da FreeGLUT.

---

## Antes de usar em aula

Revise o arquivo:

```text
RELEASE_CHECKLIST.md
```

antes de publicar ou distribuir para a turma.

Em especial, confira se a variável `REPO_ZIP_URL` no script aponta para o repositório correto no GitHub.
