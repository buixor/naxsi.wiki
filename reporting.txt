[[nxutil]] can generate html reports with option -H :

<code>
nx_util.py -v3  -l /var/log/nginx/*error.log -H /var/www/html/report-1.6.2013.html
06/01/2013 03:16:32 Deleting old database :naxsi_sig
06/01/2013 03:16:32 List of files :['/var/log/nginx/nginx-blog.memze.ro_error.log']
06/01/2013 03:16:32 Importing file /var/log/nginx/nginx-blog.memze.ro_error.log
06/01/2013 03:16:50 Successful events :20711
06/01/2013 03:16:50 Filtered out events :0
06/01/2013 03:16:50 Non-naxsi lines :0
06/01/2013 03:16:50 Malformed lines :40237
06/01/2013 03:16:50 Incomplete lines :0
06/01/2013 03:16:50 Reunited lines :0
06/01/2013 03:16:55 End of db commit...
06/01/2013 03:16:55 Count (lines) success:20711
06/01/2013 03:16:55 Outputing HTML report to [/var/www/html/report-1.6.2013.html]
06/01/2013 03:16:56 No geoip, no map.
06/01/2013 03:16:56 Finished HTML report generation
</code>

HTML reports contains :

  * An history graph of events over time :
{{timeline.png}}
  * Hit repartition category :
{{camembert.png}}
  * Map of attackers (requires python-geoip)
{{map.png}}

You can use [[nxutil]]'s filters to generate specific reports (see [[nxutil]] manual for details) :

<code>
$ nx_util.py -f "date > lastweek"  -l /var/log/nginx/*error.log -H /var/www/html/report-1.6.2013.html
</code>

 