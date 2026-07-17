Aula git

1. Configuração Inicial

git config --global user.name "Rodrigo Yamauchi" #setar o username

git config --global user.email "qryuto2@gmail.com" #setar o email

git config --list #checar as config

2. Criando um projeto

crie a pasta cd PastaProjeto

git init #transforma a pasta em um repositorio git

git status # verifica o status dos arquivos
git add . # adiciona a staging area
git commit -m "Comentario da alteracao" # comita o arquivo salva
git log # historico 
git log --oneline # historico resumido

FLUXO
main.py
↓
git add
↓
Preparado para salvar
↓
git commit
↓
Versão salva

Voltando versões

git log -> ver o codigo da versão desejada

git checkout 95fa2d #muda para versao do cogdigo 95fa2d

para voltar a main

git switch main

git rm arquivo.txt #remove arquivo
git mv antigo.py novo.py #renomeia arquivo

3. Branch

git branch nova-feature #cria branch
git switch nova-feature #entra na branch

git branch #verifica onde esta. o arquivo com * e onde esta

FLUXO

entra na branch -> edita/altera -> git add . git commit -> volta pra git switch main -> git merge nova-feature #main recebe as alteracoes da branch

4.Ligando git ao github

Cria repositorio no github, coloca nome - > no projeto > copia endereço
git remote add origin https://github.com/SEU_USUARIO/ProjetoPython.git

git remote -v #ver cheacar

Enviando
na primeira vez
git push -u origin main

depois apenas
git push

baixando alteraçoes
git pull
Ele traz tudo que mudou no GitHub para sua máquina.

Clonando um projeto
git clone https://github.com/usuario/projeto.git

Comandos mais importantes

| Comando               | Função                     |
| --------------------- | -------------------------- |
| `git init`            | Cria um repositório        |
| `git status`          | Mostra o estado atual      |
| `git add .`           | Prepara alterações         |
| `git commit -m "msg"` | Salva uma versão           |
| `git log`             | Histórico completo         |
| `git log --oneline`   | Histórico resumido         |
| `git diff`            | Mostra alterações          |
| `git branch`          | Lista branches             |
| `git switch <branch>` | Troca de branch            |
| `git merge`           | Junta branches             |
| `git remote -v`       | Lista repositórios remotos |
| `git push`            | Envia para o GitHub        |
| `git pull`            | Baixa alterações do GitHub |
| `git clone`           | Copia um repositório       |


git restore #é usado caso altere um arquivo sem querer, antes de dar git add use o git restore, tudo volta para o ultimo commit

git config --global init.defaultBranch main #

GIT STASH
git stash # salva o que vc modificou e volta ao ultimo commit

git stash list # mostra os stash

git stash pop #recupera o que vc modificou

GIT TAG
git tag v1.0 # apos terminado a versao e taggeada marca a versao do app

git tag # mostra a versao que esta o programa

REBASE
git switch minha-branch 

git rebase main # suponha que sua branch esta atrasado em relacao aos ultimos commits da main.
                # muda sua branch para o ultimo commit da main

git bisect # encontra um commit que introduziu um bug

