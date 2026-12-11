# BIG-DATA-PROJECT--SQL

All children must participate in at least two sports events. The sprint and relay are conducted
separately for each class. For the relay, children in a class are invited to form several four-
member teams. For football and rugby, children in the school are formed into four age groups:
P1-P2, P3-P4, P5-P6 and P7. Each child signs up for one of two football teams within their age
group. Similarly, each child signs up for one of two rugby teams within their age group. Boys and
girls are mixed up to form teams. If any age group has fewer children than required to form two
standard teams, they are allowed to form teams smaller than the standard but equal in size. In
each age group, the two teams play against each other. Each team is given a name. Each sports
event requires some equipment such as goalposts and nets. Each event needs to be supervised
by a member of staff. Each staff member must contribute in some capacity to the sports day. Some
children in the school may not be medically fit for participating in some of the events. It is possible
that some children are not medically fit to participate in any sports event. The school records the
winner in each event rather than the detailed scores. However, a comment is stored for each
game with detailed scores and other game details.

# Transaction requirements:
1. List all the events and their scheduled times.
2. List all the winners and the corresponding event details.
3. List the staff not supervising any event.
4. List all the equipment used, grouped by each sports event.
5. List all the children not participating in any event.
6. Count how many relay teams are formed from each class
7. Count all the events participated in by each student and sort the list.
8. Add a team to a given relay event.
9. Change the time of an event
10. Move a given staff member from supervising one event to supervising another.
1. Check the above data requirements (although carefully crafted) to identify issues and iteratively
refine them to obtain final data requirements with all the required information to drive your
database design process. Paste the refined data requirements (and transaction requirements, if
any changes have been made) into the submission document and briefly explain your rationale
for the revised requirements or retaining the given requirements.
[3 marks]
2. Draw an (E)ER diagram using UML notation showing your conceptual design for the final
requirements from task 1. Please assume that your (E)ER diagram will be used by someone
other than you for carrying out the relational design. To help the new designer, your (E)ER
diagram should contain all the required information. This means your (E)ER diagram:
• contains meaningful labels for all the entities, attributes, and relationships.
• shows all the required relationships and their attributes. (Note: Not only entities but also
relationships have attributes. In UML notation, attributes of a relationship are shown in a
rectangle linked to the relationship using a dotted line.)
• marks the multiplicity constraints for all the relationships.
• contains textual annotations to explain your design decisions, which you feel might be
page 3 of 4
useful at the relational design stage.
• contains aggregations, generalizations/specializations to illustrate hierarchies of entities.
Paste your conceptual (E)ER diagram into the submission document. Please state clearly any
assumptions you make. [8 marks]
3. Translate your (E)ER model from task 2 into a relational model (set of connected tables) using
the mapping guidelines suggested in the lab classes. This means your relational design:
• Specifies meaningful names for tables and their columns
• Specifies primary keys in all the tables (i.e. PK)
• Specifies the required foreign keys (i.e. FK)
• Specifies any domain and other constraints as required
You are reminded that a single relation schema (i.e., table schema) is written as shown below,
taking the DreamHome.Staff relation from lectures, as an example:
Staff (staffNo, fName, lName, position, sex, DOB, Salary, branchNo)
Primary Key staffNo
Foreign Key branchNo references Branch(branchNo)
You are also reminded that a database schema is made up of all the table (relation) schemas in a
database. The database schema from this task need not be pasted into the submission
document because you will submit the normalised database schema in the next task. In the
submission document, briefly explain the top challenge you addressed while designing your
database schema, stating any assumptions you made while designing your database schema.
[2 marks]
4. Normalise each table (relation) in your relational database design from task 3 to 3NF. You are
reminded that to normalise a table to 3NF, you first normalise it to 2NF, which in turn requires
you to normalise it to 1NF. Paste your normalised relational schemas into the submission
document. [8 marks]
5. From your normalised database schema from task 4, pick out one table (relation) with a
compound primary key and explain how this table is in 3NF. You are reminded that to show
that a table is in 3NF, you first show that it is in 2NF, which in turn requires you to show that it
is in 1NF. [4 marks]
6. From your EER model from task 2, pick out one instance of a class/subclass relationship and
explain how your database schema from task 3 models this relationship. [4 marks]
7. Explain how your database schema from task 3 fulfils all the requirements from task 1. Your
explanation should be presentable to the school management. [5 marks]
8. Implement the above relational database schema from task 4 in MySQL. List your CREATE
TABLE statements in your submission document, explaining the choice of data types and
features you added to make your tables preserve data integrity. [5 marks]
9. Add more than 5 rows of data to your database tables. List your INSERT INTO statements in
your submission document. [5 marks]
10. Briefly explain the top three lessons learnt and/or insights gained from your experience of
designing and implementing this database. [6 marks]


