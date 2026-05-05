-- Q01. Crie um procedimento chamado student_grade_points segundo os critérios abaixo: -- a. Utilize como parâmetro de entrada o conceito. Exemplo: A+, A-, ... 
-- b. Retorne os atributos das tuplas: Nome do estudante, Departamento do estudante, Título do curso, Departamento do curso, Semestre do curso, Ano do curso, Pontuação alfanumérica, Pontuação numérica.
-- c. Filtre as tuplas utilizando o parâmetro de entrada.
CREATE OR ALTER PROCEDURE student_grade_points -- Atualiza a lógica da função sem deletar dados, permissões, vínculo, etc.
    @grade_input VARCHAR(2) --@ Permite retorno em tabelas
AS -- Como o objeto vai funcionar
BEGIN
    SET NOCOUNT ON -- Não envvia mensagem de linahs com erro
    SELECT
        s.name          AS student_name,
        s.dept_name     AS student_department,
        c.title         AS course_title,
        c.dept_name     AS course_department,
        t.semester      AS course_semester,
        t.year          AS course_year,
        t.grade         AS alphanumeric_grade,
        CASE t.grade -- Lógica condicional
            WHEN 'A+' THEN 5.0
            WHEN 'A'  THEN 4.5
            WHEN 'A-' THEN 4.0
            WHEN 'B+' THEN 3.5
            WHEN 'B'  THEN 3.0
            WHEN 'B-' THEN 2.5
            WHEN 'C+' THEN 2.0
            WHEN 'C'  THEN 1.5
            WHEN 'C-' THEN 1.0
            WHEN 'D'  THEN 0.5
            ELSE 0.0
        END AS numeric_grade -- Encerra e nomeia esse CASE
    FROM takes t -- Tabela principal da consulta 
    JOIN student s ON t.ID = s.ID -- Junta ID s que consta igual na t.ID = s.ID
    JOIN course c ON t.course_id = c.course_id -- " curso que conta na tabela = c.course_id"
    WHERE t.grade = @grade_input -- Filtra resultados utilizando o parâmetro de entrada (ex: A+)
END -- Fim do BEGIN
GO -- Força execução antes de continuar


--Q02. Crie uma função chamada return_instructor_location segundo os critérios abaixo:

--a. Utilize como parâmetro de entrada o nome do instrutor.

--b. Retorne os atributos das tuplas: Nome do instrutor, Curso ministrado, Semestre do curso, Ano do curso, prédio e número da sala na qual o curso foi ministrado

--c. Exemplo: SELECT * FROM dbo.return_instructor_location('Gustafsson');
CREATE FUNCTION dbo.return_instructor_location(@instructor_name VARCHAR(100))
RETURNS TABLE -- Retorna SELECT como tabela virtual
AS -- Como
RETURN (
    SELECT
        i.name          AS instructor_name,
        c.title         AS course_title,
        s.semester      AS course_semester,
        s.year          AS course_year,
        s.building      AS building,
        s.room_number   AS room_number
    FROM instructor i
    JOIN teaches t      ON i.ID = t.ID -- Junta se ID for igual nas tabelas (i.ID = t.ID)
    JOIN section s      ON t.course_id  = s.course_id
                       AND t.sec_id     = s.sec_id -- Dentro do JOIN section s
                       AND t.semester   = s.semester
                       AND t.year       = s.year
    JOIN course c       ON s.course_id  = c.course_id
    WHERE i.name = @instructor_name); -- Parâmetro de resultado
GO