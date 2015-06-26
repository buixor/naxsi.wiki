Naxsi core :

  * Naxsi only parses GET/POST/PUT requests.
  * Naxsi supports a restricted kind of body content-type parsing : application/x-www-form-urlencoded, multipart/form-data, application/json. Other content-types are not supported.
  * Naxsi does not support parsing of a file buffered to disk by nginx.
  * You can't use | caracter in your matchzone regular expressions.