JEKYLL_IMAGE ?= docker.io/jekyll/jekyll:pages
PREVIEW_PORT ?= 4000
PREVIEW_DIR ?= .jekyll-preview

.PHONY: preview build

# Serve the site locally with drafts and unpublished posts included.
preview:
	podman run --rm \
		--publish "127.0.0.1:$(PREVIEW_PORT):4000" \
		--publish "127.0.0.1:35729:35729" \
		--volume "$(CURDIR):/srv/jekyll:Z" \
		"$(JEKYLL_IMAGE)" \
		jekyll serve --host 0.0.0.0 --port 4000 --livereload --unpublished --destination "$(PREVIEW_DIR)"

# Render into the ignored preview directory without starting the server.
build:
	podman run --rm \
		--volume "$(CURDIR):/srv/jekyll:Z" \
		"$(JEKYLL_IMAGE)" \
		jekyll build --unpublished --destination "$(PREVIEW_DIR)"
