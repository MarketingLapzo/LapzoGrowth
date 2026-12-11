# Procesos de Marketing que se llevan con otras áreas

Corte: 11 de diciembre de 2026. Responsable del documento: Growth Marketing.

Aquí está, para cada proceso principal que Marketing comparte con otra área, quién hace qué, cuándo y dónde se consulta. Cada sección indica el estado: **operando**, **parcial** o **por definir**.

## Resumen

| # | Proceso | Áreas con las que se comparte | Frecuencia | Estado |
|---|---|---|---|---|
| 1 | De lead inbound a SQL | Ventas (SDRs y ejecutivos) | Diario | Operando; la regla de demo agendada está por definir |
| 2 | Motor semanal de outbound | Ventas (SDRs) | Semanal | Operando; falta medir de lote a venta |
| 3 | Reporte de demos, SQL y pipeline para Finanzas | Finanzas, Ventas | Mensual | Operando |
| 4 | Presupuesto e inversión de pauta | Finanzas, Dirección | Mensual | Operando |
| 5 | Reportes de Growth | Dirección, Ventas, Finanzas | Diario a semestral | Operando; destinatarios por definir |
| 6 | Webinars | Ventas, Customer Success, Diseño, panelistas | Por evento | Operando |
| 7 | Contenidos descargables | Ventas (SDRs), Diseño, Legal | Mensual | Parcial |
| 8 | Calidad de los datos del CRM | Ventas, Finanzas | Continuo | Por definir |
| 9 | Sitio web, landings y dominios | TI | A pedido | Operando |

---

## 1. De lead inbound a SQL

**Para qué:** que todo contacto que llega por marketing se atienda y se mida igual en Marketing, Ventas y Finanzas.

**Áreas:** Marketing y Ventas (SDRs y ejecutivos de Field Sales).

**Pasos**

| Paso | Quién | Qué pasa |
|---|---|---|
| 1. Entra el lead | Marketing | El contacto llena un formulario de HubSpot (sitio, landing, webinar o descargable). Queda como *New Lead* con su origen (pauta, orgánico, evento). |
| 2. Se atiende | Ventas (SDR) | El negocio entra al pipeline *Leads Inbound*. El SDR contacta y agenda la demo. |
| 3. Demo | Ventas | Se registra la reunión en HubSpot con tipo *Demo Marketing*, *Demo HTA* o *Demo SDE*, y su resultado (completada, no show, cancelada). |
| 4. SQL | Ventas | Si el prospecto califica, el negocio pasa a la etapa SQL de *Field Sales*. **Ese momento es el SQL oficial** (definición de Finanzas, adoptada el 8 de diciembre de 2026). |
| 5. Cierre | Ventas | El negocio llega a *Ganado*. Monto: NMRR del negocio. |

**Reglas que todos usan**
- Un lead se cuenta en el mes en que entró (hora de la Ciudad de México). Un SQL, en el mes en que el negocio entró a la etapa SQL de Field Sales.
- Los negocios que siguen en *Leads Inbound* (demo agendada, no show, nurture) todavía **no** son SQL.

**Dónde se ve:** HubSpot y Growth Marketing Central (central.lapzo.co, sección Negocio).

**Pendiente:** definir con Ventas la regla de «demo agendada» (fecha compromiso: 20 de diciembre).

---

## 2. Motor semanal de outbound

**Para qué:** entregar a los SDRs cada semana una lista nueva de prospectos del perfil ideal, ya cargada en el CRM.

**Áreas:** Marketing (opera el motor) y Ventas (SDRs).

**Pasos**

