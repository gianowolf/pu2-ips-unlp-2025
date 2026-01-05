# PU2 – Efectos digitales de Audio

Repositorio para el análisis numérico e implementación de efectos digitales de audio
correspondientes a la Práctica con Utilitario 2.

## Objetivo

- Analizar efectos de audio desde un punto de vista de sistemas LTI discretos.
- Validar numéricamente los resultados analíticos.
- Implementar efectos digitales aplicados a señales reales.

## Estructura

- `notebooks/` : un notebook por efecto (análisis y validación).
- `src/audiofx/` : implementaciones modulares reutilizables.
- `configs/` : parámetros de efectos y configuración general.
- `data/raw/` : señales de entrada.
- `data/out/` : salidas generadas (audio y figuras).

## Requisitos

- Python 3.12 recomendado

## Instalación

```bash
make install
make kernel
```

## Ejecución

```bash
make lab
```

## Instalacion manual del entorno

A continuación se indican los **comandos mínimos y ordenados** para ejecutar el proyecto **por primera vez** y abrir los notebooks, partiendo desde un sistema Ubuntu limpio y con el repositorio ya clonado o creado.

Se asume que el shell actual se encuentra en el directorio raíz del repositorio:

### 1) Verificar versión de Python

```bash
python3 --version
```

Debe ser **Python ≥ 3.10** (idealmente 3.12).
Si `python3` apunta a una versión antigua, usar explícitamente `python3.12`.


### 2) Crear entorno virtual

```bash
python3 -m venv .venv
```

```bash
source .venv/bin/activate
```

### 4) Actualizar `pip`

```bash
pip install --upgrade pip
```

### 5) Instalar dependencias

```bash
pip install -r requirements.txt
```

---

### 6) Registrar kernel de Jupyter para el proyecto

Esto permite seleccionar el entorno correcto dentro del notebook.

```bash
python -m ipykernel install --user --name pu2-audiofx --display-name "PU2 AudioFX"
```

---

## 7) Abrir Jupyter Lab

```bash
jupyter lab
```

Se abrirá el navegador con Jupyter Lab apuntando al directorio del repositorio.

---

## 8) Abrir el primer notebook

En el navegador:

```
notebooks/01_eco.ipynb
```

Y verificar que el kernel seleccionado sea:

```
PU2 AudioFX
```

---

## 9) Prueba rápida de entorno (recomendado)

Antes de comenzar el Eco, abrir:

```
notebooks/00_setup_sanity.ipynb
```

Y ejecutar una celda simple:

```python
import numpy as np
import scipy
import matplotlib.pyplot as plt

print("Entorno OK")
```

Si no hay errores, el entorno está correctamente configurado.

---

## Resumen rápido (copiable)

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
python -m ipykernel install --user --name pu2-audiofx --display-name "PU2 AudioFX"
jupyter lab
```

## Licencia

Este proyecto está bajo la Licencia MIT. Consulte el archivo LICENSE para más detalles.