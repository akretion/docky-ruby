FROM ruby:3.3.14

RUN mkdir -p /workspace

WORKDIR /workspace

# Node.js is required by locomotive and by many projects. Yarn classic is not
# packaged in Debian anymore, so it comes from npm.
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        gosu \
        nodejs \
        npm \
        vim \
    && npm install -g yarn@1.22.22 \
    && npm cache clean --force \
    && ln -s /usr/sbin/gosu /usr/local/bin/gosu \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY stack/entrypoint /usr/local/bin/entrypoint
COPY stack/bash_aliases /stack/bash_aliases

ENV LANG=C.UTF-8
ENTRYPOINT ["/usr/local/bin/entrypoint"]
EXPOSE 3000
EXPOSE 3333
