# Basic Setup

### Architecture of naxsi configuration

  * **http {}** level : `include naxsi_core.rules`
  * **server {}** level : 
    * [Dynamic modifiers](runtime-modifiers)
  * **location {}** level :
    * [Enabled/Disabled directives](directives#secrulesenabled)
    * [LearningMode-related directives](directives#learningmode)
    * [Whitelists](whitelists-bnf)
    * [CheckRules](checkrules-bnf)
    * [RequestDenied](requestdenied-bnf)
  * **location /RequestDenied**
    * return HTTP error code, post-processing ...



    