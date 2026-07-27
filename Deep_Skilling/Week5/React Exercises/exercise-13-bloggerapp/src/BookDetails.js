import React from "react";
import { books } from "./data";

function BookDetails() {
  return (
    <div>
      <h2>Book Details</h2>

      {books.map((book) => (
        <div key={book.id}>
          <h4>{book.bname}</h4>
          <h5>{book.price}</h5>
        </div>
      ))}
    </div>
  );
}

export default BookDetails;
