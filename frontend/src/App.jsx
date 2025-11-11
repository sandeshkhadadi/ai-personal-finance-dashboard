import React, { useEffect, useState } from "react";
import axios from "axios";
import { Bar } from "react-chartjs-2";

function App() {
  const [data, setData] = useState([]);
  useEffect(() => {
    axios.get("http://localhost:8080/api/transactions")
      .then(r => setData(r.data))
      .catch(console.error);
  }, []);
  const chart = {
    labels: data.map(d => d.category),
    datasets: [{ label: "Amount", data: data.map(d => d.amount) }]
  };
  return (
    <div style={{width:"60%",margin:"auto",textAlign:"center"}}>
      <h2>AI Personal Finance Dashboard</h2>
      <Bar data={chart} />
    </div>
  );
}
export default App;
