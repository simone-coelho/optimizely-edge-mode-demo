# Edge Mode Demo Pages

This repository contains demo pages for testing Optimizely Edge Agent's Edge Mode functionality.

## Pages

1. **index.html** - Control version (Purple theme)
2. **homepage-v1.html** - Variation A (Pink theme) 
3. **homepage-v2.html** - Variation B (Blue/Ocean theme)

## Visual Differences

Each page has distinct visual characteristics to make it immediately obvious which variation is being served:

- **Control**: Purple gradient, standard layout
- **Variation A**: Pink/Red gradient, animated elements, glowing badges
- **Variation B**: Blue/Cyan gradient, modern card layout, shine effects

## How Edge Mode Works

When Edge Mode is active:
1. User requests `/` (index.html)
2. Edge Agent intercepts the request
3. Makes a decision based on visitor ID
4. Fetches content from alternate URL (homepage-v1.html or homepage-v2.html)
5. Returns the variation content while keeping the original URL

## Setup Instructions

### 1. Deploy to GitHub Pages

```bash
# Create a new repository on GitHub
# Push these files to the repository
# Enable GitHub Pages in Settings > Pages
# Your pages will be available at: https://[username].github.io/[repo-name]/
```

### 2. Configure Optimizely Feature Flag

Create a feature flag with these variables:

```json
{
  "cdnVariationSettings": {
    "cdnExperimentURL": "/*",
    "cdnResponseURL": "https://[username].github.io/[repo-name]/homepage-v1.html",
    "forwardRequestToOrigin": "false",
    "cacheRequestToOrigin": "true",
    "cacheKey": "VARIATION_KEY",
    "isControlVariation": "false"
  }
}
```

### 3. Test Edge Mode

```bash
# Control (no Edge Mode)
curl https://your-edge-agent.workers.dev/

# With Edge Mode (forces variation)
curl https://your-edge-agent.workers.dev/ \
  -H "X-Optimizely-Forced-Decisions: {\"your-flag\":{\"variationKey\":\"on\"}}"
```

## Testing Checklist

- [ ] Control page loads directly
- [ ] Variation A loads via Edge Mode
- [ ] Variation B loads via Edge Mode  
- [ ] Visitor ID persists across requests
- [ ] Same URL shows different content based on bucketing
- [ ] Cache headers indicate HIT/MISS
- [ ] Debug info shows correct variation

## Debug Features

Each page includes:
- Current URL display
- Visitor ID from cookies
- Variation identifier
- Timestamp
- Visual theme indicator
- Console logging for debugging