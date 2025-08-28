all:
	echo "available targets:"
	echo "  make reset"
	echo "  make init"

reset:
	docker stop nginx-certbot-nginx-1
	docker rm nginx-certbot-nginx-1
	rm -Rf data/certbot

init:
	if [ ! -f data/nginx/app.conf ]; then cp data/nginx/app-sample.conf data/nginx/app.conf; fi
	FQDN=`hostname -f` sed -i "s/example.org/${FQDN}/g" data/nginx/app.conf
	./init-letsencrypt.sh `hostname -f`

