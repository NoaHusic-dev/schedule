# Raspored sati za 2. RT v1.0.0

Raspored sati namijenjen lakšem dohvaćanju i prikazu
rasporeda razreda 2. RT. Planirana adresa: `https://schedule.noahusicdev.site`, ali trenutno je objavljeno na https://schedule-tsd.netlify.app/.

## Autorstvo i vlasništvo

Ovaj projekt temelji se na [`tsd-timetable`](https://github.com/h00s-go/tsd-timetable),
koji je izradio h00s-go. Izvorni projekt, njegov izvorni kod i podatkovni izvor
pripadaju h00s-go; ovaj repozitorij nije tvrdnja o njihovu autorstvu ili
vlasništvu. Koristim ga samo za lakše dohvaćanje i prikaz rasporeda.

## Pokretanje

Potrebni su [Bun](https://bun.sh) i Node.js.

```bash
cd frontend
bun install
bun run dev
```

Razvojni server (Vite) prosljeđuje `/api` na javni API
`https://tsd-timetable.husak.me`, pa nije potreban vlastiti backend. Za lokalni
Go backend pokreni `API_TARGET=http://localhost:3000 bun run dev`.

## Deploy na školski server

GitHub Actions ne spaja se SSH-om na server. Self-hosted runner na školskom
serveru preuzima posao od GitHuba, a Docker image gradi se i pokreće lokalno
na tom serveru.

1. U repozitoriju otvori **Settings → Actions → Runners → New self-hosted
   runner**, odaberi Linux x64 i prati prikazane upute na školskom serveru.
   Pri konfiguraciji runnera dodaj label `noa-server`; workflow traži baš tu
   oznaku. Pokreni runner kao servis prema uputama GitHuba da ostane dostupan
   nakon odjave.
2. Na serveru instaliraj Docker Engine i Docker Compose plugin. Korisnik pod
   kojim radi runner mora moći pokretati `docker` i `docker compose` naredbe.
   Provjeri da postoji Docker mreža `noa` (`docker network inspect noa`), jer
   je Compose konfiguracija koristi kao postojeću vanjsku mrežu.
3. Push na granu `main` pokreće deploy. GitHub Actions preuzima kod na runneru;
   runner gradi image iz `Dockerfile` i pokreće Compose servis.

Runneru nije potreban javno dostupan SSH port za GitHub; treba mu samo
izlazna mrežna veza prema GitHubu. Ukloni GitHub secret `SERVER_SSH_KEY` ako ga
ne koristi neki drugi workflow. Ograniči tko smije pushati na `main`: kod
pokrenut na self-hosted runneru ima pristup Dockeru na serveru, pa runner ne
treba izvršavati nepouzdane pull requestove.
