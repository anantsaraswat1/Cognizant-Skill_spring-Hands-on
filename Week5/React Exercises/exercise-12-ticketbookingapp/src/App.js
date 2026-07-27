import React, { Component } from "react";
import Greeting from "./Greeting";
import LoginButton from "./LoginButton";
import LogoutButton from "./LogoutButton";

class App extends Component {
  constructor(props) {
    super(props);

    this.state = {
      isLoggedIn: false,
    };
  }

  login = () => {
    this.setState({ isLoggedIn: true });
  };

  logout = () => {
    this.setState({ isLoggedIn: false });
  };

  render() {
    return (
      <div
        style={{
          textAlign: "center",
          marginTop: "80px",
          fontFamily: "Arial",
        }}
      >
        <Greeting isLoggedIn={this.state.isLoggedIn} />

        <br />

        {this.state.isLoggedIn ? (
          <LogoutButton onClick={this.logout} />
        ) : (
          <LoginButton onClick={this.login} />
        )}
      </div>
    );
  }
}

export default App;