| Paso | Quién | Cuándo | Qué pasa |
|---|---|---|---|
| 1. Búsqueda | Marketing (automático) | Viernes | Busca prospectos en Apollo, Lusha y Apify según los perfiles de cliente ideal. |
| 2. Filtros | Marketing (automático) | Viernes | Quita clientes actuales, contactos que ya están en HubSpot, prospectos ya entregados, industrias excluidas y personas sin teléfono de México. Entrega máximo 2 contactos por empresa. |
| 3. Carga y reparto | Marketing (automático) | Viernes | Crea los contactos en HubSpot con `semana_de_entrega` y `fuente_de_lista`. Los reparte entre los SDRs. |
| 4. Verificación | Marketing (automático) | Después de la carga | Revisa que cada contacto tenga el dueño correcto y corrige lo que haga falta. |
| 5. Aviso | Marketing (automático) | Lunes, 7:50 | Avisa a los SDRs en Discord cuántos leads tiene cada uno. |
| 6. Contacto | Ventas (SDRs) | Durante la semana | Secuencias, llamadas y agenda de demos. |

**Dónde se ve:** HubSpot (filtrar por `semana_de_entrega`) y el aviso semanal en Discord.

**Pendiente:** medir cada lote hasta la reunión y la venta. Hoy el detalle de cada lote no llega a BigQuery.

---

## 3. Reporte de demos, SQL y pipeline para Finanzas

**Para qué:** tener **una sola cifra** de demos, SQL y pipeline por canal, conciliada con Finanzas.

**Áreas:** Marketing, Finanzas y Ventas.

**Pasos**
1. **Al inicio de cada mes.** Un proceso automático (`pipeline-demos-finanzas`) calcula el mes anterior con las reglas de Finanzas y lo publica.
2. **Al publicarse, el mes queda congelado.** Un mes ya entregado a Finanzas no se reescribe. Si una regla cambia, aplica desde el siguiente mes que se entregue.
3. Marketing usa esas cifras en sus reportes y en Growth Marketing Central para los meses cerrados.

**Reglas acordadas con Finanzas**
- **SQL:** entrada a la etapa SQL de Field Sales.
- **Demos:** se cuentan reuniones de tipo *Demo Marketing*, *HTA* o *SDE*, por la fecha de la reunión.
- **Canal:** sale de *Channel Demand* del negocio.

**Pendiente:** acordar con Finanzas tres casos: los recontactos, las demos únicas para costos y el canal de las demos HTA sin negocio.

---

## 4. Presupuesto e inversión de pauta

**Para qué:** que lo que Marketing gasta en pauta cuadre con el presupuesto de Finanzas y se justifique con resultados.

**Áreas:** Marketing, Finanzas y Dirección.

**Pasos**
1. Finanzas fija el presupuesto mensual por plataforma en el plan anual (rubro «CAC – Generación de demanda»).
2. Marketing reparte ese presupuesto entre campañas y sigue el ritmo de gasto todos los días.
3. **Para subir el gasto de un canal**, el costo por lead, por demo y por SQL tiene que bajar, y **se avisa a Finanzas antes**.
4. Al cierre de mes, Finanzas da las cifras oficiales de inversión y bookings. Marketing las usa en vez de sus cifras preliminares.

**Dónde se ve:** el ritmo de gasto en Growth Marketing Central y el tablero de pauta. Las cifras oficiales, en el reporte de Finanzas.

---

## 5. Reportes de Growth

**Para qué:** que Dirección, Ventas y Finanzas vean leads, demos, SQL, pipeline y costos sin tener que pedirlos.

**Áreas:** Marketing (los genera); Dirección, Ventas y Finanzas (los consultan).

**Qué se genera**
- **Reporte diario, semanal y mensual**, más un resumen trimestral y semestral: funnel por canal, costos (CPL, costo por demo, costo por SQL y CAC) y desglose por producto.
- **Reporte semanal de optimizaciones de pauta:** lunes, 8:30.
- **Descargables de leads y oportunidades.**
- **Growth Marketing Central** (central.lapzo.co): app interna con los mismos datos, actualizada todos los días.

**Pendiente:** definir quién recibe cada reporte y por qué medio.

---

## 6. Webinars

**Para qué:** generar registros y demos con un tema de interés para Recursos Humanos, y darles seguimiento comercial.

