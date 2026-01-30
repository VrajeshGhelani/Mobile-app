import '../../models/career_domain.dart';
import '../../models/roadmap.dart';
import '../../features/skills/models/skill_recommendation.dart';
import 'firestore_service.dart';

/// ============================================================
/// SEED SERVICE
/// ============================================================
/// 
/// Seeds initial data into Firestore including career domains
/// and roadmaps for 5 career paths.
/// ============================================================

class SeedService {
  final FirestoreService _firestoreService = FirestoreService();

  /// Seed all initial data
  Future<void> seedAllData() async {
    await _seedCareerDomains();
    await _seedRoadmaps();
    await _seedSkillRecommendations();
  }

  /// Seed career domains
  Future<void> _seedCareerDomains() async {
    final domains = [
      CareerDomain(
        id: 'software_developer',
        title: 'Software Developer',
        description: 'Build web/mobile apps and software systems.',
        iconName: 'computer',
        colorHex: '#6750A4',
        keySkills: ['Programming', 'Problem Solving', 'System Design'],
        salaryRange: '\$70,000 - \$150,000',
        timeToJobReady: '8-12 months',
      ),
      CareerDomain(
        id: 'data_scientist',
        title: 'Data Scientist',
        description: 'Analyze data to help organizations make better decisions.',
        iconName: 'analytics',
        colorHex: '#2196F3',
        keySkills: ['Python', 'Statistics', 'Machine Learning'],
        salaryRange: '\$80,000 - \$160,000',
        timeToJobReady: '10-14 months',
      ),
      CareerDomain(
        id: 'cybersecurity_analyst',
        title: 'Cybersecurity Analyst',
        description: 'Protect organizations from cyber threats.',
        iconName: 'security',
        colorHex: '#4CAF50',
        keySkills: ['Network Security', 'Ethical Hacking', 'SIEM'],
        salaryRange: '\$75,000 - \$140,000',
        timeToJobReady: '10-14 months',
      ),
      CareerDomain(
        id: 'ui_ux_designer',
        title: 'UI/UX Designer',
        description: 'Create intuitive and beautiful user interfaces.',
        iconName: 'design_services',
        colorHex: '#E91E63',
        keySkills: ['Figma', 'User Research', 'Prototyping'],
        salaryRange: '\$60,000 - \$120,000',
        timeToJobReady: '6-10 months',
      ),
      CareerDomain(
        id: 'cloud_engineer',
        title: 'Cloud Engineer',
        description: 'Design, deploy, and manage cloud infrastructure and services.',
        iconName: 'cloud',
        colorHex: '#FF9800',
        keySkills: ['Linux', 'Networking', 'AWS/Azure/GCP', 'IaC'],
        salaryRange: '\$80,000 - \$150,000',
        timeToJobReady: '8-12 months',
      ),
    ];

    for (final domain in domains) {
      await _firestoreService.setCareerDomain(domain);
    }
  }

  /// Seed roadmaps
  Future<void> _seedRoadmaps() async {
    final roadmaps = [
      _createSoftwareDeveloperRoadmap(),
      _createDataScientistRoadmap(),
      _createUiUxDesignerRoadmap(),
      _createCybersecurityRoadmap(),
      _createCloudEngineerRoadmap(),
    ];

    for (final roadmap in roadmaps) {
      await _firestoreService.setRoadmap(roadmap);
    }
  }

