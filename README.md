```powershell
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -UseBasicParsing https://github.com/jakubgryzinski/Projekt-Systemy-Przemyslu-4.0/archive/HEAD.zip -OutFile "$env:TEMP\p.zip"; if ($?) { $tmp = "$env:TEMP\$([guid]::NewGuid())"; Expand-Archive "$env:TEMP\p.zip" $tmp -ErrorAction Stop; New-Item -ItemType Directory C:\Users\grupa016\Documents\AL -Force | Out-Null; rm C:\Users\grupa016\Documents\AL\Project -Recurse -Force -ErrorAction SilentlyContinue; Move-Item "$tmp\*\Project" C:\Users\grupa016\Documents\AL\Project }
```

```
&table=50010
```

## Moduł szkoleń

Projekt: `Project/`, Business Central 19, runtime AL 8.0, OnPrem.

1. Skompiluj projekt w rozszerzeniu AL (`AL: Package`). Korzystaj z lokalnych symboli w `Project/.alpackages/`.
2. Uruchom `python3 Project/Translations/translate.py` (Python 3.9+; na Windows polecenie `python`). Skrypt uzupełnia `Core.pl.xlf` na podstawie identyfikatorów wygenerowanych w `*.g.xlf` i polskich komentarzy AL.
3. Ponownie wykonaj `AL: Package`, aby dołączyć pełne tłumaczenia.

W izolowanej firmie testowej ustaw konto K/G w **Ustawienia sprzedaży i należności → Moduł szkoleń**, z księgowaniem bezpośrednim i właściwymi grupami księgowymi. Administrator przypisuje profil **Manager szkoleń** ręcznie. Rozszerzenie nie zmienia profili użytkowników ani nie księguje faktur automatycznie.