**Áreas:** Marketing, Ventas, Customer Success, Diseño y panelistas (internos o externos). Legal o el panelista valida el contenido.

**Pasos**

| Cuándo | Quién | Qué pasa |
|---|---|---|
| 4 semanas antes | Marketing | Llena la ficha del webinar: tema, fecha, ponentes, perfil, llamado a la acción y presupuesto. Crea la landing con formulario de HubSpot (teléfono, empresa y tamaño obligatorios). |
| 4 semanas antes | Marketing (automático) | Cada registro crea un negocio en el pipeline *[MKT] Webinars* y recibe la confirmación y 2 recordatorios. |
| Semana del webinar | Marketing | Pone un QR para agendar demo en la última lámina. Registra a mano a los invitados de otros canales. Pausa la pauta 1 hora antes. |
| Después | Marketing | Reporte de asistentes, página de materiales (video y presentación) y correos de seguimiento. |
| Después | **Ventas / Customer Success** | **Quienes levantaron la mano van primero a Ventas. Los clientes, a su ejecutivo de cuenta (AE).** |
| Después | Diseño y Legal o panelista | Diseño arma la guía en PDF. Legal o el panelista valida lo legal antes de publicar. |
| 10 días después | Marketing | Reporte de cierre con aprendizajes. |

**Pendiente:** que el CRM marque «Evento» y «Webinar» como origen del negocio, para medir cuánto pipeline traen (fecha compromiso: 15 de diciembre).

---

## 7. Contenidos descargables

**Para qué:** atraer leads con guías y plantillas, y pasarlos a ventas con contexto.

**Áreas:** Marketing, Ventas (SDRs), Diseño y Legal.

**Pasos**
1. **Día 1 de cada mes:** Marketing propone los contenidos del mes.
2. Se producen las piezas: borrador con IA y revisión humana. Diseño arma la pieza final y Legal valida lo legal.
3. Se publican en el sitio.
4. El formulario crea el contacto en HubSpot y lo asigna a un SDR. *(Listo, por encender.)*
5. El contacto recibe correos de seguimiento. *(Listos, por publicar.)*

**Estado:** parcial. Desde el 25 de septiembre de 2026, los recursos del sitio se descargan sin formulario, así que esos contactos no llegan al CRM hasta que se encienda el paso 4.

---

## 8. Calidad de los datos del CRM

**Para qué:** que el canal y el monto de cada negocio sean confiables para Marketing, Ventas y Finanzas.

**Áreas:** Ventas (captura los datos), Marketing (audita) y Finanzas (usa las cifras).

**Campos que más importan**
- **Channel Demand:** de qué canal viene el negocio.
- **Origen de marketing:** webinar, evento, descargable o demo.
- **NMRR y monto:** de cada negocio desde la etapa SQL.
- **Contacto y empresa** asociados al negocio.

**Estado:** por definir. Hay negocios sin canal, sin monto o sin contacto o empresa. Falta acordar con Ventas quién llena cada campo y en qué etapa.

---

## 9. Sitio web, landings y dominios

**Para qué:** publicar y medir páginas sin afectar los sistemas de producto.

**Áreas:** Marketing y TI.

- **www.lapzo.com** (sitio de marketing): lo opera Marketing.
- **Landings de campañas y webinars:** en lapzo.co/lp/…, también las opera Marketing.
- **DNS de lapzo.com:** lo maneja TI. Cualquier cambio de dominio o subdominio se le pide a TI.

---

## Dónde consultar la información

| Qué | Dónde |
|---|---|
| Cifras en vivo de canales, negocio y reportes | Growth Marketing Central: central.lapzo.co |
| Contactos, negocios y demos | HubSpot |
| Cifras oficiales del mes | Reporte mensual de Finanzas |
| Este documento y el diagnóstico de Marketing | Repositorio LapzoGrowth, carpeta `procesos/` |

¿Dudas o cambios en un proceso? Escribe a Growth Marketing.
