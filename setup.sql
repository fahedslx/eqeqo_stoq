/*
* Crea la base de datos de devdb.
*/

\i './general/db.sql'

\i './general/structure.sql'
\i './people/structure.sql'
\i './storage/structure.sql'
\i './manufacturing/structure.sql'
\i './money/structure.sql'

\i './general/procedures.sql'
\i './people/procedures.sql'
\i './storage/procedures.sql'
\i './manufacturing/procedures.sql'
\i './money/procedures.sql'

\i './general/content.sql'
\i './people/content.sql'
\i './storage/content.sql'
\i './manufacturing/content.sql'
\i './money/content.sql'

-- test
-- \i './test.sql'