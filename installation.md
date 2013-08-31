
You can install nginx+naxsi either from packages (available from official repositories on debian, freebsd, netbsd) or directly from source.

As Nginx does not yet support runtime module loading, lot of people will choose compiling from source to avoid package maintainers delay.


====== Installation from packages ======

Packages are available for NetBSD, FreeBSD and Debian.

<code>
# apt-get install nginx-naxsi

# freebsd install

# netbsd install
</code>

====== Installation from source ======

Naxsi is working with all Nginx versions superior to 0.8.X, except nginx-1.1.12.

To install it from source, we need to fetch both nginx and naxsi sources.

<code>
wget http://nginx.org/download/nginx-x.x.xx.tar.gz
wget http://naxsi.googlecode.com/files/naxsi-x.xx.tar.gz
tar xvzf nginx-x.x.xx.tar.gz 
tar xvzf naxsi-x.xx.tar.gz
cd nginx-x.x.xx/
</code>

[install libpcre (and libssl if you want https, along with zlib for gzip support) libs with your favorite package manager, naxsi relies on it for regex]

<code>
./configure --add-module=../naxsi-x.xx/naxsi_src/ [add/remove your favorite/usual options]
make
make install
</code>


my personal "building" options being here :

<code>
./configure --conf-path=/etc/nginx/nginx.conf --add-module=../naxsi-x.xx/naxsi_src/ \
--error-log-path=/var/log/nginx/error.log --http-client-body-temp-path=/var/lib/nginx/body \
--http-fastcgi-temp-path=/var/lib/nginx/fastcgi --http-log-path=/var/log/nginx/access.log \
--http-proxy-temp-path=/var/lib/nginx/proxy --lock-path=/var/lock/nginx.lock \
--pid-path=/var/run/nginx.pid --with-http_ssl_module \
--without-mail_pop3_module --without-mail_smtp_module \
--without-mail_imap_module --without-http_uwsgi_module \
--without-http_scgi_module --with-ipv6 --prefix=/usr
</code>

**/!\ IMPORTANT /!\**

You need to remember this if you are new to Nginx compilation :

NGINX will decide the order of modules according the order of the module's directive in nginx's ./configure. So, no matter what (except you really know what you are doing) put naxsi first in your ./configure.

If you don't do so, you might run into various problems, from random / unpredictable behaviors to non-effective WAF.
