# FISICAEV3: práctica de VR con OpenXR

Escena de realidad virtual hecha en Unity. Incluye una linterna que revela un texto oculto mediante un shader y una puerta física que se abre con la mano.

## Funciones

### 1. Shader interactivo: linterna
- El shader `Practica/TextoOculto` mantiene oculto el texto del panel.
- Al agarrar la linterna se enciende, y al soltarla se apaga.
- `Linterna.cs` envía al shader la posición, la dirección, el ángulo y el alcance de la luz. El texto solo aparece dentro del haz.

### 2. Joint: puerta
- La puerta usa un `Rigidbody` y un `Hinge Joint` con límites de -90° a 90°.
- Se abre agarrando el tirador, con `XR Grab Interactable` en modo Velocity Tracking para respetar la bisagra.

### 3. Integración en VR
- OpenXR y XR Interaction Toolkit, con el rig `XR Origin Hands (XR Rig)`.
- El shader incluye las macros de renderizado estéreo para verse en ambos ojos.

## Requisitos
- Unity 6.3 LTS (6000.3.23f1)
- XR Interaction Toolkit 3.5.1
- Windows
- Visor compatible con OpenXR, opcional si se usa el simulador

## Cómo probarlo

1. Clona el repositorio y ábrelo desde Unity Hub.
2. Abre la escena `SampleScene`.
3. Elige el modo:
   - **Sin visor:** activa `XR Interaction Simulator` en la Hierarchy. Los controles de teclado y ratón aparecen en pantalla.
   - **Con visor:** desactiva `XR Interaction Simulator` y conecta el visor.
4. Pulsa Play.
5. Agarra la linterna de la mesa y apunta al panel oscuro para leer el texto.
6. Agarra el tirador de la puerta y muévelo para abrirla.