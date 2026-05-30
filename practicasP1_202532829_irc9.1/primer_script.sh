#!/bin/bash
#obtener lista de directorios en el nivel superior
directorio=$(ls ../)
peso=$(df -h | awk 'NR==2 {print $4}' | sed 's/G//')

echo "Directorio: $directorio"
echo "Espacio disponible: $peso GB"


if (( $(echo "$peso > 5" | bc -1) )); then
   mkdir -p primer_carpeta
   touch primer_carpeta/primer_archivo
   echo "$directorio" > primer_carpeta/primer_archivo
elif (( $(peso == 11" | bc -1) )); then
    echo "se tiene espacion suficiente, pero queremos poner un elif en la condicion"
else
    echo "sin espacio suficiente"
fi

cd ../
for i in $directorio; do
   echo "contenido de $i:"
   ls -larth "$i"
   du -sh "$i"
done
