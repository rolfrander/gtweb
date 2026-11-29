# Hugo i utviklermodus med live reload.
#
# Bygg:  docker build -t gtweb-dev .
# Kjør:  docker run --rm -it -p 1313:1313 -v "$PWD":/src gtweb-dev
# Åpne:  http://localhost:1313/
#
# Hele katalogen mountes fra live filsystem, så endringer i content/, static/,
# themes/ og config.yaml fanges opp med en gang.
FROM hugomods/hugo:exts

WORKDIR /src

# enableGitInfo trenger git, og mountet repo eies av en annen bruker enn i containeren
RUN git config --system --add safe.directory /src

EXPOSE 1313

CMD ["hugo", "server", "--bind", "0.0.0.0", "--port", "1313", "--baseURL", "http://localhost:1313/", "--buildDrafts", "--buildFuture", "--poll", "700ms", "--disableFastRender"]
