# How to work with LDAP

1. Start the Docker Daemon.

2. Run `docker compose up -d` in the root directory

3. See LDAP Data at `localhost:8080`
![alt text](image.png)

4. Add base, users and groups file to LDAP
- `docker exec -i openldap ldapadd -x -D "cn=admin,dc=abhinaik,dc=com" -w admin -f /ldif/base.ldif`
- `docker exec -i openldap ldapadd -x -D "cn=admin,dc=abhinaik,dc=com" -w admin -f /ldif/users.ldif`

- `docker exec -i openldap ldapadd -x -D "cn=admin,dc=abhinaik,dc=com" -w admin -f /ldif/groups.ldif`

5. Read operation:
-  `docker exec -i openldap ldapsearch -x -D "cn=admin,dc=abhinaik,dc=com" -w admin -b "dc=abhinaik,dc=com" "(uid=student1)"`

- `docker exec -i openldap ldapsearch -x -D "cn=admin,dc=abhinaik,dc=com" -w admin -b "ou=Groups,dc=abhinaik,dc=com" "(member=uid=student1,ou=People,dc=abhinaik,dc=com)" cn`








