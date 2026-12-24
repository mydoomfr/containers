#!/usr/bin/env bash

# Bitnami's Dockerfile ignores VERSION: refuse an image whose tag would announce another version
PACKAGED_VERSION=$(docker inspect "$GOSS_IMAGE" --format '{{ range .Config.Env }}{{ println . }}{{ end }}' | sed -n 's/^APP_VERSION=//p')
EXPECTED_VERSION=$(docker inspect "$GOSS_IMAGE" --format '{{ index .Config.Labels "org.opencontainers.image.version" }}')

if [[ -z $PACKAGED_VERSION || $PACKAGED_VERSION != "$EXPECTED_VERSION" ]]; then
  echo "::error::The image contains version '${PACKAGED_VERSION}' but would be published as '${EXPECTED_VERSION}'"
  exit 1
fi
