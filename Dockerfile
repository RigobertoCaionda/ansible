FROM ubuntu:18.04

# Instalando o o vim e o ansible na máquina controller (A máquina controller precisa de ansible)
RUN apt-get update && apt-get install vim ssh ansible -y
# Mudando a senha do root para rigoberto
RUN echo 'root:rigoberto' | chpasswd 
# Habilitando login remoto como root
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
# Habilitando a porta 22
RUN sed -i 's/#Port 22/Port 22/' /etc/ssh/sshd_config
# Habilitando autenticação utilizando public key
RUN sed -i 's/#PubkeyAuthentication/PubkeyAuthentication/' /etc/ssh/sshd_config
# Habilitando autenticação utilizando password authentication
RUN sed -i 's/#PasswordAuthentication/PasswordAuthentication/' /etc/ssh/sshd_config