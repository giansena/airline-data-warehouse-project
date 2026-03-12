# Airline Data Warehouse & Analytics Project

(versión en español más abajo)

## Project Overview
This project consists of the design and implementation of a Data Warehouse for an airline company, using a fictional dataset created for educational and portfolio purposes.

The goal of the project was to demonstrate my ability to:
* Design relational databases
* Apply data normalization techniques
* Build a Data Warehouse schema
* Perform ETL processes using SQL
* Establish relationships using primary and foreign keys
* Prepare the data for business intelligence analysis
* Create interactive dashboards in Power BI

The project simulates how a real airline company could structure and analyze its operational data, including flights, passengers, pilots, and airports.


## Objectives
The main objective of this project was to showcase practical skills in:
* SQL database design
* Data modeling
* Data transformation
* Data warehouse construction
* Data visualization with Power BI

This project was developed as part of my data portfolio to demonstrate my ability to work with realistic data engineering and data analytics workflows.


## Dataset
The dataset used in this project is completely fictional and was created for learning and demonstration purposes.
It simulates airline operational data including:
* Flights
* Passengers
* Pilots
* Airports
* Countries
* Continents
* Travel routes

Although the dataset is fictitious, the data modeling and transformation process replicates real-world data engineering practices.


## Database Design
The project begins with a raw dataset stored in a single table called: _Airline Dataset Updated - v2 RAW_
This table contained multiple attributes related to flights, airports, passengers and pilots.
From this dataset, I performed a normalization process to restructure the data into multiple relational tables.


## Data Normalization
The raw dataset initially contained redundant information.
To improve data integrity and scalability, I normalized the dataset by separating it into multiple entities.

The following tables were created:

**Airports**
Stores information about airports and their geographical location.

airports
- airport_id
- airport_name
- country_code
- country_name
- continent

**Pilots**
Stores pilot information.

pilots
- pilot_id
- pilot_name

**Passengers**
Stores passenger information.

passengers
- passenger_id
- passenger_name

**Flights**
Stores flight-level information.

flights
- flight_id
- departure_date
- pilot_id
- departure_airport_id
- arrival_airport_id


## Data Warehouse Schema
After normalizing the operational data, I designed a star schema suitable for analytics.

The central table is a fact table:
fact_flights
- flight_id
- passenger_id

This table allows us to analyze relationships between passengers and flights, enabling analytics such as:
* Passenger traffic
* Flight popularity
* Passenger distribution across flights


## Relationships

The database uses primary keys and foreign keys to ensure referential integrity.

Examples:
* flights.pilot_id → pilots.pilot_id
* flights.departure_airport_id → airports.airport_id
* flights.arrival_airport_id → airports.airport_id
* fact_flights.flight_id → flights.flight_id
* fact_flights.passenger_id → passengers.passenger_id

These relationships ensure that the database structure behaves like a real production relational system.

## ETL Process

The ETL (Extract, Transform, Load) process was implemented using SQL queries.

The process involved:

**Extract**
* Loading the original dataset into the database.

**Transform**
Transforming the raw dataset by:
* Removing duplicated information
* Creating dimension tables
* Generating unique identifiers
* Structuring relationships

**Load**

Populating the final normalized tables and fact tables.

Example SQL operations used:
* CREATE DATABASE
* CREATE TABLE
* INSERT INTO
* SELECT
* JOIN
* FOREIGN KEY
* PRIMARY KEY
* AUTO_INCREMENT


## Power BI Dashboard

After structuring the database, I connected the database to Power BI to create an analytical dashboard.
The dashboard allows visualization of key airline metrics such as:
* Total flights
* Passenger distribution
* Flights per airport
* Flights per country
* Operational patterns

Power BI was connected directly to the SQL database to enable interactive analysis.


## Technologies Used

This project was developed using the following technologies:
* SQL (MySQL)
* Power BI
* Relational Database Modeling
* Star Schema Design
* ETL Processes
* Data Normalization
* Data Visualization


## Skills Demonstrated

Through this project I demonstrate skills in:
* Database design
* SQL development
* Data modeling
* Data normalization
* Data warehousing
* ETL pipeline creation
* Business Intelligence visualization
* Analytical thinking with structured data


## Future Improvements

Possible improvements for this project include:
* Adding more fact tables
* Implementing flight delays analysis
* Creating time dimension tables
* Automating ETL using Python
* Deploying the database to cloud environments (AWS / Azure)


## Dashboard Presentation

The dashboards were developed in Power BI with the objective of transforming the data from the Data Warehouse into clear and interactive visual information. Through various charts and metrics, the dashboards allow users to explore operational patterns of the airline, such as the distribution of flights, passenger flow, and activity across airports and countries. These visualizations facilitate data analysis from a business perspective, making it possible to identify trends, compare key indicators, and obtain insights quickly and intuitively.

![Dashboard 1](images/dashboard1.png)
![Dashboard 2](images/dashboard2.png)
![Dashboard 3](images/dashboard3.png)
![Dashboard 4](images/dashboard4.png)



# ESPAÑOL

# Proyecto de Data Warehouse y Análisis de Datos de Aerolínea

## Descripción General del Proyecto

Este proyecto consiste en el diseño e implementación de un Data Warehouse para una empresa de aerolíneas, utilizando un dataset ficticio creado con fines educativos y para portafolio.

