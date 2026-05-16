package com.booksystem.backend.service;

import com.booksystem.backend.entity.Book;
import com.booksystem.backend.mapper.BookMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class BookService {

    @Autowired
    private BookMapper bookMapper;

    public List<Book> getAllBooks() {
        return bookMapper.findAll();
    }

    public Book getBookById(Long id) {
        return bookMapper.findById(id);
    }

    public void addBook(Book book) {
        bookMapper.insert(book);
    }

    public void updateBook(Book book) {
        bookMapper.update(book);
    }

    public void deleteBook(Long id) {
        bookMapper.deleteById(id);
    }

    public List<Book> searchBooks(String keyword) {
        return bookMapper.search(keyword);
    }
}
