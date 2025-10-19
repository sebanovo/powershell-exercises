# cargar el windows forms solo durante la sesion 
# si se cierra la terminal se pierde lo cargado

Add-Type -AssemblyName System.Windows.Forms

[System.Windows.Forms.MessageBox]::Show("Hola mundo")