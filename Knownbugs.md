Naxsi core :

  * Naxsi only parses GET/POST/PUT requests.
  * Naxsi supports a restricted kind of body content-type parsing : application/x-www-form-urlencoded, multipart/form-data, application/json. Other content-types are not supported.
  * Naxsi does not supports parsing of file bufferized to disk by nginx.