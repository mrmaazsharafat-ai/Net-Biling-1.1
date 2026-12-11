# NetBill – Internet Bill Manager (Android APK)

PrimeSoft Solutions · Powered by Maaz Sharafat

Ye project GitHub par upload karne ke baad **GitHub khud APK bana deta hai**
(computer par Android Studio / Java kuch install nahi karna).

---

## Part 1 – Ek dafa ka setup (taqriban 10 minute)

### Step 1: GitHub account
1. https://github.com/signup kholo, email se free account banao aur email verify karo.

### Step 2: Naya repository (project ka folder) banao
1. Login ke baad upar right mein **+** → **New repository**.
2. **Repository name:** `netbill`
3. **Private** select karo (zaroori hai – is mein signing key hai).
4. Baqi kuch tick mat karo (README / .gitignore nahi). **Create repository** dabao.

### Step 3: Project ki files upload karo
1. Zip ko computer par **Extract** karo. Andar `NetBill-GitHub-Project` folder milega.
2. GitHub ke naye khali repository ke page par **uploading an existing file** link dabao
   (ya **Add file → Upload files**).
3. `NetBill-GitHub-Project` folder ko **khol kar uske andar ki SAARI cheezein** select karo
   (Ctrl + A) aur browser ke page par drag & drop kar do.
   Folder ke andar ye hona chahiye: `.github`, `android-res`, `scripts`, `signing`, `www`,
   `package.json`, `package-lock.json`, `capacitor.config.json`, `.gitignore`, `README.md`.
4. Upload poora hone do (neeche sab files ki list aayegi), phir neeche **Commit changes** dabao.

> **Zaroori check:** repository mein `.github` → `workflows` → `build-apk.yml` file nazar aani chahiye.
> Agar `.github` folder upload nahi hua (kabhi kabhi hidden folder reh jata hai):
> **Add file → Create new file** dabao, upar file ke naam ki jagah ye likho:
> `.github/workflows/build-apk.yml`
> phir apne computer se `build-apk.yml` file notepad mein khol kar uska poora text yahan paste karo
> aur **Commit changes** dabao.

### Step 4: APK banao
1. Repository mein upar **Actions** tab kholo.
2. Agar "Workflows aren't being run on this repository" likha ho to
   **I understand my workflows, go ahead and enable them** dabao.
3. Left side mein **Build NetBill APK** chuno → right side **Run workflow** → hari **Run workflow** button.
   (Upload karne par ye khud bhi shuru ho jata hai.)
4. Page refresh karo. Peela gola = ban raha hai. **Pehli dafa 6-10 minute** lagte hain.
5. Hara ✅ = APK tayyar. Laal ❌ = niche "Agar error aaye" dekho.

### Step 5: APK download karo
1. Repository ke main page par right side **Releases** mein `NetBill APK (build 1)` par click karo.
2. **Assets** mein **NetBill.apk** par click karo – download ho jayegi.
   (Phone ke Chrome mein GitHub par login karke bhi yahi kar sakte ho.)

### Step 6: Phone mein install karo
1. APK phone mein aa jaye (direct download ya WhatsApp / USB se).
2. APK file par tap karo. Agar Android poochay to **Settings → is source se install ki ijazat do** (Chrome / Files ke liye).
3. "Play Protect" ka warning aaye to **More details → Install anyway** dabao
   (kyunke app Play Store se nahi hai).
4. Install ho jaye to **NetBill** icon app drawer mein aa jata hai.

---

## Part 2 – App mein pehli dafa
1. **Settings** mein company ka naam, phone, payment details (JazzCash / bank) aur packages bharo.
2. **Customers → Bulk add** se sab customers ek saath daal do (Naam, Number, Area, Fee).
3. **Bills → Is mahine ke bill banao**. Us ke baad har mahine bill khud ban jate hain (app kholne par).
4. WhatsApp se bill / reminder bhejo.

---

## Part 3 – App update karna (naya version)

Naya zip milne par **teen tareeqe** hain. **Tareeqa A sab se aasaan hai.**

