rm -rf Images/*
mv ~/Downloads/naxsi-rules.zip .
unzip naxsi-rules.zip
mv diagram/*.png Images/
rm -rf diagram index.html
rm naxsi-rules.zip
