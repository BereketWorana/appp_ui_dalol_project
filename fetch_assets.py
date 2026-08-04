import os
import requests
import json
import urllib.parse
import time

PEXELS_API_KEY = "4gW5H544OaqedjRftgx5HcGcel4GTkC8QRmDC3CLvgQ2nkUe2g96QoPE"

headers = {
    "Authorization": PEXELS_API_KEY
}

targets = [
    # Hotels
    ("assets/images/hotels/lucy_cover.jpg", "luxury hotel room ethiopia", "boutique hotel interior", "image"),
    ("assets/images/hotels/lucy_gal1.jpg", "boutique hotel lobby africa", "modern hotel room", "image"),
    ("assets/images/hotels/lucy_gal2.jpg", "hotel exterior addis ababa", "modern hotel room", "image"),
    ("assets/images/hotels/tigist_cover.jpg", "boutique hotel lobby africa", "cozy guesthouse interior", "image"),
    ("assets/images/hotels/tigist_gal1.jpg", "cozy guesthouse interior", "boutique hotel interior", "image"),
    ("assets/images/hotels/tigist_gal2.jpg", "traditional ethiopian coffee area", "boutique hotel lobby", "image"),
    ("assets/images/hotels/roha_cover.jpg", "luxury resort exterior mountain", "modern hotel room", "image"),
    ("assets/images/hotels/roha_gal1.jpg", "resort pool africa", "boutique hotel interior", "image"),
    ("assets/images/hotels/roha_gal2.jpg", "modern hotel room landscape view", "boutique hotel interior", "image"),
    # Restaurants
    ("assets/images/restaurants/ben_abeba.jpg", "ethiopian restaurant interior", "african restaurant cozy", "image"),
    ("assets/images/restaurants/habesha_2000.jpg", "traditional ethiopian dining", "african restaurant cozy", "image"),
    ("assets/images/restaurants/lucy_restaurant.jpg", "african restaurant cozy", "restaurant interior", "image"),
    # Events
    ("assets/images/events/rock_church_tour.jpg", "lalibela rock churches ethiopia", "ancient stone church", "image"),
    ("assets/images/events/timkat_eve.jpg", "cultural festival celebration africa", "outdoor festival crowd", "image"),
    ("assets/images/events/simien_trek.jpg", "simien mountains trek ethiopia", "mountain hiking landscape", "image"),
    ("assets/images/events/addis_jazz.jpg", "concert night lights jazz", "live band performance", "image"),
    # Rooms
    ("assets/images/rooms/standard_room.jpg", "hotel standard room", "hotel room interior", "image"),
    ("assets/images/rooms/deluxe_suite.jpg", "hotel suite bedroom", "hotel suite", "image"),
    # Menu Items
    ("assets/images/menu/doro_wat.jpg", "doro wat ethiopian food", "spicy chicken stew", "image"),
    ("assets/images/menu/tibs.jpg", "tibs ethiopian food", "sizzling beef dish", "image"),
    ("assets/images/menu/shiro.jpg", "shiro ethiopian food", "chickpea stew food", "image"),
    ("assets/images/menu/kitfo.jpg", "kitfo dish", "minced beef dish", "image"),
    ("assets/images/menu/coffee_ceremony.jpg", "ethiopian coffee ceremony", "coffee pouring", "image"),
    ("assets/images/menu/tej.jpg", "tej honey wine ethiopia", "traditional yellow drink", "image"),
    # Videos
    ("assets/videos/feed_v1.mp4", "hotel walkthrough", "luxury hotel tour", "video"),
    ("assets/videos/feed_v2.mp4", "travel ethiopia landscape", "mountain landscape", "video"),
    ("assets/videos/feed_v3.mp4", "restaurant ambiance", "dining experience", "video"),
]

avatars = [
    ("assets/images/avatars/helen_m.png", "Helen"),
    ("assets/images/avatars/dawit_t.png", "Dawit"),
    ("assets/images/avatars/selam_b.png", "Selam"),
]

def ensure_dir(path):
    d = os.path.dirname(path)
    if not os.path.exists(d):
        os.makedirs(d)

def fetch_pexels(query, asset_type):
    url = f"https://api.pexels.com/v1/search?query={urllib.parse.quote(query)}&per_page=1" if asset_type == "image" else f"https://api.pexels.com/videos/search?query={urllib.parse.quote(query)}&per_page=1"
    res = requests.get(url, headers=headers)
    if res.status_code == 200:
        data = res.json()
        if asset_type == "image" and data.get("photos"):
            return data["photos"][0]["src"]["large"]
        elif asset_type == "video" and data.get("videos"):
            videos = data["videos"][0]["video_files"]
            hd_videos = [v for v in videos if v["quality"] == "hd"]
            if hd_videos:
                return hd_videos[0]["link"]
            return videos[0]["link"]
    return None

results = []

for filepath, q1, q2, atype in targets:
    ensure_dir(filepath)
    
    dl_url = fetch_pexels(q1, atype)
    matched_query = q1
    
    if not dl_url:
        dl_url = fetch_pexels(q2, atype)
        matched_query = q2
        
    if not dl_url:
        generic = "food" if "menu" in filepath else "hotel" if "hotel" in filepath or "room" in filepath else "event"
        dl_url = fetch_pexels(generic, atype)
        matched_query = generic + " (GENERIC FALLBACK)"
    
    if dl_url:
        r = requests.get(dl_url)
        with open(filepath, "wb") as f:
            f.write(r.content)
        results.append(f"- `{filepath}`: matched **\"{matched_query}\"**")
    else:
        results.append(f"- `{filepath}`: FAILED to fetch")
    time.sleep(0.5)

for filepath, seed in avatars:
    ensure_dir(filepath)
    r = requests.get(f"https://api.dicebear.com/9.x/notionists/png?seed={seed}&backgroundColor=ffffff")
    with open(filepath, "wb") as f:
        f.write(r.content)
    results.append(f"- `{filepath}`: DiceBear API (Seed: {seed})")

with open("fetch_results.md", "w") as f:
    f.write("# Confirmed Download List\n\n")
    f.write("\n".join(results))

print("DONE")
