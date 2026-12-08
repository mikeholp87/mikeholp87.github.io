#!/usr/bin/env bash
# Build _site/ from curated featured apps + public repositories.
# /users/<owner>/repos only returns public repos, so private ones cannot leak.
set -euo pipefail
cd -- "$(dirname -- "$0")"

owner=${OWNER:-mikeholp87}
mkdir -p _site

repos=$(gh api --paginate "users/$owner/repos?per_page=100&sort=pushed" |
	jq -s --arg self "$owner.github.io" '
		add
		| map(select(
			.fork == false
			and .archived == false
			and .name != $self
			and (.name | IN(
				".github",
				"mikeholp87",
				"nextjs-boilerplate",
				"next-js-saas-starter",
				"nextjs-ai-chatbot",
				"subscription-starter",
				"empathic-voice-interface-starter",
				"finwise-saas-landing-page",
				"morphic-ai-answer-engine-generative-ui",
				"morphic-ai-answer-engine-generative-ui-1",
				"winget-pkgs"
			) | not)
		))
		| sort_by(.pushed_at) | reverse')

pages='{}'
for name in $(jq -r '.[] | select(.has_pages) | .name' <<<"$repos"); do
	url="https://$owner.github.io/$name/"
	if [[ $(curl -s -o /dev/null -w '%{http_code}' -L --max-time 12 "$url") == 200 ]]; then
		pages=$(jq -c --arg n "$name" --arg u "$url" '. + {($n): $u}' <<<"$pages")
	fi
done

# Featured apps ordered for search demand + portfolio strength.
featured=$(cat <<'EOF'
[
  {
    "name": "Tasky",
    "href": "https://mikeholp87.github.io/Tasky/",
    "img": "https://mikeholp87.github.io/Tasky/assets/overview-dark-720.webp",
    "alt": "Tasky open source task manager and system monitor for Linux and Windows",
    "blurb": "Fast, private Linux and Windows task manager with live CPU, memory, disk and network graphs. No telemetry.",
    "tags": ["task manager", "system monitor", "Rust", "Tauri"]
  },
  {
    "name": "Luma Launcher",
    "href": "https://mikeholp87.github.io/Luma-Launcher/",
    "img": "https://mikeholp87.github.io/Luma-Launcher/assets/palette-dark-680.webp",
    "alt": "Luma Launcher keyboard-driven Linux application launcher",
    "blurb": "Keyboard-driven Linux app launcher with fuzzy search, favorites, calculator and web search keywords.",
    "tags": ["luma launcher", "app launcher", "GTK4", "Rust"]
  },
  {
    "name": "Restic Studio",
    "href": "https://mikeholp87.github.io/Restic-Studio/",
    "img": "https://mikeholp87.github.io/Restic-Studio/assets/backup-dark-640.webp",
    "alt": "Restic Studio open source Restic GUI for Linux backups",
    "blurb": "Native Restic GUI for Linux: encrypted backups, snapshot browsing and restores without the command line.",
    "tags": ["restic gui", "backup", "GTK4", "Linux"]
  },
  {
    "name": "Disk Atlas",
    "href": "https://mikeholp87.github.io/disk-atlas/",
    "img": "https://mikeholp87.github.io/disk-atlas/assets/shot-a-640.webp",
    "alt": "Disk Atlas Linux disk usage analyzer with sunburst view",
    "blurb": "Linux disk usage analyzer with sunburst and treemap views, largest files and read-only background scans.",
    "tags": ["disk usage analyzer", "linux", "egui", "Rust"]
  },
  {
    "name": "Update Forge",
    "href": "https://mikeholp87.github.io/update-forge/",
    "img": "https://mikeholp87.github.io/update-forge/assets/dashboard-dark.png",
    "alt": "Update Forge open source software updater for Windows and Linux",
    "blurb": "Open source software updater for Windows 11 and Linux via WinGet, apt, Flatpak, Snap and npm. No accounts.",
    "tags": ["software updater", "WinGet", "Windows", "Linux"]
  },
  {
    "name": "Aegis VPN",
    "href": "https://mikeholp87.github.io/aegis-vpn/",
    "img": "https://mikeholp87.github.io/aegis-vpn/screenshot.webp",
    "alt": "Aegis VPN open source WireGuard client for Linux",
    "blurb": "Open source WireGuard client for Linux with verified kill switch plus DNS and IPv6 leak checks.",
    "tags": ["WireGuard", "VPN client", "Tauri", "Rust"]
  }
]
EOF
)

featured_html=$(jq -r '
	.[] |
	"<a class=\"feature\" href=\"\(.href)\">"
	+ "<img src=\"\(.img)\" alt=\"\(.alt)\" width=\"640\" height=\"400\" loading=\"lazy\">"
	+ "<div class=\"feature-body\"><h3>\(.name)</h3>"
	+ "<p>\(.blurb)</p>"
	+ "<div class=\"tags\">"
	+ (.tags | map("<span class=\"tag\">\(.)</span>") | join(""))
	+ "</div></div></a>"
' <<<"$featured")

cards=$(jq -r --argjson pages "$pages" '.[] | ($pages[.name] // null) as $site
	| "<article class=\"card\"><h3><a href=\"\($site // .html_url)\">\(.name | @html)</a></h3>"
	+ "<p>\((.description // "No description yet." ) | @html)</p>"
	+ "<footer>\(if .language then "<span class=\"lang\">\(.language | @html)</span>" else "" end)"
	+ "\(if .stargazers_count > 0 then "<span>★ \(.stargazers_count)</span>" else "" end)"
	+ "\(if $site then "<a href=\"\(.html_url)\">GitHub</a>" else "" end)"
	+ "\(if (.homepage // "") != "" and (.homepage != $site) and (.homepage | test("^https?://")) then "<a href=\"\(.homepage | @html)\">Website</a>" else "" end)"
	+ "<span class=\"when\">Updated \(.pushed_at[:10])</span></footer></article>"' <<<"$repos")

software_ld=$(jq -c '
	[
		.[] | {
			"@type": "SoftwareApplication",
			"name": .name,
			"url": .href,
			"description": .blurb,
			"applicationCategory": "DesktopApplication",
			"operatingSystem": "Linux, Windows",
			"offers": {"@type": "Offer", "price": "0", "priceCurrency": "USD"}
		}
	]
' <<<"$featured")

jsonld=$(jq -nc --argjson apps "$software_ld" '
{
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "WebSite",
      "@id": "https://mikeholp87.github.io/#website",
      "url": "https://mikeholp87.github.io/",
      "name": "Mike Holp — Open Source Desktop Apps",
      "description": "Free open-source Linux and Windows desktop apps by Mike Holp.",
      "publisher": {"@id": "https://mikeholp87.github.io/#person"}
    },
    {
      "@type": "Person",
      "@id": "https://mikeholp87.github.io/#person",
      "name": "Mike Holp",
      "url": "https://mikeholp87.github.io/",
      "jobTitle": "Open source desktop app developer",
      "address": {"@type": "PostalAddress", "addressLocality": "Koh Samui", "addressCountry": "TH"},
      "sameAs": [
        "https://github.com/mikeholp87",
        "https://www.ai-automation-station.com/",
        "https://www.youtube.com/@ai-automation-station",
        "https://www.linkedin.com/in/mikeholp",
        "https://x.com/mikeholp",
        "https://www.tubeanalytics.net/",
        "https://www.visiscan.app/"
      ]
    },
    {
      "@type": "ItemList",
      "name": "Featured open source desktop apps",
      "itemListElement": [
        $apps | to_entries[] | {
          "@type": "ListItem",
          "position": (.key + 1),
          "item": .value
        }
      ]
    },
    {
      "@type": "FAQPage",
      "mainEntity": [
        {
          "@type": "Question",
          "name": "What open source Linux desktop apps does Mike Holp build?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "Tasky, Luma Launcher, Restic Studio, Disk Atlas, ExtentPilot, Strata Editor, Update Forge, Aegis VPN, LedgerFlow and related private desktop tools for Linux and Windows."
          }
        },
        {
          "@type": "Question",
          "name": "Is there an open source Restic GUI for Linux?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "Yes. Restic Studio is a native GTK4 Restic GUI for encrypted Linux backups, snapshot browsing and restores without the command line."
          }
        },
        {
          "@type": "Question",
          "name": "What is Luma Launcher?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "Luma Launcher is a keyboard-driven Linux application launcher with fuzzy search, favorites, a calculator and web search keywords, built with Rust and GTK4."
          }
        },
        {
          "@type": "Question",
          "name": "Is there a free open source software updater for Windows and Linux?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "Update Forge finds outdated apps and updates them through WinGet, apt, Flatpak, Snap and npm with no telemetry and no accounts."
          }
        },
        {
          "@type": "Question",
          "name": "Do these apps collect telemetry?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "No. The desktop apps are designed to stay private with no telemetry by design. Check each repository README for project-specific details."
          }
        },
        {
          "@type": "Question",
          "name": "How do I install the apps on Debian or Ubuntu?",
          "acceptedAnswer": {
            "@type": "Answer",
            "text": "Add the signed apt repository at mikeholp87.github.io/apt once, then install packages such as tasky, luma-launcher, updateforge, strata-editor and restic-studio with apt."
          }
        }
      ]
    }
  ]
}')

