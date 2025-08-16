# Hugo Static Site Generator

One click up Hugo static site generator with the PaperMod theme.

## Prerequisites

- Docker
- Docker Compose

## Getting Started

1. Clone this repository
2. Build and start the container:
   ```bash
   docker-compose up --build
   ```
3. Access the site at: http://localhost:1313

## Project Structure

- `site/` - Hugo site content (auto-created on first run)
- `Dockerfile` - Docker configuration
- `docker-compose.yaml` - Docker Compose configuration
- `entrypoint.sh` - Initialization script (runs on container start)

## Development

- The site will automatically rebuild when you make changes to files in the `site/` directory
- Access the Hugo development server at http://localhost:1313

## Customization

- Edit `site/hugo.toml` for site configuration
- Add content in `site/content/`
- Customize the theme in `site/themes/PaperMod/`

## Building for Production

To build the static site:

```bash
docker-compose run --rm hugo --minify
```

The static files will be generated in `site/public/`.