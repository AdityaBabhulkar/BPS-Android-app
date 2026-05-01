import 'package:flutter/material.dart';
import '../../widgets/app_drawer.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image ("Who We Are")
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://assets.zyrosite.com/cdn-cgi/image/format=auto,w=768,h=750,fit=crop/Yle42KGl0JUQGXv1/img-20250905-wa0045-A85M2L8qwJfBlM7N.jpg',
                 height: 300,
                 width: double.infinity,
                 fit: BoxFit.cover,
                 errorBuilder: (context, error, stackTrace) => Container(
                   height: 200, 
                   color: Colors.grey[300], 
                   child: const Center(child: Icon(Icons.business, size: 64, color: Colors.grey)),
                 ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Introduction
            Text('Who We Are', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
            const SizedBox(height: 8),
            // ... (rest of intro text remains same)
            const Text(
              'Bhagya Lakshmi Pant Sanstha is a trusted co-operative bank committed to financial inclusion, community development, and secure banking solutions. Established with the vision of empowering individuals and businesses, we serve our members with honesty, transparency, and care.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 24),

            // Mission
            Text('Our Mission', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
             const SizedBox(height: 8),
            _buildBulletPoint('Promote savings and financial discipline.'),
            _buildBulletPoint('Provide easy access to affordable credit.'),
            _buildBulletPoint('Support self-reliance and entrepreneurship.'),
            _buildBulletPoint('Encourage community development and co-operation.'),
            const SizedBox(height: 24),

            // Journey
             Text('Our Journey', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
             const SizedBox(height: 8),
             const Text(
              'From a small community-based initiative to a well-established co-operative bank, Bhagya Lakshmi Pant Sanstha has grown by serving thousands of members, providing loans, savings schemes, and deposit services that contribute to financial stability and community prosperity.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
             const SizedBox(height: 24),
            // Board of Directors
            Text('Board of Directors', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildDirectorCard(
              context, 
              'Gulab Chhaware', 
              'Chairperson',
              'https://assets.zyrosite.com/cdn-cgi/image/format=auto,w=375,h=478,fit=crop,trim=4.8;0;4.8;0/Yle42KGl0JUQGXv1/img-20250916-wa0001-mnl4nOwjaQUWlE0x.jpg',
            ),
            _buildDirectorCard(
              context, 
              'Rajaram Gomkale', 
              'Vice Chairman',
              'https://assets.zyrosite.com/cdn-cgi/image/format=auto,w=375,h=478,fit=crop,trim=5.495327102803738;0;5.495327102803738;0/Yle42KGl0JUQGXv1/img-20250916-wa0002-Aq2Gej9785iRQqo6.jpg',
            ),
            _buildDirectorCard(
              context, 
              'Pankaj Narkhedkar', 
              'CEO',
              'https://assets.zyrosite.com/cdn-cgi/image/format=auto,w=375,h=320,fit=crop,trim=71.1016713091922;0;71.1016713091922;0/Yle42KGl0JUQGXv1/img-20250916-wa0003-A85M2LxBPvSwz2lW.jpg',
            ),
            _buildDirectorCard(
              context, 
              'Aashish Bagdi', 
              'Admin',
              'https://assets.zyrosite.com/cdn-cgi/image/format=auto,w=375,h=722,fit=crop,trim=86.48648648648648;0;86.48648648648648;0/Yle42KGl0JUQGXv1/img-20250916-wa0004-A3Qla1eXnysbaj6W.jpg',
            ),
            _buildDirectorCard(
              context, 
              'Waman Nakade', 
              'General Admin',
              'https://assets.zyrosite.com/cdn-cgi/image/format=auto,w=375,h=478,fit=crop,trim=0;57.24;0;57.24/Yle42KGl0JUQGXv1/img-20250916-wa0005-AoP4ZxXMELfPB20d.jpg',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  Widget _buildDirectorCard(BuildContext context, String name, String role, String imageUrl) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.network(
            imageUrl,
            height: 400, // Large height for clear visibility
            fit: BoxFit.cover,
            alignment: Alignment.topCenter, // Focus on faces usually at top
            errorBuilder: (context, error, stackTrace) => Container(
              height: 400,
              color: Colors.grey.withOpacity(0.2),
              child: const Icon(Icons.person, size: 100, color: Colors.grey),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  role,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
