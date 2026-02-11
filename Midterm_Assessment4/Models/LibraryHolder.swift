//
//  LibraryHolder.swift
//  Midterm_Assessment4
//
//  Created by Saimur Rashid on 2/10/26.
//


import SwiftUI
import CoreData
import Combine

final class LibraryHolder: ObservableObject {
    @Published var selectedCategory: Category? = nil
    @Published var searchText: String = ""

    @Published var categories: [Category] = []
    @Published var books: [Book] = []
    @Published var members: [Member] = []
    @Published var loans: [Loan] = []

    init(_ context: NSManagedObjectContext) {
        refreshAll(context)
    }

    func refreshAll(_ context: NSManagedObjectContext) {
        refreshCategories(context)
        refreshBooks(context)
        refreshMembers(context)
        refreshLoans(context)
    }

    func refreshCategories(_ context: NSManagedObjectContext) {
        categories = fetchCategories(context)
    }
    
    func refreshBooks(_ context: NSManagedObjectContext) {
        books = fetchBooks(context)
    }
    
    func refreshMembers(_ context: NSManagedObjectContext) {
        members = fetchMembers(context)
    }
    func refreshLoans(_ context: NSManagedObjectContext) { loans = fetchLoans(context) }


    private func fetchCategories(_ context: NSManagedObjectContext) -> [Category] {
        let req: NSFetchRequest<Category> = Category.fetchRequest()
        req.sortDescriptors = [NSSortDescriptor(keyPath: \Category.name, ascending: true)]
        return (try? context.fetch(req)) ?? []
    }

    private func fetchBooks(_ context: NSManagedObjectContext) -> [Book] {
        let req: NSFetchRequest<Book> = Book.fetchRequest()
        req.sortDescriptors = [NSSortDescriptor(keyPath: \Book.title, ascending: true)]
        req.predicate = booksPredicate()
        return (try? context.fetch(req)) ?? []
    }

    private func fetchMembers(_ context: NSManagedObjectContext) -> [Member] {
        let req: NSFetchRequest<Member> = Member.fetchRequest()
        req.sortDescriptors = [NSSortDescriptor(keyPath: \Member.name, ascending: true)]
        return (try? context.fetch(req)) ?? []
    }

    private func fetchLoans(_ context: NSManagedObjectContext) -> [Loan] {
        let req: NSFetchRequest<Loan> = Loan.fetchRequest()
        req.sortDescriptors = [NSSortDescriptor(keyPath: \Loan.borrowedAt, ascending: false)]
        return (try? context.fetch(req)) ?? []
    }

    private func booksPredicate() -> NSPredicate? {
        var parts: [NSPredicate] = []
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        if let category = selectedCategory {
            parts.append(NSPredicate(format: "category == %@", category))
        }
        if !trimmed.isEmpty {
            parts.append(NSPredicate(format: "(title CONTAINS[cd] %@) OR (author CONTAINS[cd] %@)", trimmed, trimmed))
        }
        return parts.isEmpty ? nil : NSCompoundPredicate(andPredicateWithSubpredicates: parts)
    }


    func setCategory(_ category: Category?, _ context: NSManagedObjectContext) {
        selectedCategory = category
        refreshBooks(context)
    }

    func setSearch(_ text: String, _ context: NSManagedObjectContext) {
        searchText = text
        refreshBooks(context)
    }


    func borrowBook(member: Member, book: Book, dueDays: Int = 7, _ context: NSManagedObjectContext) {
        guard book.isAvailable else { return }

        let loan = Loan(context: context)
        loan.id = UUID()
        loan.borrowedAt = Date()
        loan.dueAt = Calendar.current.date(byAdding: .day, value: dueDays, to: Date())!
        loan.member = member
        loan.book = book
        
        book.isAvailable = false
        saveContext(context)
    }

    func returnLoan(_ loan: Loan, _ context: NSManagedObjectContext) {
        loan.returnedAt = Date()
        loan.book?.isAvailable = true
        saveContext(context)
    }


    func createCategory(name: String, _ context: NSManagedObjectContext) {
        let c = Category(context: context)
        c.id = UUID()
        c.name = name.trimmingCharacters(in: .whitespacesAndNewlines)
        saveContext(context)
    }

    
    func createBook(title: String, author: String, isbn: String, category: Category?, _ context: NSManagedObjectContext) {
        let b = Book(context: context)
        b.id = UUID()
        b.title = title
        b.author = author
        b.isbn = isbn
        b.addedAt = Date()
        b.isAvailable = true
        b.category = category
        saveContext(context)
    }

    func deleteBook(_ book: Book, _ context: NSManagedObjectContext) {
        context.delete(book)
        saveContext(context)
    }


    func createMember(name: String, email: String, _ context: NSManagedObjectContext) {
        let m = Member(context: context)
        m.id = UUID()
        m.name = name
        m.email = email
        m.joinedAt = Date()
        saveContext(context)
    }

    func deleteMember(_ member: Member, _ context: NSManagedObjectContext) {
        context.delete(member)
        saveContext(context)
    }


    func saveContext(_ context: NSManagedObjectContext) {
        do {
            try context.save()
            refreshAll(context)
        } catch {
            fatalError("Core Data Save Error: \(error)")
        }
    }
}
