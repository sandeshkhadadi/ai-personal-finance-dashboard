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
