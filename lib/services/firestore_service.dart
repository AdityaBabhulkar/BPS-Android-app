import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Get all categories
  Stream<QuerySnapshot> getCategories() {
    return _db
        .collection('categories')
        .orderBy('order')
        .snapshots();
  }

  // Get articles by category
  Stream<QuerySnapshot> getArticlesByCategory(String categoryId) {
    return _db
        .collection('articles')
        .where('categoryId', isEqualTo: categoryId)
        .snapshots();
  }

  // Submit support query
  Future<void> submitSupportQuery(String userId, String message) async {
    await _db.collection('support_queries').add({
      'userId': userId,
      'message': message,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> seedDefaultCategories() async {
    final categories = [
      {'title': 'Loans', 'order': 1},
      {'title': 'Accounts', 'order': 2},
      {'title': 'Cards', 'order': 3},
      {'title': 'Digital Banking', 'order': 4},
      {'title': 'Govt Schemes', 'order': 5},
      {'title': 'Insurance', 'order': 6},
    ];

    final batch = _db.batch();
    for (var cat in categories) {
      final docRef = _db.collection('categories').doc();
      batch.set(docRef, cat);
    }
    await batch.commit();
  }

  Future<void> seedArticles() async {
    // Clear existing articles to remove duplicates
    final existingDocs = await _db.collection('articles').get();
    final batchDelete = _db.batch();
    for (var doc in existingDocs.docs) {
      batchDelete.delete(doc.reference);
    }
    await batchDelete.commit();

    final articles = [
      // LOANS
      {
        'id': 'personal_loan',
        'categoryId': 'loans',
        'title': 'Personal Loan',
        'imageUrl': 'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Personal Loan**
Get quick access to funds for your personal needs, be it a wedding, medical emergency, or a foreign trip.

**Key Features:**
• Attractive Interest Rates starting from 10.5% p.a.
• Flexible repayment tenure up to 60 months.
• No collateral or security required.
• Quick loan disbursement within 24 hours.

**Eligibility Criteria:**
• Salaried individuals aged 21-60 years.
• Self-employed professionals with stable income.
• Minimum monthly income: ₹15,000.
• Credit Score above 700 preferred.

**Documents Required:**
• Identity Proof (Aadhar/PAN/Passport)
• Address Proof (Electricity Bill/Rent Agreement)
• Last 3 months Bank Statements
• Salary Slips / ITR
        '''
      },
      {
        'id': 'home_loan',
        'categoryId': 'loans',
        'title': 'Home Loan',
        'imageUrl': 'https://images.unsplash.com/photo-1560518883-ce09059eeffa?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Home Loan**
Realize your dream of owning a home with our affordable housing finance solutions.

**Key Features:**
• Low interest rates starting from 8.35% p.a.
• Higher loan eligibility and longer tenure up to 30 years.
• Balance transfer facility available.
• PMAY subsidy benefits for eligible applicants.

**Eligibility:**
• Resident Indians.
• Age: 21 to 70 years at maturity.
• Steady source of income.

**Documents:**
• KYC Documents.
• Property Documents (Sale Agreement, Title Deed).
• Income Proof (Form 16/ITR).
        '''
      },
      {
        'id': 'gold_loan',
        'categoryId': 'loans',
        'title': 'Gold Loan',
        'imageUrl': 'https://plus.unsplash.com/premium_photo-1661281350976-59b9514e5364?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Gold Loan**
Unlock the value of your gold ornaments to meet your immediate financial requirements.

**Benefits:**
• Instant Loan Disbursement.
• Maximum value per gram.
• Safety and security of your ornaments.
• Pay only interest monthly.

**Requirements:**
• Minimal documentation.
• Quick valuation and approval.
        '''
      },
      {
        'id': 'vehicle_loan',
        'categoryId': 'loans',
        'title': 'Vehicle Loan',
        'imageUrl': 'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Vehicle Loan**
Drive home your dream car or bike with our hassle-free vehicle loans.

**Highlights:**
• Up to 100% On-Road Funding.
• Attractive interest rates.
• Minimal documentation for existing customers.
• Tenure up to 7 years.

**Types:**
• New Car Loan
• Used Car Loan
• Two-Wheeler Loan
        '''
      },
      
      // ACCOUNTS
      {
        'id': 'savings_account',
        'categoryId': 'accounts',
        'title': 'Savings Account',
        'imageUrl': 'https://images.unsplash.com/photo-1554224155-9732d5218778?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Savings Account**
A safe and convenient way to park your surplus funds while earning interest.

**Features:**
• Earn 4% - 6% interest p.a.
• Debit Card & Cheque Book facility.
• Internet & Mobile Banking access.
• Bill Payments and Auto-debit facilities.

**Min Balance:**
• Urban: ₹1000 - ₹3000
• Rural: ₹500
        '''
      },
      {
        'id': 'current_account',
        'categoryId': 'accounts',
        'title': 'Current Account',
        'imageUrl': 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Current Account**
Designed for businesses, traders, and entrepreneurs to manage frequent transactions properly.

**Benefits:**
• Unlimited withdrawals and deposits.
• High daily transaction limits.
• Overdraft facility available.
• Premium business debit card.
        '''
      },
      {
        'id': 'fd',
        'categoryId': 'accounts',
        'title': 'Fixed Deposit',
        'imageUrl': 'https://images.unsplash.com/photo-1620714223084-8fcacc6dfd8d?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Fixed Deposit (FD)**
Grow your savings with guaranteed returns and protection against market volatility.

**Highlights:**
• High interest rates up to 7.5% p.a.
• 0.50% extra interest for Senior Citizens.
• Flexible tenure from 7 days to 10 years.
• Loan against FD facility available (up to 90%).

**Types:**
• Cumulative FD (Interest at maturity)
• Non-Cumulative FD (Monthly/Quarterly payout)
        '''
      },

      // CARDS
      {
        'id': 'debit_card',
        'categoryId': 'cards',
        'title': 'Debit Card',
        'imageUrl': 'https://images.unsplash.com/photo-1563013544-824ae1b704d3?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Debit Card**
Access your funds anytime, anywhere directly from your savings account.

**Features:**
• Cash withdrawal at ATMs worldwide.
• Shop online and at POS terminals.
• Tap and Pay (Contactless) technology.
• Earn reward points on spends.

**Variants:**
• Classic, Platinum, and Signature cards suited to your lifestyle.
        '''
      },
      {
        'id': 'kisan_card',
        'categoryId': 'cards',
        'title': 'Kisan Card',
        'imageUrl': 'https://images.unsplash.com/photo-1595246140625-573b715d11dc?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Kisan Credit Card (KCC)**
A dedicated credit card for farmers to meet their agricultural and personal needs.

**Benefits:**
• Credit for crop expenses, maintenance, and consumption.
• Interest subvention (discount) for timely repayment.
• Personal Accident Insurance coverage.
• Valid for 5 years.
        '''
      },

      // DIGITAL BANKING
      {
        'id': 'mobile_banking',
        'categoryId': 'digital',
        'title': 'Mobile Banking',
        'imageUrl': 'https://images.unsplash.com/photo-1563986768609-322da13575f3?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Mobile Banking**
Your Bank in your Pocket. Manage your account 24/7.

**Services:**
• Check Balance & Mini Statement.
• Fund Transfer (IMPS, NEFT, RTGS).
• Bill Payments & Recharges.
• Request Cheque Book / Stop Cheque.
• Manage Debit Card limits.

**Security:**
• Biometric Login (Fingerprint/FaceID).
• MPIN protection for transactions.
        '''
      },
      {
        'id': 'upi_payments',
        'categoryId': 'digital',
        'title': 'UPI Payments',
        'imageUrl': 'https://images.unsplash.com/photo-1620712943543-bcc4688e7485?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Unified Payments Interface (UPI)**
The fastest way to pay directly from your bank account.

**How to use:**
1. Link your bank account to any UPI App.
2. Set a secure UPI PIN.
3. Scan QR code or enter Mobile Number to pay.

**Benefits:**
• Instant money transfer.
• No beneficiary details needed.
• Safe and secure.
• Available 24/7/365.
        '''
      },

      // GOVT SCHEMES
      {
        'id': 'pension_schemes',
        'categoryId': 'govt',
        'title': 'Pension Schemes',
        'imageUrl': 'https://images.unsplash.com/photo-1528605248644-14dd04022da1?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Pension Schemes**
Secure your retirement years with government-backed pension plans.

**1. Atal Pension Yojana (APY):**
• Guaranteed pension of ₹1000-₹5000 per month.
• Entry age: 18-40 years.
• Contribution depends on age and pension amount.

**2. National Pension System (NPS):**
• Market-linked returns.
• Tax benefits under 80CCD.
• Flexible investment options.
        '''
      },
      {
        'id': 'insurance_schemes',
        'categoryId': 'govt',
        'title': 'Govt Insurance Schemes',
        'imageUrl': 'https://images.unsplash.com/photo-1450101499163-c8848c66ca85?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Social Security Insurance Schemes**
Affordable insurance covers for every citizen.

**1. PM Jeevan Jyoti Bima Yojana (PMJJBY):**
• Life cover of ₹2 Lakhs.
• Premium: ₹436/year.
• Age: 18-50 years.

**2. PM Suraksha Bima Yojana (PMSBY):**
• Accidental cover of ₹2 Lakhs.
• Premium: ₹20/year.
• Age: 18-70 years.
        '''
      },

      // INSURANCE
      {
        'id': 'life_insurance',
        'categoryId': 'insurance',
        'title': 'Life Insurance',
        'imageUrl': 'https://images.unsplash.com/photo-1516733968668-dbdce39c4651?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Life Insurance**
Secure your family's financial future against life's uncertainties.

**Types of Plans:**
1. **Term Insurance**: Pure risk cover at low premium.
2. **Endowment Plan**: Insurance + Savings.
3. **ULIP**: Market-linked returns with insurance cover.

**Benefits:**
• Financial Security.
• Tax Benefits under Sec 80C.
• Loan facility against policy.
        '''
      },
      {
        'id': 'health_insurance',
        'categoryId': 'insurance',
        'title': 'Health Insurance',
        'imageUrl': 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**Health Insurance**
Protect your savings from medical emergencies with cashless hospitalization.

**Coverage:**
• Hospitalization expenses (Room, Doctor, Tests).
• Pre and Post-hospitalization costs.
• Day care procedures.

**Key Benefits:**
• Cashless treatment at network hospitals.
• Tax Savings under Sec 80D.
• No Claim Bonus (NCB).
        '''
      },
      {
        'id': 'general_insurance',
        'categoryId': 'insurance',
        'title': 'General Insurance',
        'imageUrl': 'https://images.unsplash.com/photo-1556742502-ec7c0e9f34b1?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
        'content': '''
**General Insurance**
Protect your assets like home, vehicle, and business against damages.

**1. Motor Insurance:**
• Third-party liability (Mandatory).
• Comprehensive cover (Own damage + 3rd party).

**2. Home Insurance:**
• Protects building and contents against Fire, Theft, and Natural Calamities.

**3. Travel Insurance:**
• Covers trip cancellation, lost baggage, and medical emergencies abroad.
        '''
      },
    ];

    final batch = _db.batch();
    for (var article in articles) {
      // Create a predictable ID: categoryId_id (e.g., loans_personal_loan)
      final docId = '${article['categoryId']}_${article['id']}';
      final docRef = _db.collection('articles').doc(docId);
      
      batch.set(docRef, {
        ...article,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }
    await batch.commit();
  }
}