  /// Seed skills & certifications recommendations per domain
  Future<void> _seedSkillRecommendations() async {
    final recommendations = [
      // Software Developer
      SkillRecommendation(
        id: 'rec_software_developer',
        domainId: 'software_developer',
        skills: [
          'Programming in JavaScript or Python',
          'Data Structures & Algorithms',
          'Git & GitHub',
          'REST APIs',
          'SQL & NoSQL Databases',
          'Frontend (React or Flutter)',
          'Basic DevOps (CI/CD, Docker)',
        ],
        certifications: [
          CertificationSuggestion(
            name: 'Meta Front-End Developer',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'Google IT Automation with Python',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'The Complete JavaScript Course',
            platform: 'Udemy',
          ),
        ],
      ),

      // Data Scientist
      SkillRecommendation(
        id: 'rec_data_scientist',
        domainId: 'data_scientist',
        skills: [
          'Python for Data Analysis',
          'Statistics & Probability',
          'Machine Learning with scikit-learn',
          'SQL & Data Warehousing',
          'Data Visualization (Matplotlib, Seaborn)',
          'Deep Learning (TensorFlow or PyTorch)',
        ],
        certifications: [
          CertificationSuggestion(
            name: 'Google Data Analytics Professional Certificate',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'IBM Data Science Professional Certificate',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'Python for Data Science and Machine Learning Bootcamp',
            platform: 'Udemy',
          ),
        ],
      ),

      // Cybersecurity Analyst
      SkillRecommendation(
        id: 'rec_cybersecurity_analyst',
        domainId: 'cybersecurity_analyst',
        skills: [
          'Networking Fundamentals (TCP/IP, DNS)',
          'Linux & Windows Administration',
          'Security Fundamentals (CIA triad, OWASP)',
          'SIEM & Log Analysis',
          'Vulnerability Assessment & Pen Testing Basics',
          'Incident Response',
        ],
        certifications: [
          CertificationSuggestion(
            name: 'Google Cybersecurity Professional Certificate',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'CompTIA Security+ Prep',
            platform: 'Udemy',
          ),
          CertificationSuggestion(
            name: 'IBM Cybersecurity Analyst Professional Certificate',
            platform: 'Coursera',
          ),
        ],
      ),

      // UI/UX Designer
      SkillRecommendation(
        id: 'rec_ui_ux_designer',
        domainId: 'ui_ux_designer',
        skills: [
          'Design Principles (Color, Typography, Layout)',
          'User Research & Personas',
          'Wireframing & Prototyping',
          'Figma / Adobe XD',
          'Interaction & Motion Design',
          'Design Systems & Accessibility',
        ],
        certifications: [
          CertificationSuggestion(
            name: 'Google UX Design Professional Certificate',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'UI/UX Design Specialization',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'User Experience Design Essentials – Figma UI/UX',
            platform: 'Udemy',
          ),
        ],
      ),

      // Cloud Engineer
      SkillRecommendation(
        id: 'rec_cloud_engineer',
        domainId: 'cloud_engineer',
        skills: [
          'Linux & Shell Scripting',
          'Networking & HTTP Fundamentals',
          'Cloud Fundamentals (AWS/Azure/GCP)',
          'Infrastructure as Code (Terraform)',
          'Containers & Kubernetes',
          'Monitoring & Logging',
          'CI/CD Pipelines',
        ],
        certifications: [
          CertificationSuggestion(
            name: 'AWS Cloud Practitioner Essentials',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'Google Associate Cloud Engineer Preparation',
            platform: 'Coursera',
          ),
          CertificationSuggestion(
            name: 'AZ-104 Microsoft Azure Administrator',
            platform: 'Udemy',
          ),
        ],
      ),
    ];

    for (final rec in recommendations) {
      await _firestoreService.setSkillRecommendation(rec);
    }
  }

  Roadmap _createSoftwareDeveloperRoadmap() {
    return Roadmap(
      id: 'roadmap_software_developer',
      careerDomainId: 'software_developer',
      title: 'Full Stack Developer Path',
      description: 'Comprehensive roadmap to become a job-ready software developer.',
      durationMonths: 12,
      difficultyLevel: 'Beginner to Advanced',
      steps: [
        RoadmapStep(order: 0, title: 'Programming Fundamentals', description: 'Learn Python/JavaScript basics, variables, control structures, and OOP.', durationWeeks: 8, skills: ['Python', 'JavaScript', 'OOP'], resources: ['freeCodeCamp', 'CS50'], certifications: ['freeCodeCamp JavaScript'], tips: 'Practice daily on LeetCode.'),
        RoadmapStep(order: 1, title: 'Data Structures & Algorithms', description: 'Master arrays, trees, graphs, and algorithmic thinking.', durationWeeks: 8, skills: ['Arrays', 'Trees', 'Big O'], resources: ['NeetCode 150', 'LeetCode'], certifications: ['HackerRank Certificate'], tips: 'Solve 100+ problems.'),
        RoadmapStep(order: 2, title: 'Web Development Basics', description: 'Learn HTML, CSS, JavaScript for web interfaces.', durationWeeks: 6, skills: ['HTML5', 'CSS3', 'JavaScript'], resources: ['The Odin Project', 'MDN'], certifications: ['freeCodeCamp Web Design'], tips: 'Build 3 static websites.'),
        RoadmapStep(order: 3, title: 'Frontend Framework', description: 'Learn React.js and state management.', durationWeeks: 8, skills: ['React.js', 'Hooks', 'Redux'], resources: ['React Docs', 'Scrimba'], certifications: ['Meta Frontend Certificate'], tips: 'Build a complete project.'),
        RoadmapStep(order: 4, title: 'Backend Development', description: 'Learn Node.js, Express, REST APIs.', durationWeeks: 8, skills: ['Node.js', 'Express', 'REST APIs'], resources: ['Node.js Guides', 'Express Docs'], certifications: ['MongoDB Developer'], tips: 'Build APIs for your frontend.'),
        RoadmapStep(order: 5, title: 'Database Management', description: 'Learn SQL and NoSQL databases.', durationWeeks: 4, skills: ['SQL', 'PostgreSQL', 'MongoDB'], resources: ['PostgreSQL Tutorial', 'MongoDB University'], certifications: ['MongoDB Associate'], tips: 'Design schemas for projects.'),
        RoadmapStep(order: 6, title: 'DevOps & Deployment', description: 'Learn Git, Docker, CI/CD, cloud deployment.', durationWeeks: 4, skills: ['Git', 'Docker', 'AWS'], resources: ['Docker Getting Started', 'AWS Tutorials'], certifications: ['AWS Cloud Practitioner'], tips: 'Deploy 2+ projects.'),
        RoadmapStep(order: 7, title: 'Portfolio Projects', description: 'Build 3-5 substantial full-stack projects.', durationWeeks: 8, skills: ['Full Stack', 'Project Planning'], resources: ['GitHub Portfolio Guide'], certifications: [], tips: 'Quality over quantity.'),
      ],
    );
  }

