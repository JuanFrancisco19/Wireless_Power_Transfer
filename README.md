# Wireless Power Transfer (WPT) System Design

Este proyecto consiste en el diseño, simulación y fabricación de un sistema de transferencia de energía inalámbrica de acoplamiento inductivo resonante, optimizado para la carga de baterías Li-Ion.

## 🚀 Características Técnicas
* [cite_start]**Topología del Transmisor:** Oscilador Royer Auto-Resonante (Push-Pull)[cite: 169].
* [cite_start]**Gestión de Carga (Receptor):** Basado en el IC LTC4120 con tecnología DHC (Dynamic Harmonization Control)[cite: 209].
* [cite_start]**Frecuencia de Operación:** ~130 kHz[cite: 23, 47].
* [cite_start]**Potencia de Salida:** 400mA (CC) / 4.2V (CV) para carga de batería[cite: 219].
* [cite_start]**Inductores Impresos (Planar Coils):** Diseño octogonal integrado en PCB (FR-4) para optimización de costes (<40€)[cite: 18, 35].

## 🛠️ Herramientas Utilizadas
* **Simulación:** LTspice (análisis de tanques resonantes y transitorios).
* **Diseño de Coils:** Altium Designer (geometrías planares).
* **Diseño de PCB:** KiCad (rutado completo y gestión de librerías).
* [cite_start]**Cálculos Matemáticos:** MATLAB (modelado de Factor de Calidad Q y ESR)[cite: 32].

## 📂 Estructura del Proyecto
* `/hardware`: Esquemas, layout y archivos de fabricación.
* `/simulation`: Modelos de validación en LTspice.
* `/matlab`: Scripts de cálculo de parámetros magnéticos.

## 📊 Resultados y Validación
[cite_start]El sistema fue validado en laboratorio, logrando una transferencia eficiente a distancias de 2mm a 20mm gracias al control de impedancia dinámico del LTC4120[cite: 17, 190].

### Visualización del Diseño
![PCB Layout](images/pcb_render.png)
[cite_start]*(Sugerencia: Inserta aquí una captura del layout de KiCad o una foto de las placas unidas por los separadores )*

### Simulación vs. Realidad
[cite_start]Se verificó que la frecuencia de resonancia real se mantiene cerca de los 130 kHz calculados, compensando las tolerancias de los componentes mediante el ajuste de la capacidad del tanque (270nF)[cite: 23, 59].

## 📄 Documentación
Para un análisis profundo de la metodología, el presupuesto y los protocolos de prueba, consulte el [Informe Final en PDF](docs/WPT_Final_Report.pdf).
