coclass'genpswd'
coinsert'jhs'

HBS=:  0 : 0
        jhclose''                      NB. menu with close 
        jhdemo'generate password'
'pswd'  jhtext ''
        jhhr                           NB. html horizonatal rule
'len'   jhspan'length: ',":length
'gn*up' jhb'▲'                         NB. button to increase length
'gn*dn' jhb'▼'
'epy'   jhspan'entropy: '
        jhbr                           NB. html line break
'gn*sp' jhchk'%^& etc';0
'gn*uc' jhchk'uppercase';0
'gn*di' jhchk'digits';0
        jhbr
'gn'    jhb'generate'
'copy'  jhb'copy to clipboard'
        jhhr
        jhdiv'modeled after J602 app - J wiki (User:Andrew_Nikitin/Literate)'
)

length=: 10 NB. chars in password

NB. return pswd;entropy
gen=:{{
'lc uc di sp'=. (26}.Alpha_j_);(26{.Alpha_j_);'0123456789';'~!@#$%^&*()-=_+'
sud=. ;0".each getvs'gn*sp gn*uc gn*di' NB. sp uc di values from event
a=. lc,;sud#sp;uc;di                    NB. valid pswd chars
(a {~ ? length##a);<<.length*2^.#a
}}

ev_gn_click=: {{
length=: 10>.30<.length+('up'-:getv'jsid')-'dn'-:getv'jsid'
'p e'=. gen''
len=. 'set len  *length: ',":length
psw=. 'set pswd *',p
epy=. 'set epy  *entropy: ',":e
jhrcmds  len;psw;epy
}}

ev_create=: {{ jhrcmds '' }}

ev_copy_click=:{{ jhrcmds'copy *',getv'pswd' }}

CSS=: 0 : 0
#pswd{color:red;}
)
