# Football Ticket Booking System — Database Design and SQL Queries

## Project Overview

This repository contains a database schema and sample SQL queries for a Football Ticket Booking System. The design demonstrates user roles, match listings, ticket bookings, referential integrity, and common query patterns for retrieving booking and match data.

## Files

- `Querys.sql` — contains the SQL DDL statements for the database tables and sample queries for common business use cases.

## Database Schema

The schema includes three main tables:

1. `Users`
   - `user_id` — primary key
   - `full_name` — customer or manager name
   - `email` — unique email address
   - `role` — user role, either `Ticket Manager` or `Football Fan`
   - `phone_number` — optional contact information

2. `matches`
   - `match_id` — primary key
   - `fixture` — match description
   - `tournament_category` — competition type (for example, `Champions League`)
   - `base_ticket_price` — ticket price for the match
   - `match_status` — status values: `Available`, `Selling Fast`, `Sold Out`, `Postponed`

3. `bookings`
   - `booking_id` — primary key
   - `user_id` — foreign key to `Users`
   - `match_id` — foreign key to `matches`
   - `seat_number` — seat assignment
   - `payment_status` — status values: `Pending`, `Confirmed`, `Cancelled`, `Refunded`
   - `total_cost` — total booking amount
   - Unique constraint on `(match_id, seat_number)` to prevent duplicate seat assignments.

## Sample SQL Queries

The SQL file includes the following example queries:

1. Retrieve available Champions League matches.
2. Find users whose names match partial patterns like `Tanvir%` or `%Haque%`.
3. Identify bookings with missing payment status and label them as `Action required`.
4. Join users, bookings, and matches to show user booking details.
5. List all users along with any bookings they may have made using a left join.
6. Select bookings with a total cost above the average booking cost.
7. Get the second-most expensive match by ticket price.

## How to Use

1. Open `Querys.sql` in your SQL editor or database client.
2. Execute the `CREATE TABLE` statements to create the schema.
3. Insert sample data as needed.
4. Run the example queries to validate the design and inspect booking/match results.

## Notes

- The schema uses `SERIAL` for auto-increment primary keys.
- Foreign key constraints ensure that bookings cannot exist without corresponding users and matches.
- Check constraints enforce valid role values, match statuses, payment statuses, and non-negative prices.
