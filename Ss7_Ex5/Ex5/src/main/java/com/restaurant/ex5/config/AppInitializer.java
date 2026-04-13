package com.restaurant.ex5.config;

import org.springframework.web.servlet.support.AbstractAnnotationConfigDispatcherServletInitializer;

public class AppInitializer extends AbstractAnnotationConfigDispatcherServletInitializer {

    @Override
    protected Class<?>[] getRootConfigClasses() {
        return new Class[]{WebConfig.class};
    }

    @Override
    protected Class<?>[] getServletConfigClasses() {
        return new Class[0];
    }

    @Override
    protected String[] getServletMappings() {
        return new String[]{"/"};
    }

    @Override
    protected void customizeRegistration(jakarta.servlet.ServletRegistration.Dynamic registration) {
        // Configure max file size: 10MB for individual files, 15MB for total request
        registration.setMultipartConfig(
                new jakarta.servlet.MultipartConfigElement(
                        null, // location
                        10 * 1024 * 1024, // maxFileSize = 10MB
                        15 * 1024 * 1024, // maxRequestSize = 15MB
                        1024 * 1024 // fileSizeThreshold = 1MB
                )
        );
    }
}