  Roadmap _createDataScientistRoadmap() {
    return Roadmap(
      id: 'roadmap_data_scientist',
      careerDomainId: 'data_scientist',
      title: 'Data Science & ML Path',
      description: 'Complete roadmap for data science and machine learning.',
      durationMonths: 14,
      difficultyLevel: 'Intermediate',
      steps: [
        RoadmapStep(order: 0, title: 'Python for Data Science', description: 'Master NumPy, Pandas for data manipulation.', durationWeeks: 6, skills: ['Python', 'NumPy', 'Pandas'], resources: ['Kaggle Python', 'DataCamp'], certifications: ['DataCamp Python'], tips: 'Use Jupyter notebooks.'),
        RoadmapStep(order: 1, title: 'Statistics & Mathematics', description: 'Learn probability, distributions, linear algebra.', durationWeeks: 8, skills: ['Statistics', 'Probability', 'Linear Algebra'], resources: ['Khan Academy', 'StatQuest'], certifications: [], tips: 'Focus on intuition.'),
        RoadmapStep(order: 2, title: 'Data Visualization', description: 'Master Matplotlib, Seaborn, Plotly.', durationWeeks: 4, skills: ['Matplotlib', 'Seaborn', 'Plotly'], resources: ['Seaborn Docs', 'Plotly Tutorial'], certifications: [], tips: 'Create charts for every project.'),
        RoadmapStep(order: 3, title: 'SQL & Databases', description: 'Master SQL for data extraction.', durationWeeks: 4, skills: ['SQL', 'PostgreSQL', 'Query Optimization'], resources: ['Mode SQL Tutorial', 'LeetCode SQL'], certifications: ['Google Data Analytics'], tips: 'Practice complex JOINs.'),
        RoadmapStep(order: 4, title: 'Machine Learning', description: 'Learn supervised/unsupervised ML with Scikit-learn.', durationWeeks: 10, skills: ['Scikit-learn', 'Regression', 'Classification'], resources: ['Andrew Ng Course', 'Kaggle ML'], certifications: ['Google ML Crash Course'], tips: 'Participate in Kaggle.'),
        RoadmapStep(order: 5, title: 'Deep Learning', description: 'Learn TensorFlow/PyTorch, neural networks.', durationWeeks: 10, skills: ['TensorFlow', 'PyTorch', 'CNNs'], resources: ['Fast.ai', 'Deep Learning Specialization'], certifications: ['TensorFlow Developer'], tips: 'Start with pre-trained models.'),
        RoadmapStep(order: 6, title: 'MLOps & Deployment', description: 'Deploy ML models with FastAPI, cloud services.', durationWeeks: 6, skills: ['FastAPI', 'Docker', 'MLflow'], resources: ['Made With ML', 'AWS ML Guide'], certifications: ['AWS ML Specialty'], tips: 'Deploy end-to-end projects.'),
        RoadmapStep(order: 7, title: 'Portfolio & Kaggle', description: 'Build portfolio, compete on Kaggle.', durationWeeks: 8, skills: ['Portfolio', 'Technical Writing'], resources: ['Kaggle Competitions', 'Medium'], certifications: [], tips: 'Top 10% Kaggle boosts profile.'),
      ],
    );
  }

