package com.example.demo.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.example.demo.domain.Product;
import com.example.demo.repository.ProductRepository;

@Service
public class ProductService {
    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<Product> getAllProducts() {
        return this.productRepository.findAll();
    }

    public Product findById(Long id) {
        return this.productRepository.findById(id).orElse(null);
    }

    public void deleteById(Long id) {
        this.productRepository.deleteById(id);
    }

    public Product save(Product product) {
        Product savedProduct = this.productRepository.save(product);
        System.out.println(savedProduct);
        return savedProduct;
    }
}
