
#!/bin/bash

checkCommand(){
	if  ! which "$1" >/dev/null 2>&1 ; then
		echo "[!] El comando $command  no existe"
		exit 0
	fi
}


binarios(){
	whereis -b $1
}

manPages(){
	whereis -m $1
	read -p "Ver pagina man? s/n " op
	if [[ "$op" == "n" ]]; then
		exit 1
	else
		man $1 || echo "No hay página de manual para $1"
	fi
}

sourceCode(){
	whereis -s $1
}

PathCommand(){
	echo "Ruta del comando $1: $(which $1)"
	whereis $1
}


commandVersion(){
	echo "Versión del comando $1:"
    $1 --version 2>/dev/null || $1 -v 2>/dev/null || echo "No se pudo obtener la versión"
}

PS3="Select Option: "

select opt in binarios manPages sourceCode PathCommand commandVersion  Salir
do
	#comprobation command
	read -p "Nombre del comando: " command
	checkCommand $command

	case $opt in
		"binarios")
			binarios $command
			;;
		"manPages")
			manPages $command
			;;
		"sourceCode")
			sourceCode $command
			;;
		"PathCommand")
			PathCommand $command
			;;
		"commandVersion")
			commandVersion $command
			;;
		"Salir")
			echo "Bye"
			exit 1
			;;
		*)
			echo "Opcion no encontrada"
			exit 1 
			;;
	esac
	echo "---------------------------------------------"
done


