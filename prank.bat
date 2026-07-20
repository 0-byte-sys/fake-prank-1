@echo off
:: ============================================
:: Harmless "Abort, Retry, Ignore" style prank
:: Does NOT touch any files, settings, or data.
:: Just pops up a fake error box, then reveals
:: it was a joke. Safe to run and safe to delete.
:: ============================================

title System Error

mshta "javascript:var r=new ActiveXObject('WScript.Shell').Popup('Windows is not responding.\n\nClick Abort, Retry, or Ignore to continue.', 0, 'System Error', 2+16);close();"

ping -n 2 127.0.0.1 >nul

mshta "javascript:var r=new ActiveXObject('WScript.Shell').Popup('Windows needs to restart to recover from a critical error.\n\nUser intervention required.', 0, 'Critical Error', 2+16);close();"

ping -n 2 127.0.0.1 >nul

mshta "javascript:var r=new ActiveXObject('WScript.Shell').Popup('Relax, it was just a joke! No files were harmed. :)', 0, 'Just Kidding!', 0+64);close();"

exit