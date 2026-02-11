# Campus Library Management System
**Midterm Assessment 4 - iOS Development**

A professional SwiftUI application built to manage a campus library ecosystem. This project demonstrates advanced Core Data implementation, including complex relationships, data persistence, and a modern "Ecommerce-style" UI.

## 🚀 Features

* **Dynamic Books Tab:** Features a search bar and horizontal category "capsules" to filter the library collection in real-time.
* **Member Management:** CRUD operations for library patrons including name, email, and registration tracking.
* **Transactional Borrowing:** A dedicated borrowing flow that links members to books, handles due dates, and manages book availability.
* **Admin Dashboard:** Centralized management for book categories and a global history log of all library loans.

---

## 📸 Screenshots

| Books Gallery | Member Directory |
|:---:|:---:|
| <img src="Midterm_Assessment4/Screenshots/Books.png" width="300" alt="Books Screen"> | <img src="Midterm_Assessment4/Screenshots/Members.png" width="300" alt="Members Screen"> |
| *Browsing & Filtering* | *Admin* |

| Borrowing Flow | Global Loans |
|:---:|:---:|
| <img src="Midterm_Assessment4/Screenshots/MemberDetails.png" width="300" alt="Borrow Screen"> | <img src="Midterm_Assessment4/Screenshots/Loans.png" width="300" alt="Loans Screen"> |
| *Book Assignment* | *History & Returns* |

---

## 🛠 Setup & Installation

### Prerequisites
* **Xcode 15.0+**
* **iOS 17.0+** (Target Simulator or Device)
* **Swift 5.9+**

### Steps
1.  **Clone the Repository**
    ```bash
    git clone [https://github.com/YOUR_USERNAME/Midterm_Assessment4.git](https://github.com/YOUR_USERNAME/Midterm_Assessment4.git)
    ```
2.  **Open Project**
    Navigate to the folder and open `Midterm_Assessment4.xcodeproj`.
3.  **Build and Run**
    Select your preferred iPhone simulator and press `Cmd + R`.

---

## 🏗 Data Architecture

This application utilizes a robust Core Data schema to maintain data integrity:

* **Entities:** `Book`, `Member`, `Category`, and `Loan`.
* **Relationships:**
    * **Category ↔ Book:** One-to-Many (Books are classified by category).
    * **Member ↔ Loan:** One-to-Many (A member can have multiple active/past loans).
    * **Book ↔ Loan:** One-to-One (A specific loan refers to exactly one book).
* **Logic Layer:** The `LibraryHolder` class serves as the `ObservableObject` brain, managing `NSFetchRequests`, `NSPredicates` for filtering, and the `viewContext` for saving.



---

## 📝 Usage Note
To test the full functionality of the app:
1.  Navigate to the **Admin** tab and create at least two Categories (e.g., "Fiction", "Reference").
2.  Add a **Book** and assign it to a category.
3.  Create a **Member** in the Members tab.
4.  Tap the member to open their **Profile**, and use the **Borrow** button to assign the book to that member.
