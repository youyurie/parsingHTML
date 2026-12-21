# parsingHTML

Script em Bash para extração de links (`href`) em páginas HTML e resolução automática de domínios para endereços IPv4.

---

### Como funciona

1. Realiza uma requisição HTTP ao domínio alvo simulando um navegador via `curl` (seguindo redirecionamentos).
2. Filtra e extrai os hosts presentes em atributos `href="http(s)://..."`.
3. Remove duplicatas e resolve cada domínio encontrado para seu endereço IPv4 utilizando `host`.

---

### Pré-requisitos

- `bash`
- `curl`
- `host` (`dnsutils` / `bind-utils`)
- Utilitários padrão Unix (`grep`, `cut`, `sort`, `awk`, `head`)

---

### Uso

```bash
chmod +x parsing.sh
./parsing.sh dominio.com
```

**Exemplo de saída:**

```text
[+] buscando links e resolvendo IPs para:  dominio.com

cdn.dominio.com -> 93.184.216.34
www.dominio.com -> 93.184.216.34
```

---

### Observações

- Captura apenas URLs absolutas (`http://` ou `https://`) delimitadas por aspas duplas.
- Retorna apenas o primeiro registro IPv4 (`has address`) de cada host encontrado.

---

### Stack

`Bash / Shell` · `curl` · `DNS` · `Recon` · `Linux`
