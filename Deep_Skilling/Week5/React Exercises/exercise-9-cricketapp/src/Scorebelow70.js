import React from "react";
import { players } from "./ListofPlayers";

export default function Scorebelow70() {
  const players70 = players.filter((item) => item.score <= 70);

  return (
    <div>
      <ul>
        {players70.map((item, index) => (
          <li key={index}>
            Mr. {item.name} {item.score}
          </li>
        ))}
      </ul>
    </div>
  );
}