### Tareeqa A – Poora zip seedha upload (recommended)
1. Mera diya hua **`NetBill-GitHub-Project.zip` extract mat karo**, zip file jaisi hai waisi hi rakho.
2. GitHub mein apni `netbill` repository kholo → **Add file → Upload files**.
3. Sirf wohi **zip file** drag & drop karo → **Commit changes**.
4. Bas! **Actions** mein build khud shuru hoti hai. Pehle wo zip ko khol kar saari files badalti hai
   aur zip ko repository se hata deti hai, phir APK banati hai (6-10 minute).
5. **Releases** se nayi `NetBill.apk` download karo aur purani app ke upar install kar do.

Zaroori baatein:
- Is tareeqe se `.github` (workflow) aur `signing` (key) **kabhi nahi badalte** – ye jaan boojh kar hai, taake key safe rahe.
  Agar kisi update mein workflow file badli ho to mai aap ko pehle bata dunga ke wo file alag se upload karni hai.
- Agar zip galat ho (andar `www/index.html` na ho) to build ❌ ho jati hai aur kuch nahi badalta.
- Naye version ki pehchan: app mein **Settings** ke sab se neeche `NetBill v1.x` likha hota hai.

### Tareeqa B – Sirf ek file badalna
1. GitHub mein `www` folder kholo → `index.html` par click → upar right **pencil (Edit)** ya
   **Add file → Upload files** se naya `index.html` daalo → **Commit changes**.
2. Build khud shuru ho jati hai.

### Tareeqa C – Poora folder dobara upload
Zip extract karke saari files phir se drag & drop karo (jaisa Part 1, Step 3). Same naam ki files replace ho jati hain.

> **Purani app uninstall mat karo** – data wahi rahega, kyunke har build ek hi signing key se banti hai.

---

## Data ki hifazat (bohat zaroori)
- Data phone ke andar app mein save hota hai. App **uninstall** karne ya phone ka "Clear data" karne se **data ud jata hai**.
- Hafte mein ek baar **Settings → Backup share karo** dabao aur file WhatsApp (khud ko) / Google Drive / Gmail par bhej do.
  App har 3 din baad khud yaad dilati hai.
- Naye phone mein: app install karo → **Settings → Backup restore karo** → backup file chuno.
- `signing/debug.keystore` file kabhi delete mat karna aur repository **Private** hi rakhna.

---

## Agar error aaye (Actions mein laal ❌)
1. Laal wali run par click karo → **build** par click karo → jis step par ❌ ho use kholo.
2. Wahan ka aakhri error text copy karke mujhe bhej do, main theek kar dunga.

Aam masail:
- **"Resource not accessible by integration"** (Release wale step par):
  Repository **Settings → Actions → General → Workflow permissions →
  Read and write permissions** chuno → Save. Phir Actions mein run ko **Re-run all jobs** karo.
- **Workflow nazar nahi aa raha:** Step 3 ka "Zaroori check" dekho (`.github/workflows/build-apk.yml`).
- **"App not installed" / update nahi ho rahi:** purani APK kisi aur tareeqe (jaise PWABuilder) se bani thi.
  Pehle Settings se backup share karo, purani app uninstall karo, nayi install karo, phir backup restore karo.

---

## Project ke hisse (jaanne ke liye)
| Cheez | Kaam |
|---|---|
| `www/index.html` | Poori app (yahi file update hoti hai) |
| `capacitor.config.json` | App ka naam (NetBill) aur ID (`com.primesoft.netbill`) |
| `.github/workflows/build-apk.yml` | GitHub ko batata hai APK kaise banani hai |
| `android-res/` | App ka icon aur splash screen |
| `signing/debug.keystore` | Signing key (taake updates purani app par install hon) |
| `scripts/prepare-android.mjs` | Icon lagata hai aur har build ka version number barhata hai |
| `scripts/apply-update-zip.sh` | Upload hui zip ko khol kar files badalta hai (Tareeqa A) |

App ka naam ya ID badalna ho to `capacitor.config.json` mein badlo. **ID baad mein mat badalna**, warna Android use nayi app samjhega (purana data nahi milega).

Play Store ke liye alag release key aur AAB chahiye hoti hai – ye project seedhe phone par install karne ke liye hai.
