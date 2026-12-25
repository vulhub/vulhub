FROM perl:5.40

LABEL maintainer="phithon <root@leavesongs.com>"

RUN set -ex \
    && cpanm --notest Plack \
    && cpanm --notest https://cpan.metacpan.org/authors/id/B/BI/BINGOS/Module-Load-0.36.tar.gz \
    && rm -rf /root/.cpanm

COPY app.psgi /app/app.psgi

WORKDIR /app
EXPOSE 5000

CMD ["plackup", "--host", "0.0.0.0", "--port", "5000", "/app/app.psgi"]
