Zabbix Appliance monitoring pfSense-box by SNMP
================================================
Autor: Gabriel Pazdernik, 3I
Skola: SPSA OA Dvur Kralove nad Labem

POPIS
-----
Monitorovani pfSense pres SNMP v2c pomoci Zabbix 7.0.23 LTS.
Virtualni stroje spravovany pres Vagrant + VirtualBox.

SIT
---
pfSense-box     192.168.1.1   (LAN, SNMP)
Zabbix          192.168.1.10  (eth1, intnet)
Linux Agent     192.168.1.50  (eth1, intnet)

SPUSTENI
--------
1. cd Vagrant-examples
2. copy Vagrantfile-pfsense Vagrantfile
3. vagrant up
4. pfSense Web GUI: https://localhost:8888  (admin / vagrant)
5. Zabbix Web GUI:  http://192.168.1.10/zabbix  (Admin / zabbix)

SNMP NA PFSENSE
---------------
Services -> SNMP -> Enable
Community: public
Contact: skolni.email@sposdk.cz
Location: Dvur Kralove

Overeni: snmpwalk -v2c -c public 192.168.1.1 system

ZABBIX
------
- Importovat pfsense-box.yaml z adresare exports/
- Sablona: PFSense by SNMP
- Klonovat sablonu, pridat tag target=pf na BEGEMOT-PF-MIB itemy
- Exportovat sablonu do exports/

PROBLEMY A OPRAVY
-----------------
Projekt sel zprovoznit az po delsim reseni nekolika chyb, ktere
zabraly podstatnou cast casu prace na projektu.

1) Box 'jkleint/pfsense-2.7.2' neexistuje na Vagrant Cloud
   Pri prvnim spusteni vagrant up se zobrazila chyba 404 - box nebyl nalezen.
   Vagrant se pokousel stahnout obraz z vagrantcloud.com, ale stranka vracela
   chybu ze pozadovany box neexistuje nebo neni verejne dostupny.
   Bylo nutne prohldat Vagrant Cloud, najit jiny funkcni box pro pfSense
   a upravit Vagrantfile tak aby odkazoval na spravny nazev.
   Toto hledani zabralo pomerne dost casu, protoze ne vsechny dostupne
   boxy pro pfSense fungovaly spravne nebo byly aktualni.

2) Chybejici soubor Vagrantfile
   Vagrant vyzaduje aby se soubor jmenoval presne 'Vagrantfile' bez
   jakekoli pripony. V projektu byl soubor pojmenovany 'Vagrantfile-pfsense',
   coz Vagrant nerozpoznal a vypsal chybu ze nenasel zadne prostredi
   a ze je potreba spustit vagrant init.
   Resenim bylo zkopirovat soubor pod spravnym nazvem 'Vagrantfile'
   ve stejne slozce. Teprve potom vagrant up zacal fungovat spravne.

3) Nastaveni site na Zabbix Appliance
   Po importu Zabbix Appliance do VirtualBoxu komunikoval Zabbix server
   pouze pres rozhrani eth0 (NAT). Aby se Zabbix dostal na pfSense pres
   interni sit, bylo nutne rucne nastavit staticku IP adresu 192.168.1.10
   na rozhrani eth1 a zaradit ho do interni site VirtualBoxu (intnet).
   Bez tohoto nastaveni SNMP komunikace mezi Zabbix a pfSense vubec
   nefungovala a host v Zabbix byl neustale nedostupny.

STRUKTURA
---------
.gitignore
README.txt
NetgateID.txt
pfsense-box.txt
Images/
Vagrant-examples/
network-scripts/
exports/