  Roadmap _createUiUxDesignerRoadmap() {
    return Roadmap(
      id: 'roadmap_ui_ux_designer',
      careerDomainId: 'ui_ux_designer',
      title: 'Product Design Path',
      description: 'Comprehensive roadmap to become a UI/UX designer.',
      durationMonths: 10,
      difficultyLevel: 'Beginner',
      steps: [
        RoadmapStep(order: 0, title: 'Design Fundamentals', description: 'Learn color theory, typography, layout principles.', durationWeeks: 6, skills: ['Color Theory', 'Typography', 'Layout'], resources: ['Refactoring UI', 'Canva Design School'], certifications: [], tips: 'Build inspiration collection.'),
        RoadmapStep(order: 1, title: 'UX Research', description: 'Learn user research, personas, journey maps.', durationWeeks: 6, skills: ['User Research', 'Personas', 'Journey Mapping'], resources: ['NN Group Articles', 'Google UX Course'], certifications: ['Google UX Design'], tips: 'Practice user interviews.'),
        RoadmapStep(order: 2, title: 'Figma Mastery', description: 'Master Figma for UI design and prototyping.', durationWeeks: 8, skills: ['Figma', 'Components', 'Auto Layout'], resources: ['Figma Tutorials', 'Figma Community'], certifications: [], tips: 'Recreate existing designs.'),
        RoadmapStep(order: 3, title: 'Design Systems', description: 'Learn to create design systems and tokens.', durationWeeks: 6, skills: ['Design Tokens', 'Component Libraries', 'Style Guides'], resources: ['Material Design', 'Apple HIG'], certifications: [], tips: 'Study existing systems.'),
        RoadmapStep(order: 4, title: 'Motion Design', description: 'Learn micro-interactions and animations.', durationWeeks: 4, skills: ['Micro-interactions', 'Animation', 'Prototyping'], resources: ['Figma Smart Animate', 'LottieFiles'], certifications: [], tips: 'Subtle animations enhance UX.'),
        RoadmapStep(order: 5, title: 'Accessibility', description: 'Learn WCAG and inclusive design.', durationWeeks: 4, skills: ['WCAG', 'Accessibility Testing', 'Inclusive Design'], resources: ['A11y Project', 'WCAG Guidelines'], certifications: ['IAAP CPACC'], tips: 'Design for extreme cases first.'),
        RoadmapStep(order: 6, title: 'Portfolio & Case Studies', description: 'Build portfolio with 3-5 case studies.', durationWeeks: 8, skills: ['Case Studies', 'Presentation', 'Portfolio'], resources: ['Bestfolios', 'UX Portfolio Formula'], certifications: [], tips: 'Show process, not just finals.'),
      ],
    );
  }

  Roadmap _createCloudEngineerRoadmap() {
    return Roadmap(
      id: 'roadmap_cloud_engineer',
      careerDomainId: 'cloud_engineer',
      title: 'Cloud Engineering Path',
      description: 'Roadmap to become a job-ready cloud engineer.',
      durationMonths: 12,
      difficultyLevel: 'Beginner to Intermediate',
      steps: [
        RoadmapStep(order: 0, title: 'Linux Fundamentals', description: 'Learn Linux CLI, filesystems, permissions, processes.', durationWeeks: 6, skills: ['Linux', 'CLI'], resources: ['Linux Journey', 'OverTheWire'], certifications: ['Linux Essentials'], tips: 'Use Linux daily (WSL is fine).'),
        RoadmapStep(order: 1, title: 'Networking Basics', description: 'Master TCP/IP, DNS, HTTP, load balancing concepts.', durationWeeks: 6, skills: ['TCP/IP', 'DNS', 'HTTP'], resources: ['Practical Networking', 'Cloudflare Learning'], certifications: [], tips: 'Understand how requests flow end-to-end.'),
        RoadmapStep(order: 2, title: 'Cloud Fundamentals', description: 'Learn core cloud services: compute, storage, IAM, VPC.', durationWeeks: 8, skills: ['IAM', 'VPC', 'Compute', 'Storage'], resources: ['AWS Skill Builder', 'Azure Learn', 'GCP Skills Boost'], certifications: ['AWS Cloud Practitioner'], tips: 'Pick one cloud and go deep.'),
        RoadmapStep(order: 3, title: 'Infrastructure as Code', description: 'Automate infra using Terraform/CloudFormation.', durationWeeks: 6, skills: ['Terraform', 'IaC'], resources: ['Terraform Docs', 'HashiCorp Learn'], certifications: ['Terraform Associate'], tips: 'Version-control everything.'),
        RoadmapStep(order: 4, title: 'Containers & Kubernetes', description: 'Learn Docker fundamentals and Kubernetes basics.', durationWeeks: 8, skills: ['Docker', 'Kubernetes'], resources: ['Docker Docs', 'Kubernetes Basics'], certifications: ['CKA (optional)'], tips: 'Practice deploying simple apps.'),
        RoadmapStep(order: 5, title: 'CI/CD & DevOps', description: 'Build pipelines with GitHub Actions and deploy safely.', durationWeeks: 6, skills: ['CI/CD', 'GitHub Actions'], resources: ['GitHub Actions Docs'], certifications: [], tips: 'Automate tests and deployments.'),
        RoadmapStep(order: 6, title: 'Monitoring & Security', description: 'Logs, metrics, alerting, least privilege, secrets.', durationWeeks: 6, skills: ['Monitoring', 'Security'], resources: ['Prometheus', 'CloudWatch/Azure Monitor'], certifications: [], tips: 'Monitoring is non-negotiable.'),
        RoadmapStep(order: 7, title: 'Portfolio Projects', description: 'Build 2-3 infra projects (IaC + deploy + monitoring).', durationWeeks: 8, skills: ['Architecture', 'Cloud Deployment'], resources: ['GitHub Portfolio'], certifications: [], tips: 'Document with diagrams + README.'),
      ],
    );
  }

