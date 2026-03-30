--Q1 テーブル追加
CREATE TABLE departments (
department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(20) NOT NULL,
created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

--Q2 カラム追加
ALTER TABLE people MODIFY department_id INT UNSIGNED;

--emailの後ろに追加するのを失念したため打ち直し
ALTER TABLE people MODIFY department_id INT UNSIGNED AFTER email;

--Q3 レコード挿入
--追加する部署一覧(departments)
INSERT INTO departments (name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),

--追加する人の条件(people)
INSERT INTO people (name, email, department_id, age, gender)
VALUES
('田中太郎', 'taro@gizumo.jp', 1, 23, 1),
('佐藤花子', 'sato@gizumo.jp', 1, 28, 2),
('鈴木一郎', 'ichiro@gizumo.jp', 1, 30, 1),
('高橋次郎', 'takahashi@gizumo.jp', 2, 26, 1),
('伊藤三郎', 'ito@gizumo.jp', 2, 27, 1),
('渡辺四郎', 'watanabe@gizumo.jp', 2, 29, 1),
('山本五郎', 'yamamoto@gizumo.jp', 2, 31, 1),
('中村六郎', 'nakamura@gizumo.jp', 3, 35, 1),
('小林七子', 'kobayashi@gizumo.jp', 4, 24, 2),
('加藤八郎', 'kato@gizumo.jp', 5, 33, 1);

--追加する日報の条件(reports)
--いったんperson_idが入っている人を抽出
SELECT person_id, name FROM people;

--そこから日報を追加
INSERT INTO reports (person_id, content)
VALUES
(17, 'あいうえおかきくけこ'),
(18, 'さしすせそたちつてと'),
(19, 'なにぬねのはひふへほ'),
(20, 'まみむめもやゆよらり'),
(21, 'るれろわをんあいうえ'),
(22, 'おかきくけこさしすせ'),
(23, 'そたちつてとなにぬね'),
(24, 'のはひふへほまみむめ'),
(25, 'もやゆよらりるれろわ'),
(26, 'をんあいうえおかきく');

--Q4 クエリ作成
UPDATE people SET department_id = 1 WHERE department_id IS NULL;

--Q5 年齢の降順で男性の名前と年齢を取得
SELECT * FROM people WHERE gender = 1;

--男性だけではなく年齢も取得
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

--Q6 SQL文を日本語で説明（テーブル・レコード・カラムという3つの単語を適切に使用）
--peopleのテーブルの中にあるdepartment_idが1になっているレコードから
--nameカラム、emailカラム、ageカラムをcreated_atカラムの値で並び替えるSQL

--Q7 20代の女性と40代の男性の名前一覧を取得してください。
SELECT name FROM people WHERE (age BETWEEN 20 AND 29 AND gender = 2) OR (age BETWEEN 40 AND 49 AND gender = 1);

--Q8 営業部に所属する人だけを年齢の昇順で取得してください。
--営業部がどのdepartment_idだったかを確認
SELECT * FROM departments;

--営業は1であることを確認
SELECT * FROM people WHERE department_id = 1;

--年齢の昇順を失念したまま実行したため打ち直し
SELECT * FROM people WHERE department_id = 1 ORDER BY age;

--Q9 開発部に所属している女性の平均年齢を取得してください。
--先ほどの設問にてdepartment_idを確認済み（開発部=2）
SELECT AVG(age) AS average_age FROM people WHERE gender = 2 AND department_id = 2;

--Q10 名前と部署名とその人が提出した日報の内容を同時に取得してください。
--   （日報を提出していない人は含めない
SELECT p.name, d.name AS department_name, r.content
FROM people p
JOIN departments d ON p.department_id = d.department_id
JOIN reports r ON p.person_id = r.person_id;

--Q11 日報を一つも提出していない人の名前一覧を取得してください。
SELECT p.name FROM people p LEFT JOIN reports r ON p.person_id = r.person_id WHERE r.person_id IS NULL;
