# https://hub.docker.com/layers/library/clojure/temurin-21-tools-deps-alpine/images/sha256-286167db68665fcec137c590b2fe8f8fad34e8bb7efd009054e683a683e556d2
FROM clojure:temurin-21-tools-deps-alpine@sha256:286167db68665fcec137c590b2fe8f8fad34e8bb7efd009054e683a683e556d2

# https://github.com/reviewdog/reviewdog/blob/master/CHANGELOG.md#v0210---2025-09-03
ENV REVIEWDOG_VERSION=v0.21.0

RUN wget -O - -q https://raw.githubusercontent.com/reviewdog/reviewdog/master/install.sh| sh -s -- -b /usr/local/bin/ ${REVIEWDOG_VERSION}

COPY lint.sh /lint.sh

ENTRYPOINT ["bash", "/lint.sh"]
