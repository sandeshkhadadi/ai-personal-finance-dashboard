# --- Simple local generator for AI Personal Finance Dashboard ---
# Creates backend + frontend structure safely

# Create directories
New-Item -ItemType Directory -Force -Path backend, frontend | Out-Null

# === Backend basic files ===
$pom = @'
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0
         https://maven.apache.org/xsd/maven-4.0.0.xsd">
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.financeapp</groupId>
  <artifactId>finance-backend</artifactId>
  <version>1.0.0</version>
  <properties><java.version>17</java.version></properties>
  <dependencies>
    <dependency>
      <groupId>org.springframework.boot</groupId>
      <artifactId>spring-boot-starter-web</artifactId>
    </dependency>
  </dependencies>
  <build>
    <plugins>
      <plugin>
        <groupId>org.springframework.boot</groupId>
        <artifactId>spring-boot-maven-plugin</artifactId>
      </plugin>
    </plugins>
  </build>
</project>
'@
Set-Content backend\pom.xml $pom

# Main app
New-Item -ItemType Directory -Force -Path backend\src\main\java\com\financeapp | Out-Null
@'
package com.financeapp;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
@SpringBootApplication
public class FinanceAppApplication {
  public static void main(String[] args) {
    SpringApplication.run(FinanceAppApplication.class, args);
  }
}
'@ | Set-Content backend\src\main\java\com\financeapp\FinanceAppApplication.java

# Controller
New-Item -ItemType Directory -Force -Path backend\src\main\java\com\financeapp\controller | Out-Null
@'
package com.financeapp.controller;
import org.springframework.web.bind.annotation.*;
import java.util.*;
@RestController
@RequestMapping("/api/transactions")
public class TransactionController {
  @GetMapping
  public List<Map<String,Object>> all(){
    return List.of(
      Map.of("category","Food","amount",500),
      Map.of("category","Transport","amount",300),
      Map.of("category","Rent","amount",8000)
    );
  }
}
'@ | Set-Content backend\src\main\java\com\financeapp\controller\TransactionController.java
New-Item -ItemType Directory -Force -Path backend\src\main\resources | Out-Null

# application.properties
@'
spring.datasource.url=jdbc:mysql://localhost:3306/finance_app
spring.datasource.username=root
spring.datasource.password=root
server.port=8080
'@ | Set-Content backend\src\main\resources\application.properties

# === Frontend ===
@'
{
  "name": "finance-dashboard-frontend",
  "version": "1.0.0",
  "scripts": { "start": "vite" },
  "dependencies": {
    "axios": "^1.6.0",
    "chart.js": "^4.4.0",
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "vite": "^4.0.0"
  }
}
'@ | Set-Content frontend\package.json

New-Item -ItemType Directory -Force -Path frontend\src | Out-Null
@'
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
'@ | Set-Content frontend\src\App.jsx

# README
@'
# AI Personal Finance Dashboard
Full-stack Java + React demo.
Run backend: `cd backend && mvn spring-boot:run`
Run frontend: `cd frontend && npm install && npm start`
'@ | Set-Content README.md
