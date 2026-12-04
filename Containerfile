FROM fedora:latest

USER root

RUN dnf install -y httpd shadow-utils

RUN mkdir /structure && chmod 777 /structure

RUN useradd -m collin

USER sync

RUN mkdir /structure/sync-work

USER nobody

RUN mkdir /structure/nobody-work

USER root

RUN echo "Containers are easy!" > /var/www/html/index.html

EXPOSE 80

ENTRYPOINT /usr/sbin/httpd -DFOREGROUND
