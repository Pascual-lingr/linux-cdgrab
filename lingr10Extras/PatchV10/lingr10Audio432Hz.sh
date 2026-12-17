#!/bin/bash

# lingr10Audio432Hz.sh v_0.1
# Pascual Martínez Cruz GPL v2

# Conversión de sonido a la frecuencia de 432 Hz
# Ejem: sox song.wav song_432Hz.wav pitch -31.77

presskey(){
echo " "
echo "$lingr10Audio432Hz_MSG1"
read XXXXXXXX
}

cabecera(){
echo -e "${COLOR_DEL_INTERFAZ}${FONDO_INTERFAZ}"
clear

echo "$lingr10Audio432Hz_MSG2"
echo "$lingr10Audio432Hz_MSG3"
echo "$lingr10Audio432Hz_MSG2"
echo ""
}

### DE LINUX-CDGRAB 1.0 (archivo lcdgrabAPP-SYS.sh)

# pobten_cadena
#
# Obtiene la ruta de un directorio, etiquetas de CD/DVD...
# Obtiene una cadena de caracteres, muestra los mensajes pasados
# por parámetros en el interfaz de usuario.
# Llamada: obten_cadena "texto_cadena1" "texto_cadena2"

pobten_cadena(){

typeset local obten_cadena_MSG1
typeset local obten_cadena_MSG2

placadena=""

obten_cadena_MSG1=$1
obten_cadena_MSG2=$2

case $UD in
0)
    dialog --title "$obten_cadena_MSG1" --backtitle "-++ LINUX-CDGRAB 1.0 ++-" --no-cancel --ok-label "OK" --inputbox "$obten_cadena_MSG2" 8 60 2> $D_LINUXCDGRAB/lcdgrabcadena.$$
    placadena=`cat $D_LINUXCDGRAB/lcdgrabcadena.$$`  
;;

1)
    cabecera
    echo $obten_cadena_MSG2
    read placadena
    echo " "
;;

2)
    placadena=$(zenity --width=900 --height=100 --title="$lingr10Audio432Hz_MSG3" --entry --text="$obten_cadena_MSG2")
;;

3)
    placadena=$(kdialog --title="$lingr10Audio432Hz_MSG3" --inputbox "$obten_cadena_MSG2" --geometry=700x500)
;;

esac

export placadena

rm -rf $D_LINUXCDGRAB/lcdgrabcadena.$$ &> /dev/null

}

# pinta_mensaje
#
# Notifica con dialog, zenity o en texto
# el mensaje de texto recibido como parametro.
# Debe espacificarsele el color para el 
# mensaje de texto.
# Usar: pinta_mensaje $color $cadena

pinta_mensaje(){

msged=$(echo $@| cut -d' ' -f 2-)

case $UD in
	0)
		dialog --backtitle "$lingr10Audio432Hz_MSG3" --msgbox "$msged" 9 50
		echo -e "${COLOR_DEL_INTERFAZ}${FONDO_INTERFAZ}"
	;;

	1)
		echo -e "$@ ${COLOR_DEL_INTERFAZ}${FONDO_INTERFAZ}"
		read xxxxxxsss
	;;

	2)
		if test ${C_FA} == $1;then
			zenity --title="$lingr10Audio432Hz_MSG3" --error --text="$msged" --width=900 --height=100
		else
			zenity --title="$lingr10Audio432Hz_MSG3" --info --text="$msged" --width=900 --height=100
		fi
	;;

	3)
		if test ${C_FA} == $1;then
			kdialog --title="ERROR" --error "$msged" --geometry=700x500
		else
			kdialog --title="ERROR" --msgbox "$msged" --geometry=700x500
		fi
	;;

esac

}

#### FIN

#	#################### PROGRAMA PRINCIPAL ####################

if test -z $D_LINUXCDGRAB;then
	export D_LINUXCDGRAB="/usr/share/linux-cdgrab"
fi

if test -z $IDIOM;then
	export IDIOM=".defecidiom"
fi

# Expande el fichero de idioma

source ${D_LINUXCDGRAB}/lcdgrabAPI_idiom/${IDIOM}/lcdgrabparches_idiom/lingr10Audio432Hz.idiom || exit $?

pobten_cadena "$lingr10Audio432Hz_MSG3" "$lingr10Audio432Hz_MSG4"
audiodir=$placadena

cabecera

if test -d $audiodir && ! test -z $audiodir;then

	echo "$lingr10Audio432Hz_MSG5"
	echo ""
	
	for cancionorig in $audiodir/*.[Ww][Aa][Vv];do
		cancionconv="$(echo $cancionorig | sed -e 's/.[Ww][Aa][Vv]/_432Hz.wav/g')"

		echo "$lingr10Audio432Hz_MSG6: sox $cancionorig $cancionconv pitch -31.77"

		if sox $cancionorig $cancionconv pitch -31.77;then
			echo -e "${C_OK}$lingr10Audio432Hz_MSG7${COLOR_DEL_INTERFAZ}${FONDO_INTERFAZ}"
		else
			echo -e "${C_FA}$lingr10Audio432Hz_MSG8${COLOR_DEL_INTERFAZ}${FONDO_INTERFAZ}"
		fi
	done
	
	presskey
	
else
	pinta_mensaje "${C_FA}" "$lingr10Audio432Hz_MSG9"
fi


