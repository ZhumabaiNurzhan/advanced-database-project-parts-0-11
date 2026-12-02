-- Part 5: group and login roles. Run once as a database administrator.
CREATE ROLE sales_team NOLOGIN;
CREATE ROLE management NOLOGIN;
CREATE ROLE sales_user1 LOGIN;
CREATE ROLE sales_user2 LOGIN;
CREATE ROLE manager_user1 LOGIN;
CREATE ROLE manager_user2 LOGIN;
GRANT sales_team TO sales_user1,sales_user2;
GRANT management TO manager_user1,manager_user2;

