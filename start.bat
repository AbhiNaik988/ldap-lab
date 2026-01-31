#!/bin/bash
docker compose up -d
timeout /t 5

# Add base, users, and groups LDIF files to the LDAP server
docker exec -i openldap ldapadd -x -D "cn=admin,dc=abhinaik,dc=com" -w admin -f /ldif/base.ldif
timeout /t 2
docker exec -i openldap ldapadd -x -D "cn=admin,dc=abhinaik,dc=com" -w admin -f /ldif/users.ldif
timeout /t 2
docker exec -i openldap ldapadd -x -D "cn=admin,dc=abhinaik,dc=com" -w admin -f /ldif/groups.ldif