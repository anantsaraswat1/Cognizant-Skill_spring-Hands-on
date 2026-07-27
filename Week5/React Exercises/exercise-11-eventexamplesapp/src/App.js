import React, { Component } from "react";

class App extends Component {
  constructor() {
    super();

    this.state = {
      counter: 0,
      amount: "",
      currency: "Euro",
    };
  }

  increment = () => {
    this.setState({ counter: this.state.counter + 1 });
    this.sayHello();
  };

  decrement = () => {
    this.setState({ counter: this.state.counter - 1 });
  };

  sayHello = () => {
    alert("Hello! Static Message");
  };

  sayWelcome = (msg) => {
    alert(msg);
  };

  handleClick = () => {
    alert("I was clicked");
  };

  handleChange = (e) => {
    this.setState({
      [e.target.name]: e.target.value,
    });
  };

  handleSubmit = (e) => {
    e.preventDefault();

    const amount = Number(this.state.amount);

    if (amount <= 0 || isNaN(amount)) {
      alert("Please enter a valid amount");
      return;
    }

    const euro = (amount / 90).toFixed(2);

    alert("Converting to Euro Amount is € " + euro);
  };

  render() {
    return (
      <div style={{ margin: "20px" }}>
        <h2>{this.state.counter}</h2>

        <button onClick={this.increment}>Increment</button>

        <br />
        <br />

        <button onClick={this.decrement}>Decrement</button>

        <br />
        <br />

        <button onClick={() => this.sayWelcome("Welcome")}>Say Welcome</button>

        <br />
        <br />

        <button onClick={this.handleClick}>Click on me</button>

        <hr />

        <h1 style={{ color: "green" }}>Currency Convertor!!!</h1>

        <form onSubmit={this.handleSubmit}>
          <table>
            <tbody>
              <tr>
                <td>Amount:</td>
                <td>
                  <input
                    type="number"
                    name="amount"
                    value={this.state.amount}
                    onChange={this.handleChange}
                  />
                </td>
              </tr>

              <tr>
                <td>Currency:</td>
                <td>
                  <input
                    type="text"
                    name="currency"
                    value={this.state.currency}
                    onChange={this.handleChange}
                  />
                </td>
              </tr>

              <tr>
                <td></td>
                <td>
                  <button type="submit">Submit</button>
                </td>
              </tr>
            </tbody>
          </table>
        </form>
      </div>
    );
  }
}

export default App;
