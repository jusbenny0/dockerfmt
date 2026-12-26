FROM alpine
RUN <<-EOF
	set -e
	cat >app.conf <<CONF
	[app]
	debug = false
	CONF
	echo done
EOF
