-- students table
CREATE INDEX "students_name" ON "students"("name");

-- courses table
CREATE INDEX "courses_department_number_semester" ON "courses"("department", "number", "semester");

-- satisfies table
CREATE INDEX "satisfies_course_id_requirement_id" ON "satisfies"("course_id", "requirement_id");
CREATE INDEX "satisfies_requirement_id_course_id" ON "satisfies"("requirement_id");

-- enrollments table
CREATE INDEX "enrollments_student_id_course_id" ON "enrollments"("student_id", "course_id");
CREATE INDEX "enrollments_course_id_student_id" ON "enrollments"("course_id");
