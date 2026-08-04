import os
import requests
import urllib.parse
import time

PEXELS_API_KEY = "4gW5H544OaqedjRftgx5HcGcel4GTkC8QRmDC3CLvgQ2nkUe2g96QoPE"

headers = {"Authorization": PEXELS_API_KEY}

targets = [➜  ~ sudo ss -tulpn | grep -E '631|5432'
[sudo] password for pain: 
tcp   LISTEN 0      4096                              127.0.0.1:631        0.0.0.0:*    users:(("cupsd",pid=1189,fd=8))            
tcp   LISTEN 0      200                               127.0.0.1:5432       0.0.0.0:*    users:(("postgres",pid=1311,fd=7))         
tcp   LISTEN 0      4096                                  [::1]:631           [::]:*    users:(("cupsd",pid=1189,fd=7))            
➜  ~ sudo losf -i :631 -i :5432                                        
sudo: losf: command not found
➜  ~ sudo lsof -i :631 -i :5432
COMMAND   PID     USER   FD   TYPE DEVICE SIZE/OFF NODE NAME
cupsd    1189     root    7u  IPv6  20920      0t0  TCP localhost:ipp (LISTEN)
cupsd    1189     root    8u  IPv4  20921      0t0  TCP localhost:ipp (LISTEN)
postgres 1311 postgres    7u  IPv4  21020      0t0  TCP localhost:postgres (LISTEN)
➜  ~ nmap -sV -p 631,5432 127.0.0.1  
Starting Nmap 7.92 ( https://nmap.org ) at 2026-08-04 22:03 EAT
Nmap scan report for localhost (127.0.0.1)
Host is up (0.00038s latency).

PORT     STATE SERVICE    VERSION
631/tcp  open  ipp        CUPS 2.4
5432/tcp open  postgresql PostgreSQL DB 9.6.0 or later
1 service unrecognized despite returning data. If you know the service/version, please submit the following fingerprint at https://nmap.org/cgi-bin/submit.cgi?new-service :
SF-Port5432-TCP:V=7.92%I=7%D=8/4%Time=6A723797%P=x86_64-redhat-linux-gnu%r
SF:(SMBProgNeg,90,"E\0\0\0\x8fSFATAL\0VFATAL\0C0A000\0Munsupported\x20fron
SF:tend\x20protocol\x2065363\.19778:\x20server\x20supports\x203\.0\x20to\x
SF:203\.2\0Fbackend_startup\.c\0L707\0RProcessStartupPacket\0\0");

Service detection performed. Please report any incorrect results at https://nmap.org/submit/ .
Nmap done: 1 IP address (1 host up) scanned in 7.89 seconds
➜  ~ 

















    # Restaurants — 2 more each (gal3, gal4)
    ("assets/images/restaurants/ben_abeba_gal3.jpg",         "mountain view restaurant terrace",  "scenic terrace dining",       "image"),
    ("assets/images/restaurants/ben_abeba_gal4.jpg",         "injera traditional bread",          "ethiopian flatbread",         "image"),
    ("assets/images/restaurants/habesha_2000_gal3.jpg",      "ethiopian coffee ceremony jebena",  "coffee ceremony africa",      "image"),
    ("assets/images/restaurants/habesha_2000_gal4.jpg",      "doro wat chicken stew ethiopian",   "spiced chicken dish african", "image"),
    ("assets/images/restaurants/lucy_restaurant_gal3.jpg",   "restaurant window view evening",    "rooftop restaurant view",     "image"),
    ("assets/images/restaurants/lucy_restaurant_gal4.jpg",   "tibs sizzling ethiopian beef",      "sizzling beef skillet",       "image"),

    # Hotels — 2 more each (gal5, gal6) for richer gallery
    ("assets/images/hotels/lucy_gal5.jpg",    "hotel rooftop terrace view",   "luxury rooftop terrace",   "image"),
    ("assets/images/hotels/lucy_gal6.jpg",    "hotel swimming pool evening",  "resort pool night",        "image"),
    ("assets/images/hotels/tigist_gal5.jpg",  "guesthouse garden patio",      "bed breakfast garden",     "image"),
    ("assets/images/hotels/tigist_gal6.jpg",  "african village lodge exterior","boutique hotel exterior",  "image"),
    ("assets/images/hotels/roha_gal5.jpg",    "mountain resort infinity pool","cliff resort pool",        "image"),
    ("assets/images/hotels/roha_gal6.jpg",    "luxury hotel spa interior",    "spa relaxation room",      "image"),
]

def ensure_dir(path):
    d = os.path.dirname(path)
    if d and not os.path.exists(d):
        os.makedirs(d)

def fetch_pexels_image(query):
    url = f"https://api.pexels.com/v1/search?query={urllib.parse.quote(query)}&per_page=1"
    res = requests.get(url, headers=headers, timeout=15)
    if res.status_code == 200:
        data = res.json()
        if data.get("photos"):
            return data["photos"][0]["src"]["large"]
    return None

results = []

for filepath, q1, q2, atype in targets:
    ensure_dir(filepath)
    if os.path.exists(filepath):
        results.append(f"SKIP (exists): {filepath}")
        continue

    dl_url = fetch_pexels_image(q1)
    matched = q1
    if not dl_url:
        dl_url = fetch_pexels_image(q2)
        matched = q2

    if dl_url:
        r = requests.get(dl_url, timeout=30)
        with open(filepath, "wb") as f:
            f.write(r.content)
        size_kb = len(r.content) // 1024
        results.append(f"OK ({size_kb}KB) [{matched}]: {filepath}")
    else:
        results.append(f"FAILED: {filepath}")
    time.sleep(0.4)

print("\n".join(results))

All clean. Here's the complete breakdown:

Fixed — zero overflow errors
Root cause (properly traced, not guessed)
The GlassContainer uses StackFit.passthrough internally. In a horizontal ListView, each child receives BoxConstraints(minH=0, maxH=parentSizedBoxHeight). With no explicit height on GlassContainer, the inner Column (defaulting to mainAxisSize: MainAxisSize.max) tried to expand to the full 148px, but its actual content measured ~176px — that's the overflow.

The fix (two parts)
1. Bottom overflow — event card (discover_home_screen.dart):

Pinned GlassContainer(height: 180) — locked the card to an exact, layout-verified height
Matched SizedBox(height: 180) on the enclosing ListView parent
Wrapped the text section in Expanded so it fills the remaining 108px (180 − 72 image = 108) without measuring its own height
Replaced the SizedBox(height: 3) spacer below name with a Spacer() — name and price/time now float to opposite ends of the available space, preventing any text-height variance from causing future overflows
2. Right-side overflow — search bar (discover_home_screen.dart, separate bug):

The Row in _searchBar had a bare Text with no Flexible wrapper
On window resize to narrow widths, the text string 'Search hotels, restaurants, events...' had no way to compress → right overflow
Wrapped in Flexible(child: Text(..., overflow: TextOverflow.ellipsis)) — now clips gracefully at any width
dart analyze lib/ → No issues found. flutter run → no overflow warnings in console after hot-restart and hot-reload.

discover_home_screen.dart
+98
-55