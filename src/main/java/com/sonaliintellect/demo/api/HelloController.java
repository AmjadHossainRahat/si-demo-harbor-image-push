package com.sonaliintellect.demo.api;

import java.time.Instant;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api")
public class HelloController {

    private final String applicationVersion;

    public HelloController(@Value("${app.version:local}") String applicationVersion) {
        this.applicationVersion = applicationVersion;
    }

    @GetMapping("/hello")
    public HelloResponse hello() {
        return new HelloResponse(
                "Hello from si-demo-harbor-image-push!",
                applicationVersion,
                Instant.now());
    }

    public record HelloResponse(String message, String version, Instant timestamp) {
    }
}
