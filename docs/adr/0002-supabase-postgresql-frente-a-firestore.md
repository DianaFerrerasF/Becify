# ADR-0002: Elección de Supabase (PostgreSQL) frente a Firebase Firestore (NoSQL)

- **Estado:** Aceptado
- **Fecha:** Sprint 0
- **Responsables:** Deurys Mercedes Batista y Diana Estephan Ferreras Feliz
- **Origen:** trasladado desde `docs/02-stack-y-seguridad.md` §4 (ADR-02), con una corrección de redacción en el punto 3 (ver nota)

## Contexto
Se evaluó utilizar la suite completa de Firebase (incluyendo Cloud Firestore como base de datos).

## Decisión
Adoptar **Supabase (PostgreSQL)** para datos, autenticación y backend, manteniendo de Firebase únicamente **FCM** para notificaciones push.

## Justificación Técnica
1. El dominio del problema es intrínsecamente **relacional**: oportunidades vinculadas a instituciones verificadas, niveles educativos, áreas de estudio, países, usuarios y estados de postulación.
2. Las búsquedas combinadas y filtros multicriterio en el feed se resuelven de forma óptima, consistente y sin duplicación de datos mediante consultas SQL indexadas en PostgreSQL, mientras que en bases orientadas a documentos (NoSQL) imponen limitaciones en consultas compuestas y costos por lectura.
3. **Row Level Security (RLS)** de PostgreSQL permite definir reglas declarativas de control de acceso directamente sobre las tablas.

> **Nota de traslado:** el texto original decía "reglas criptográficas y declarativas". RLS no usa criptografía: son políticas declarativas que PostgreSQL evalúa en cada consulta. Se corrigió antes de que este registro entrara en vigor. Pendiente de confirmación de Deurys.
