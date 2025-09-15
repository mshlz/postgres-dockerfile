-- docker run -d --rm --name pg_test -e POSTGRES_USER=root -e POSTGRES_DB=defaultdb -e POSTGRES_PASSWORD=xxxxxx mshlz/postgres:16.6 postgres -c wal_level=logical
-- docker exec -it pg_test psql defaultdb
-- docker rm -f pg_test

CREATE EXTENSION IF NOT EXISTS ltree;
CREATE EXTENSION IF NOT EXISTS btree_gin;
CREATE EXTENSION IF NOT EXISTS pgcrypto;
CREATE EXTENSION IF NOT EXISTS plv8;

SELECT pg_create_logical_replication_slot('slot', 'wal2json');

CREATE FUNCTION plv8_test(keys TEXT[], vals TEXT[]) RETURNS JSON AS $$
    var o = {};
    for(var i=0; i<keys.length; i++){
        o[keys[i]] = vals[i];
    }
    return o;
$$ LANGUAGE plv8 IMMUTABLE STRICT;

SELECT plv8_test(ARRAY['name', 'age'], ARRAY['Tom', '29']);
