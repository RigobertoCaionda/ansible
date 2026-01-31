# o Ansible é uma ferramenta de automação de processos/tarefas, ele pode automatizar coisas como: deploy (cd), executar comandos no servidor via ssh.

# O projeto ansible que vai ser executado para criar as tarefas não pode estar num computador windows, ele deve estar no linux ou mac ou no windows wsl2.

# Para instalar o ansible: sudo apt update e depois sudo apt install ansible -y

# Quando estamos criando um projeto ansible, precisamos criar um arquivo chamado hosts na raiz do projeto, esse arquivo é chamado de arquivo de inventário, um arquivo de inventário é um arquivo onde contém os ips de todas as máquinas que eu quero executar comandos

# Se quisermos fazer algum ping em alguma máquina desse inventário, podemos usar o comando: ansible -i hosts all -m ping onde ansible é o comando para rodar o ansible, o -i é para falar qual é o arquivo de inventário, nesse caso -i hosts estou dizendo que o meu arquivo de inventário é o hosts. O all estou dizendo que vou rodar o comando em todas as máquinas do inventário, se eu quisesse rodar só na máquina localhost o comando seria: ansible -i hosts localhost -m ping. O -m é de módulo, é para indicar qual módulo você quer rodar, no nosso caso queremos rodar o módulo de ping. Nesse momento, no inventário uma das máquinas é só localhost e se rodarmos esse comando do ansible ping vai dar um erro de conexão porque o ansible tenta se conectar via ssh, só que o ansible já está na minha máquina e não tem como se conectar via ssh numa máquina onde ele já está, então, para resolver isso, ao lado do localhost lá no inventário colocamos isso aqui: ansible_connection=local, o texto completo fica: localhost ansible_connection=local. Ou seja, essa estratégia é apenas para permitir que o ansible rode na tua própria máquina sem dar erro de conexão. Com essa estratégia, se rodarmos o comando do ping, já é possível obter uma resposta.

# A máquina onde vai rodar o projeto ansible chama-se control e as máquinas onde a máquina control vai rodar comandos chama-se node, podemos ter vários nodes (Várias máquinas). Só a máquina control precisa ter ansible instalado.

# O ansible funciona com chaves ssh e não com senhas