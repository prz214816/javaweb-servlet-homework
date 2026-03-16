package com.taosheng.demo;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.ServletComponentScan;

// 关键：指定扫描整个 com.taosheng 包，覆盖所有子包的 Servlet
@ServletComponentScan(basePackages = "com.taosheng")
@SpringBootApplication
public class DemoApplication {
    public static void main(String[] args) {
        SpringApplication.run(DemoApplication.class, args);
    }
}