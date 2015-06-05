You can install nginx+naxsi either from packages (available from official repositories on debian, freebsd, netbsd) or directly from source.
As Nginx does not yet support runtime module loading, lot of people will choose compiling from source to avoid package maintainers delay.

# Installation from packages

Packages are available for NetBSD, FreeBSD and Debian.

# Installation from source

Naxsi should be working with all Nginx versions superior to 0.8.X.
To install it from source, we need to fetch both nginx and naxsi sources.

```
wget http://nginx.org/download/nginx-x.x.xx.tar.gz
wget https://github.com/nbs-system/naxsi/archive/xxx.tar.gz
tar xvzf nginx-x.x.xx.tar.gz 
tar xvzf naxsi-x.xx.tar.gz
cd nginx-x.x.xx/
```

You can now verify naxsi code source (thanks @quantumpacket for suggestion). Tags are signed with the following key : [0x251A28DE2685AED4]( https://pgp.mit.edu/pks/lookup?op=get&search=0x251A28DE2685AED4 ).

Install libpcre (and libssl if you want https, along with zlib for gzip support) libs with your favorite package manager, naxsi relies on it for regex.
 
```
./configure --add-module=../naxsi-x.xx/naxsi_src/ [add/remove your favorite/usual options]
make
make install
```

My personal "building" options being here :

```
./configure --conf-path=/etc/nginx/nginx.conf --add-module=../naxsi-x.xx/naxsi_src/ \
--error-log-path=/var/log/nginx/error.log --http-client-body-temp-path=/var/lib/nginx/body \
--http-fastcgi-temp-path=/var/lib/nginx/fastcgi --http-log-path=/var/log/nginx/access.log \
--http-proxy-temp-path=/var/lib/nginx/proxy --lock-path=/var/lock/nginx.lock \
--pid-path=/var/run/nginx.pid --with-http_ssl_module \
--without-mail_pop3_module --without-mail_smtp_module \
--without-mail_imap_module --without-http_uwsgi_module \
--without-http_scgi_module --with-ipv6 --prefix=/usr
```

# IMPORTANT

You need to remember this :
NGINX will decide the order of modules according the order of the module's directive in nginx's `./configure`. So, no matter what (except you really know what you are doing) put naxsi first in your `./configure`.

If you don't do so, you might run into various problems, from random / unpredictable behaviors to non-effective WAF.