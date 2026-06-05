# CNN_Dataset

Flujo base para generar ruido de chorro sintético en MATLAB y procesarlo en Python con Acoular en ejecución headless para clúster HPC.

## Estructura del repositorio

```text
/matlab
  generate_jet_noise.m
/python_cluster
  process_array.py
/config
  array_mesh.xml
/data                # reservado para datasets generados (ignorado por Git)
```

## Componentes

### 1) MATLAB: `matlab/generate_jet_noise.m`
Genera una señal pseudoaleatoria multicanal reproducible (`rng`) y la exporta a HDF5 usando `h5create` + `h5write`.
Incluye el atributo `sample_rate` en el dataset `/time_data`, requerido para ingestión en Acoular.

Uso típico en MATLAB:

```matlab
generate_jet_noise('data/jet_noise_case01.h5', 200000, 51200, 64, 42)
```

### 2) Python headless: `python_cluster/process_array.py`
Carga el HDF5 con `TimeSamples`, lee la geometría de micrófonos desde `config/array_mesh.xml`, construye una `RectGrid` 3D, ejecuta `BeamformerBase` y guarda la salida final en `.npy`.

Ejemplo de ejecución:

```bash
python python_cluster/process_array.py \
  --input-h5 /tmp/workspace/Jonmoren/CNN_Dataset/data/jet_noise_case01.h5 \
  --mic-xml /tmp/workspace/Jonmoren/CNN_Dataset/config/array_mesh.xml \
  --output-npy /tmp/workspace/Jonmoren/CNN_Dataset/data/beamformer_case01.npy \
  --freq 4000 --octave 1
```

## Política de datos

La carpeta `/data` está destinada únicamente a artefactos de ejecución (`.mat`, `.h5`, `.npy`) y se mantiene fuera de Git mediante `.gitignore`.
