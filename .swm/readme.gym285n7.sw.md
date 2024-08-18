---
title: README
---
# POS Database

## Setup

- Set database name on `/general/db.sql`.

- Execute `setup.sql`, using the code below on the terminal (unix). It will create the database currently called `devdb` on the set up `postgres` instance.

```
psql -U [USERNAME] .q -f setup.sql
```

<SwmMeta version="3.0.0"><sup>Powered by [Swimm](https://app.swimm.io/)</sup></SwmMeta>