  Roadmap _createCybersecurityRoadmap() {
    return Roadmap(
      id: 'roadmap_cybersecurity_analyst',
      careerDomainId: 'cybersecurity_analyst',
      title: 'Cybersecurity Career Path',
      description: 'Comprehensive roadmap to become a cybersecurity analyst.',
      durationMonths: 14,
      difficultyLevel: 'Intermediate',
      steps: [
        RoadmapStep(order: 0, title: 'IT Fundamentals', description: 'Learn hardware, operating systems, troubleshooting.', durationWeeks: 6, skills: ['Hardware', 'Windows', 'Linux'], resources: ['CompTIA A+ Guide', 'Professor Messer'], certifications: ['CompTIA A+'], tips: 'Set up a home lab.'),
        RoadmapStep(order: 1, title: 'Networking', description: 'Master TCP/IP, DNS, firewalls, protocols.', durationWeeks: 8, skills: ['TCP/IP', 'DNS', 'Firewalls', 'Wireshark'], resources: ['Network+ Guide', 'Practical Networking'], certifications: ['CompTIA Network+'], tips: 'Use Wireshark daily.'),
        RoadmapStep(order: 2, title: 'Security Fundamentals', description: 'Learn CIA triad, encryption, vulnerabilities.', durationWeeks: 8, skills: ['CIA Triad', 'Encryption', 'OWASP Top 10'], resources: ['Security+ Guide', 'Cybrary'], certifications: ['CompTIA Security+'], tips: 'Security+ often required.'),
        RoadmapStep(order: 3, title: 'Linux & Scripting', description: 'Master Linux CLI, Python/Bash scripting.', durationWeeks: 6, skills: ['Linux CLI', 'Bash', 'Python'], resources: ['OverTheWire', 'Automate Boring Stuff'], certifications: ['Linux+'], tips: 'Scripting sets you apart.'),
        RoadmapStep(order: 4, title: 'Security Operations', description: 'Learn SIEM, log analysis, SOC workflows.', durationWeeks: 8, skills: ['SIEM', 'Log Analysis', 'Splunk'], resources: ['Splunk Fundamentals', 'TryHackMe SOC'], certifications: ['Splunk Certified', 'BTL1'], tips: 'Practice with sample logs.'),
        RoadmapStep(order: 5, title: 'Ethical Hacking', description: 'Learn penetration testing, vulnerability scanning.', durationWeeks: 10, skills: ['Penetration Testing', 'Kali Linux', 'Nmap'], resources: ['TryHackMe', 'Hack The Box'], certifications: ['PenTest+', 'eJPT'], tips: 'Practice CTF challenges.'),
        RoadmapStep(order: 6, title: 'Incident Response', description: 'Learn incident handling, forensics, threat hunting.', durationWeeks: 8, skills: ['Incident Response', 'Forensics', 'MITRE ATT&CK'], resources: ['SANS Guide', 'MITRE ATT&CK'], certifications: ['GCIH'], tips: 'Document lab exercises.'),
        RoadmapStep(order: 7, title: 'Career Preparation', description: 'Build portfolio, prepare for interviews.', durationWeeks: 6, skills: ['Portfolio', 'Interview Prep', 'Networking'], resources: ['Security Meetups', 'LinkedIn Groups'], certifications: [], tips: 'Attend conferences.'),
      ],
    );
  }
}
