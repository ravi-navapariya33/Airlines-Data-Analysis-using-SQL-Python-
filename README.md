# Airlines Data Analysis | SQL & Python

## Business objective
Identify opportunities to improve aircraft occupancy and evaluate potential revenue gains through better seat utilization.

## Tools
SQLite, SQL, Python, pandas, Matplotlib, Seaborn, Jupyter Notebook.

## Dataset
The notebook connects to `travel.sqlite` and explores eight tables: aircrafts_data, airports_data, boarding_passes, bookings, flights, seats, ticket_flights and tickets. The database itself is not included in this repository.

## Analysis workflow
- Inspect database schemas and check missing values across tables.
- Use SQL joins, aggregations, subqueries and HAVING to analyze aircraft capacity, bookings and fare conditions.
- Visualize daily ticket volumes, booking revenue and average fares by aircraft and fare class.
- Calculate revenue per ticket and average occupancy by aircraft using boarding passes and seat capacity.
- Model a 10% relative increase in occupancy and its potential revenue effect, assuming constant revenue per occupied seat. This is a scenario, not a measured business outcome; capacity constraints should be checked before applying it.

## Project files
- [Analysis notebook](Data%20Analysis%20-Airlines.ipynb)
- [Project report](Report%20%28Airlines%29%20%281%29.pdf)

## How to run
Install dependencies with `pip install pandas matplotlib seaborn notebook`. Obtain the original `travel.sqlite` database, place it beside the notebook, and open the notebook in Jupyter. Run cells in order. The database is required for reproduction.

## Business application
Compare occupancy and revenue across aircraft to prioritize further investigation of underutilized capacity and fare performance.

**Author:** Ravi Navapariya
