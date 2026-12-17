FROM verdaccio/verdaccio@sha256:246ec50392b5c89f78fd1b8670d047d264ee1ea392963b1b970309e57ece8b5a
COPY config.yaml /opt/chef/config.yaml
COPY start.sh /opt/chef/start.sh
CMD ["sh", "/opt/chef/start.sh"]
