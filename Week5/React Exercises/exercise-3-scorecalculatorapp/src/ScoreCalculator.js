import React, { Component } from "react";

class ScoreCalculator extends Component {
  constructor(props) {
    super(props);
    this.state = {
      Name: "Steeve",
      School: "DNV Public School",
      Total: 284,
      Score: 7.1,
    };
  }

  render() {
    return (
      <div>
        <h1>Student Details</h1>
        <hr />
        <p>
          <strong>Name:</strong> {this.state.Name}
        </p>
        <p>
          <strong>School:</strong> {this.state.School}
        </p>
        <p>
          <strong>Total Marks:</strong> {this.state.Total}
        </p>
        <p>
          <strong>Score:</strong> {this.state.Score}
        </p>
      </div>
    );
  }
}

export default ScoreCalculator;
