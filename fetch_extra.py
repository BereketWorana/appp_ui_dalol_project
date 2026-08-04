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
    ("assets/images/hotels/lucy_gal3.jpg", "luxury hotel bathroom", "modern hotel bathroom", "image"),
    ("assets/images/hotels/lucy_gal4.jpg", "hotel breakfast buffet", "hotel dining area", "image"),
    ("assets/images/hotels/tigist_gal3.jpg", "guesthouse bedroom", "cozy bed", "image"),
    ("assets/images/hotels/tigist_gal4.jpg", "traditional ethiopian coffee", "coffee cup", "image"),
    ("assets/images/hotels/roha_gal3.jpg", "resort lounge area", "hotel lounge", "image"),
    ("assets/images/hotels/roha_gal4.jpg", "mountain view balcony", "scenic balcony", "image"),
    
    # Restaurants
    ("assets/images/restaurants/ben_abeba_gal1.jpg", "restaurant patio view", "outdoor dining", "image"),
    ("assets/images/restaurants/ben_abeba_gal2.jpg", "ethiopian food plate", "african food", "image"),
    ("assets/images/restaurants/habesha_2000_gal1.jpg", "traditional ethiopian dance", "cultural performance", "image"),
    ("assets/images/restaurants/habesha_2000_gal2.jpg", "ethiopian food platter", "meat platter", "image"),
    ("assets/images/restaurants/lucy_restaurant_gal1.jpg", "cozy restaurant lighting", "restaurant interior night", "image"),
    ("assets/images/restaurants/lucy_restaurant_gal2.jpg", "african restaurant dish", "fancy food plating", "image"),
    
    # Videos
    ("assets/videos/feed_v4.mp4", "ethiopian coffee pouring", "coffee brewing", "video"),
    ("assets/videos/feed_v5.mp4", "cultural festival dance", "african dance celebration", "video"),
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

print("Fetched additional items")
