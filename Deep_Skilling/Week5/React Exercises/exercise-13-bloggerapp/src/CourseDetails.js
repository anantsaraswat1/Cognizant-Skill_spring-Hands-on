import React from "react";
import { courses } from "./data";

function CourseDetails() {
  return (
    <div>
      <h2>Course Details</h2>

      {courses.map((course) => (
        <div key={course.id}>
          <h3>{course.cname}</h3>
          <h5>{course.date}</h5>
        </div>
      ))}
    </div>
  );
}

export default CourseDetails;
