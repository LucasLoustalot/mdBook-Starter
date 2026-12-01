FROM rust:trixie AS builder

RUN cargo install mdbook --version 0.5.4
RUN cargo install mdbook-callouts --version 0.3.0
RUN cargo install mdbook-embedify --version 0.3.1
RUN cargo install mdbook-linkcheck2 --version 0.13.0
RUN cargo install mdbook-katex --version 0.10.0
RUN cargo install mdbook-mermaid --version 0.17.1

WORKDIR /md
COPY . .
RUN mdbook build


FROM httpd:2.4.71
COPY --from=builder /md/book/html/ /usr/local/apache2/htdocs/
EXPOSE 80