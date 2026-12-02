-- 1. PostgreSQL version
SELECT version();
-- 2-3. Current user and database
SELECT current_user,current_database();
-- 4. Roles and properties
SELECT rolname,rolsuper,rolinherit,rolcreaterole,rolcreatedb,rolcanlogin,
       rolreplication,rolconnlimit,rolvaliduntil FROM pg_roles ORDER BY rolname;
-- 5. Role memberships
SELECT parent.rolname AS granted_role,member.rolname AS member_role,m.admin_option
FROM pg_auth_members m JOIN pg_roles parent ON parent.oid=m.roleid
JOIN pg_roles member ON member.oid=m.member ORDER BY 1,2;
-- Table privileges visible to this user
SELECT grantee,table_schema,table_name,privilege_type,is_grantable
FROM information_schema.table_privileges WHERE table_schema='public'
ORDER BY table_name,grantee,privilege_type;
-- 6. Project tables
SELECT schemaname,tablename FROM pg_tables WHERE schemaname='public' ORDER BY tablename;
-- 7. NOT NULL columns
SELECT table_schema,table_name,column_name,data_type FROM information_schema.columns
WHERE table_schema='public' AND is_nullable='NO' ORDER BY table_name,ordinal_position;
-- 8. Other constraints
SELECT n.nspname AS schema_name,c.relname AS table_name,con.conname,
       CASE con.contype WHEN 'p' THEN 'PRIMARY KEY' WHEN 'f' THEN 'FOREIGN KEY'
       WHEN 'u' THEN 'UNIQUE' WHEN 'c' THEN 'CHECK' WHEN 'x' THEN 'EXCLUSION' END AS type,
       pg_get_constraintdef(con.oid) AS definition
FROM pg_constraint con JOIN pg_class c ON c.oid=con.conrelid
JOIN pg_namespace n ON n.oid=c.relnamespace WHERE n.nspname='public'
ORDER BY c.relname,con.conname;

