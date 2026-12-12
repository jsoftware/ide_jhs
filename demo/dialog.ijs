coclass'dialog'
coinsert'jhs'

HBS=: 0 : 0
jhclose '' NB. menu with close
jhdemo'dialog'
'b' jhb'dialog'
't' jhtext''

'dialog'jhdialog''
 'dialog_title'  jhhn 2
 'dialog_div'    jhdiv''
 'dialog_text'   jhtext''
 'dialog_cancel' jhb'cancel'
jhdialogz
)

ev_create=: {{jhrcmds ''}}

ev_b_click=: {{
c=.   <'set dialog_title *Abc'
c=. c,<'set dialog_div *enter some text'
c=. c,<'dialog dialog showmodal'
jhrcmds c
}}

ev_dialog_cancel_click=: {{jhrcmds'dialog dialog close'}}

ev_dialog_text_enter=: {{jhrcmds ('set t *',getv'dialog_text');'dialog dialog close'}}
