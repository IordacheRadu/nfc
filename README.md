# NFC tag tracker

- `tag/` — pagina deschisă de tag. Numără scanarea și, **doar dacă omul apasă butonul și acceptă**, trimite locația.
- `dashboard/` — pagina ta: counter + lista de locații (cu login).

## Setup

1. Creează un proiect gratuit pe https://supabase.com.
2. **SQL Editor** → rulează `supabase.sql`.
3. **Authentication → Users → Add user**: emailul și parola ta (bifează *Auto Confirm*).
4. **Authentication → Sign In / Providers → dezactivează "Allow new users to sign up"**.
   Important: altfel oricine își poate face cont și îți poate citi locațiile.
5. **Project Settings → API**: copiază URL-ul și cheia anon/publishable în `config.js`.
6. Push pe GitHub → **Settings → Pages** → Branch `main`, folder `/ (root)`.

## Pe tag

Scrie în NFC Tools un **URL**:

```
https://<user>.github.io/<repo>/tag/
```

Dashboard-ul e la `https://<user>.github.io/<repo>/dashboard/`.