jsonld_tag="<script type=\"application/ld+json\">${jsonld}</script>"

count=$(jq length <<<"$repos")
shopt -u patsub_replacement 2>/dev/null || true
page=$(<template.html)
page=${page//@JSONLD@/$jsonld_tag}
page=${page//@FEATURED@/$featured_html}
page=${page//@COUNT@/$count}
page=${page//@CARDS@/$cards}
printf '%s\n' "$page" >_site/index.html

{
	echo '<?xml version="1.0" encoding="UTF-8"?>'
	echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'
	echo "<url><loc>https://$owner.github.io/</loc><changefreq>daily</changefreq><priority>1.0</priority></url>"
	echo "<url><loc>https://$owner.github.io/#featured</loc><changefreq>weekly</changefreq><priority>0.9</priority></url>"
	echo "<url><loc>https://$owner.github.io/#faq</loc><changefreq>monthly</changefreq><priority>0.7</priority></url>"
	jq -r --arg host "https://$owner.github.io" '
		to_entries[]
		| "<url><loc>\(.value)</loc><changefreq>weekly</changefreq><priority>0.8</priority></url>"
	' <<<"$pages"
	echo '</urlset>'
} >_site/sitemap.xml

printf 'User-agent: *\nAllow: /\n\nSitemap: https://%s.github.io/sitemap.xml\n' "$owner" >_site/robots.txt

cat >_site/llms.txt <<EOF
# Mike Holp

> Open-source Linux and Windows desktop apps that stay private: no telemetry, no required accounts.

Mike Holp builds free desktop utilities in Rust, Tauri, GTK4, Qt and C#, documents the builds on AI Automation Station, and ships signed apt packages for Debian and Ubuntu.

## Featured apps
- [Tasky](https://mikeholp87.github.io/Tasky/): private task manager and system monitor for Linux and Windows
- [Luma Launcher](https://mikeholp87.github.io/Luma-Launcher/): keyboard-driven Linux app launcher
- [Restic Studio](https://mikeholp87.github.io/Restic-Studio/): open source Restic GUI for Linux backups
- [Disk Atlas](https://mikeholp87.github.io/disk-atlas/): Linux disk usage analyzer with sunburst and treemap views
- [Update Forge](https://mikeholp87.github.io/update-forge/): open source software updater for Windows and Linux
- [Aegis VPN](https://mikeholp87.github.io/aegis-vpn/): WireGuard client with kill switch and leak checks
- [Strata Editor](https://mikeholp87.github.io/strata-editor/): native Markdown and code editor (C++20 / Qt 6)
- [LedgerFlow](https://mikeholp87.github.io/ledgerflow/): offline-first budgeting for Linux and Windows

## Install
- [Apt repository](https://mikeholp87.github.io/apt/): signed packages for Tasky, Luma Launcher, Update Forge, Strata Editor and Restic Studio

## More
- [GitHub profile](https://github.com/mikeholp87)
- [AI Automation Station guides](https://www.ai-automation-station.com/guides.html)
- [TubeAnalytics](https://www.tubeanalytics.net/)
- [VisiScan](https://www.visiscan.app/)
- [Sponsor](https://github.com/sponsors/mikeholp87)
EOF

if compgen -G "indexnow/*.txt" >/dev/null; then
	cp indexnow/*.txt _site/
fi

echo "Built _site/index.html with $count curated repositories and featured apps"