# Marking Criteria

CGS D: For Task 1, your explanations of the rationale for revising requirements are not technically sound.
For Task 2, the (E)ER diagram is incomplete. For Task 3, the explanation of the top challenge is not
technically sound. For Task 4, the relation schemas lack required components of the relational model. For
Tasks 5-7, your explanations are not technically sound. For Task 8, the MYSQL tables do not implement all
the required features of the relational model. For Task 9, appropriate data is not inserted into the database.
For Task 10, your insights/lessons are not meaningful. In general, the quality of explanations is poor, and
explanations fail to demonstrate understanding of relational database theory.

CGS C: For Task 1, your explanations of the rationale for revising requirements are technically sound to a
reasonable level. For Task 2, the (E)ER diagram is reasonably complete. For Task 3, the explanation of the
top challenge is technically sound to a reasonable level. For Task 4, the relation schemas have a reasonable
number of the required components of the relational model. For tasks 5-7, your explanations are technically
sound to a reasonable level. For Task 8, the MYSQL tables implement a reasonable number of the required
features of the relational model. For Task 9, reasonably appropriate data is inserted into the database. For
Task 10, your insights/lessons are meaningful to a reasonable level. In general, explanations have reasonable
quality and demonstrate a reasonable depth of understanding of relational database theory.

CGS B: For Task 1, good, technically sound explanations of the rationale for revising requirements are
provided. For Task 2, the (E)ER diagram is mostly complete. For Task 3, good explanations that are
technically sound are provided for the top challenge. For Task 4, the relation schemas have a good number of
the required components of the relational model. For tasks 5-7, you provided good, technically sound
explanations. For Task 8, the MYSQL tables implement a good number of the required features of the
relational model. For Task 9, good data is inserted into the database. For Task 10, your insights/lessons are
meaningful and well-explained. In general, good-quality explanations are provided, demonstrating a good
depth of understanding of relational database theory.

CGS A: For Task 1, excellent, technically sound explanations of the rationale for revising requirements are
provided. For Task 2, the (E)ER diagram is complete. For Task 3, excellent explanations that are technically
sound are provided for the top challenge. For Task 4, the relation schemas have all the required components
of the relational model. For tasks 5-7, you provided excellent, technically sound explanations. For Task 8, the
MYSQL tables implement all the required features of the relational model. For Task 9, excellent data is
inserted into the database. For Task 10, your insights/lessons are meaningful, and the associated
explanations are excellent. In general, good-quality explanations are provided, demonstrating a good depth
of understanding of relational database theory.

# Submission Instructions

You should submit your answers to the tasks above and upload your submission document to
MyAberdeen by the deadline. Your submission document should be named “CS5097-ASMNT2-
Your Group Name”. For instance, “CS5097-ASMNT2-Group10.pdf”. You should also submit your
database as a .sql file. For instance, group10.sql.
If you have any questions related to this assessment, please address them to Dr Yaji Sripada,
yaji.sripada@abdn.ac.uk
