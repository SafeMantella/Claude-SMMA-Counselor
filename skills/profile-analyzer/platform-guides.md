# Platform Guides — What to Fetch and Where to Look

## Instagram

**Public URL:** `https://www.instagram.com/{username}/`

**What's visible without login:**
- Profile picture, bio, link in bio
- Post count, follower count, following count (on page HTML)
- Last 12 posts thumbnails
- Highlights covers and titles

**Known limitations:**
- Instagram aggressively blocks scrapers since 2023
- Most JSON endpoints (`?__a=1`) now return empty or redirect to login
- Fetch may return a login wall — if so, use DuckDuckGo instead

**DuckDuckGo fallback queries:**
- `site:instagram.com/{username}` — indexed posts
- `"{username}" instagram followers engagement` — third-party stats
- `"{username}" instagram` — news, mentions, interviews

**Third-party stats sites to fetch:**
- `https://socialblade.com/instagram/user/{username}`
- `https://hypeauditor.com/instagram/{username}` (limited free data)

---

## TikTok

**Public URL:** `https://www.tiktok.com/@{username}`

**What's visible:**
- Bio, follower count, following, likes total
- Last ~30 videos with thumbnails, view counts
- Pinned videos
- Link in bio (if added)

**Tips:**
- TikTok returns more public data than Instagram
- View count on videos is a strong engagement signal
- Look for consistency in views — sudden drops signal algo issues

**DuckDuckGo queries:**
- `site:tiktok.com/@{username}` — indexed videos
- `"{username}" tiktok viral` — find breakout content

---

## YouTube

**Public URL:** `https://www.youtube.com/@{handle}` or `https://www.youtube.com/channel/{id}`

**What's visible:**
- Subscriber count (sometimes hidden by creator)
- About tab: description, links, join date
- Videos tab: titles, thumbnails, view counts, upload dates
- Community tab (if enabled)

**oEmbed API (free, no key):**
`https://www.youtube.com/oembed?url=https://www.youtube.com/watch?v={video_id}&format=json`
Returns: title, author name, thumbnail URL

**Tips:**
- Sort by "Most Popular" to identify best content
- Check upload frequency from dates on video list
- Description keyword density signals SEO strategy

---

## Twitter / X

**Nitter mirrors (no auth needed):**
- `https://nitter.poast.org/{username}`
- `https://nitter.net/{username}` (may be down)
- `https://xcancel.com/{username}`

Try multiple mirrors — availability varies.

**What's visible on Nitter:**
- Bio, location, join date
- Follower / following counts
- Recent tweets with likes, retweets, replies
- Pinned tweet

**DuckDuckGo fallback:**
- `site:x.com/{username}` or `site:twitter.com/{username}`
- `"{username}" twitter reach engagement`

---

## LinkedIn

**Public URLs:**
- `https://www.linkedin.com/in/{slug}` — personal profile
- `https://www.linkedin.com/company/{slug}` — company page

**What's visible without login:**
- Name, headline, summary (first 3 lines)
- Experience summary
- Education
- Follower count on company pages

**Limitations:**
- LinkedIn redirects most content to login wall
- Google/DuckDuckGo cache is the best source

**Best approach:**
1. DuckDuckGo: `site:linkedin.com/in/{slug}` — get Google's cached version
2. DuckDuckGo: `"{full name}" linkedin` — find mentions
3. Fetch `https://www.linkedin.com/in/{slug}` — may return partial data