El objetivo del proyecto fue demostrar mi capacidad para:
* Diseñar bases de datos relacionales
* Aplicar técnicas de normalización de datos
* Construir un esquema de Data Warehouse
* Realizar procesos ETL utilizando SQL
* Establecer relaciones mediante claves primarias y foráneas
* Preparar los datos para análisis de inteligencia de negocios
* Crear dashboards interactivos en Power BI

El proyecto simula cómo una aerolínea real podría estructurar y analizar sus datos operativos, incluyendo información sobre vuelos, pasajeros, pilotos y aeropuertos.


## Objetivos

El objetivo principal de este proyecto fue demostrar habilidades prácticas en:
* Diseño de bases de datos con SQL
* Modelado de datos
* Transformación de datos
* Construcción de Data Warehouses
* Visualización de datos con Power BI

Este proyecto fue desarrollado como parte de mi portafolio de datos para demostrar mi capacidad de trabajar con flujos de trabajo realistas de Data Engineering y Data Analytics.


## Dataset

El dataset utilizado en este proyecto es completamente ficticio y fue creado con fines de aprendizaje y demostración.

Simula datos operativos de una aerolínea, incluyendo:
* Vuelos
* Pasajeros
* Pilotos
* Aeropuertos
* Países
* Continentes
* Rutas de viaje

Aunque el dataset es ficticio, el proceso de modelado y transformación de datos replica prácticas reales de ingeniería de datos.


## Diseño de Base de Datos

El proyecto comienza con un dataset sin procesar (raw dataset) almacenado en una única tabla llamada:
raw_data

Esta tabla contenía múltiples atributos relacionados con:
- aeropuertos
- pasajeros
- pilotos

A partir de este dataset se realizó un proceso de normalización para reestructurar los datos en múltiples tablas relacionales.

### Normalización de Datos

El dataset original contenía información redundante.

Para mejorar la integridad de los datos y la escalabilidad, el dataset fue normalizado separándolo en múltiples entidades.

Se crearon las siguientes tablas:

**Airports**
Almacena información sobre los aeropuertos y su ubicación geográfica.

airports
- airport_id
- airport_name
- country_code
- country_name
- continent

**Pilots**
Almacena información de los pilotos.

pilots
- pilot_id
- pilot_name

**Passengers**
Almacena información de los pasajeros.

passengers
- passenger_id
- passenger_name

**Flights**
Almacena información de cada vuelo.

flights
- flight_id
- departure_date
- pilot_id
- departure_airport_id
- arrival_airport_id

### Esquema de Data Warehouse

Después de normalizar los datos operacionales, se diseñó un esquema en estrella (Star Schema) adecuado para análisis.

La tabla central es una tabla de hechos:

Fact Table
fact_flights
- flight_id
- passenger_id

Esta tabla permite analizar las relaciones entre pasajeros y vuelos, habilitando análisis como:
* Tráfico de pasajeros
* Popularidad de vuelos
* Distribución de pasajeros entre vuelos


## Proceso ETL

El proceso ETL (Extract, Transform, Load) fue implementado utilizando consultas SQL.

El proceso incluyó:

**Extract (Extracción)**
Carga del dataset original en la base de datos.

**Transform (Transformación)**
Transformación del dataset original mediante:
* Eliminación de información duplicada
* Creación de tablas dimensionales
* Generación de identificadores únicos
* Estructuración de relaciones

**Load (Carga)**

Carga de los datos en las tablas normalizadas finales y tablas de hechos.

Ejemplos de operaciones SQL utilizadas:
* CREATE DATABASE
* CREATE TABLE
* INSERT INTO
* SELECT
* JOIN
* FOREIGN KEY
* PRIMARY KEY
* AUTO_INCREMENT


## Dashboard en Power BI

Luego de estructurar la base de datos, conecté la base de datos con Power BI para crear un dashboard analítico.

El dashboard permite visualizar métricas clave de la aerolínea, como:
* Total de vuelos
* Distribución de pasajeros
* Vuelos por aeropuerto
* Vuelos por país
* Patrones operativos

Power BI fue conectado directamente a la base de datos SQL para permitir análisis interactivo.


## Tecnologías Utilizadas

Este proyecto fue desarrollado utilizando las siguientes tecnologías:
* SQL (MySQL)
* Power BI
* Modelado de bases de datos relacionales
* Diseño de Star Schema
* Procesos ETL
* Normalización de datos
* Visualización de datos


## Habilidades Demostradas

A través de este proyecto demuestro habilidades en:
* Diseño de bases de datos
* Desarrollo en SQL
* Modelado de datos
* Normalización de datos
* Data Warehousing
* Creación de pipelines ETL
* Visualización en Business Intelligence
* Pensamiento analítico con datos estructurados


## Mejoras Futuras

Posibles mejoras para este proyecto incluyen:
* Agregar más tablas de hechos
* Implementar análisis de retrasos de vuelos
* Crear tablas de dimensión de tiempo
* Automatizar el ETL utilizando Python
* Desplegar la base de datos en entornos cloud (AWS / Azure)


## Presentación de los Dashboards

Los dashboards fueron desarrollados en Power BI con el objetivo de transformar los datos del Data Warehouse en información visual clara e interactiva. A través de distintos gráficos y métricas, los paneles permiten explorar patrones operativos. Estas visualizaciones facilitan el análisis de los datos desde una perspectiva de negocio, permitiendo identificar tendencias, comparar indicadores y obtener insights de manera rápida e intuitiva.

![Dashboard 1](images/dashboard1.png)
![Dashboard 2](images/dashboard2.png)
![Dashboard 3](images/dashboard3.png)
![Dashboard 4](images/dashboard4.png)
