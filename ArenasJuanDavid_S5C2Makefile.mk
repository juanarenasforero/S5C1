datos: datos_py datos_cpp

# Python → genera datos.dat por redirección
datos_py:
	$(PYTHON) makedatos.py > datos.dat

# C++ → genera datos1.dat por redirección
datos_cpp: $(EXE)
	./$(EXE) > datos1.dat

# Compilar C++
$(EXE): $(CPP)
	$(CXX) $(CPP) -o $(EXE)

#---------------- GRAFICAS ----------------#

graficas:
	$(PYTHON) plotdatos.py
	$(PYTHON) plotdatos1.py

#---------------- PDF ----------------#

pdf:
	pdflatex resultados.tex

#---------------- LIMPIEZA ----------------#

clean:
	rm -f $(EXE) *.o *.pdf *.aux *.log datos.dat datos1.dat