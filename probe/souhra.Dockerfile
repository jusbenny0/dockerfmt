FROM a
RUN echo a \
    b \
    c \
    'xyz' \
    && echo done
RUN <<-EOF
	echo a \
		b \
		c \
		'xyz' \
		&& echo mid
	cat <<CONF && echo \
		'q
		r' \
		&& echo last
	text
	CONF
EOF
RUN echo a \
    'p \
    q' \
    r && echo end
