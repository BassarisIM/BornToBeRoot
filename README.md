*This project has been created as part of the 42 curriculum by sohollar.*

## Description :
Ce projet a pour but d'utiliser une machine virtuelle pour creer un serveur et de se familiariser avec son parametrage ainsi qu'avec des notions d'administration systeme de base. Et notamment :
- Installation d'un OS
- partitionnement du disque
- installation de packages
- gestion de la securite : cryptage, UFW, SSH et ouverture de port, gestion des mots de passe, parametrage des regles sudo
- gestion admin : creation de user et groupes
- lancement de script periodique avec cron

## Instructions :
Lancer la machine virtelle.
La phrase de decryptage est : "Tudevinerasjamais42!"
Voici quelques commandes de base :
### Versions :
- OS : ```c system -V ```
- sudo : ```c sudo -V ```

### Services :
- Statut UFW : ```c ufw status numbered ```
- Ajouter une regle : ```c ufw allow 4242 ```
- Supprimer une regle : ```c ufw delete <numregle> ```
- Statut SSH : ```c systemctl status ssh ```
- Se connecter en remote : ```c ssh username@localhost -p 4241 ```
- AppArmor : ```c aa -status ```

### Utilisateurs :
- Users ajoutes aux groupes : ```c getent group <groupname> ```
- Voir les users : $1 dans /etc/passwd
- Creer un user : ```c adduser ```
- Creer un group : ```c addgroup ```
- Assigner un user a un group : ```c usermod -aG <groupname><username> ```

### Mots de passe:
- Regles d'expiration : ```c chage -l <user> ```
- Les consulter : /etc/login.defs
- PAM : /etc/pam.d/common-passwd

### Config Sudo :
- /etc/sudoers.d/sudo_config
- logs sudo : /var/log/sudo/sudo_config

### Changer de user :
- passer sur root : ```c su ```
- revenir au user d'avant : ```c exit ```
- aller sur un user specifique : ```c su <username> ```

### Hostname machine :
- Afficher : ```c hostnamectl ```
- Modifier : ```c hostname set-hostname <nouveaunom> ``` (ou voir ici : /etc/hosts)

### Partitions :
```c lsblk ```

### Cron :
- Editer : ```c crontab -u root -e ```
- Activer / Desactiver : ```c systemctl enable/disable cron ```

### Signature :
```c shasum nommachine.vdi ```

### Eteindre la machine :
```c shutdown -h now ```

## Ressources :
### Gitbooks :
	https://42-cursus.gitbook.io/guide
	https://noreply.gitbook.io/born2beroot

### Sites web :
	zestedesavoir.com
	howtogeek.com
	betterstack.com
	tuxcare.com

## IA :
chatgpt pour repondre a des questions precises telles que la difference entre les partitions physiques et les volumes logiques ou comprendre la syntaxe de certaines commandes bash.

## Description du projet :
### Choix de l'OS :
Debian a ete choisi plutot que Rocky car plus simple a prendre en main et mieux documente.
Rocky aurait propose un system de securite plus abouti mais bien plus complexe.

### Choix de la solution de gestion controle d'acces :
AppArmor, solution integree a Debian utilisant le systeme MAC (Mandatory Access Control) afin de controle quels sujets (Processus, Threads) peuvent acceder a quels objets (documents, ports, memoire, peripheriques).
SeLinux : Associe a Rocky, plus complexe mais plus securise car base non sur un systeme de chemins d'acces mais d'etiquettes.

### Choix du parefeu :
UFW : Uncomplicated FireWall, associe a Debian. UN-Complicated, comme son nom l'indique
Firewalld : Plus complique mais plus securise. Plutot utilise sur les OS bases sur RED-hat

### Choix de l'hyperviseur :
VirtualBox : Polyvalent et opensource
UTM : specifique a MacOS

### Services installes :
- SSH
- UFW
- AppArmor

### Partitionnement :
Partition primaire reservee au boot
Partitions logiques creees sur une partition etendue, qui restent manipulables apres configuration de la machine.

### Politique de securite et gestion des utilisateurs :
- Sudo n'a pas acces aux fichiers binaires
- Une politique de gestion des mots de passe est mise em place afin de les rendre plus securises
- On ne peut pas se connecter a la machine a distance en tant que root
