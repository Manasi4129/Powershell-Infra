#Check SRV records
nslookup -type=SRV _ldap._tcp.dc._msdcs.company.local

#Check Domain Controller discovery
nltest /dsgetdc:company.local

#Check DNS configuration on the client
ipconfig /all

#Check DNS health on the Domain Controller
dcdiag /test:dns /v

#Trigger DC-specific DNS record registration on the Domain Controller
nltest /dsregdns