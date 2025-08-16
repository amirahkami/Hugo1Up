#!/bin/bash

set -e

if [ ! -f hugo.toml ]; then
    echo "🚀 Initializing new Hugo site..."
    hugo new site . --force

    echo "🎨 Adding hello-friend-ng theme..."
    git init
    git submodule add https://github.com/rhazdon/hugo-theme-hello-friend-ng.git themes/hello-friend-ng

    echo "⚙️  Applying default configuration..."
    cp /hugo.toml.example ./hugo.toml

    echo "📁 Creating content structure..."
    mkdir -p content/contact

    echo "🏠 Creating homepage..."
    cp /index.md.example content/_index.md

    echo "📄 Creating contact page..."
    cp /contact.md.example content/contact/_index.md

    echo "✅ Hugo site initialization complete!"
else
    echo "📦 Existing Hugo site detected. Skipping initialization."
fi

echo "🚀 Starting Hugo development server..."

hugo server \
  --bind=0.0.0.0 \
  --baseURL=http://localhost:1313 \
  --buildDrafts \
  --buildFuture \
  --disableFastRender \
  --environment development \
  --minify \
  --cleanDestinationDir \
  --logLevel info
