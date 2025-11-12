"""
Script to populate the database with 100 random members, skills, and assessments
"""
import random
import sys
from sqlalchemy.orm import Session
from app.database import SessionLocal, engine
from app.models import Base, User, Skill, SkillAssessment, Role, RequiredSkill

# Create tables
Base.metadata.create_all(bind=engine)

# Sample data
FIRST_NAMES = [
    "James", "Mary", "John", "Patricia", "Robert", "Jennifer", "Michael", "Linda",
    "William", "Elizabeth", "David", "Barbara", "Richard", "Susan", "Joseph", "Jessica",
    "Thomas", "Sarah", "Charles", "Karen", "Christopher", "Nancy", "Daniel", "Lisa",
    "Matthew", "Betty", "Anthony", "Margaret", "Mark", "Sandra", "Donald", "Ashley",
    "Steven", "Kimberly", "Paul", "Emily", "Andrew", "Donna", "Joshua", "Michelle",
    "Kenneth", "Carol", "Kevin", "Amanda", "Brian", "Dorothy", "George", "Melissa",
    "Edward", "Deborah", "Ronald", "Stephanie", "Timothy", "Rebecca", "Jason", "Sharon",
    "Jeffrey", "Laura", "Ryan", "Cynthia", "Jacob", "Kathleen", "Gary", "Amy",
    "Nicholas", "Angela", "Eric", "Shirley", "Jonathan", "Anna", "Stephen", "Brenda",
    "Larry", "Pamela", "Justin", "Emma", "Scott", "Nicole", "Brandon", "Helen",
    "Benjamin", "Samantha", "Samuel", "Katherine", "Frank", "Christine", "Gregory", "Debra",
    "Raymond", "Rachel", "Alexander", "Carolyn", "Patrick", "Janet", "Jack", "Virginia",
    "Dennis", "Maria", "Jerry", "Heather", "Tyler", "Diane", "Aaron", "Julie"
]

LAST_NAMES = [
    "Smith", "Johnson", "Williams", "Brown", "Jones", "Garcia", "Miller", "Davis",
    "Rodriguez", "Martinez", "Hernandez", "Lopez", "Wilson", "Anderson", "Thomas", "Taylor",
    "Moore", "Jackson", "Martin", "Lee", "Thompson", "White", "Harris", "Sanchez",
    "Clark", "Ramirez", "Lewis", "Robinson", "Walker", "Young", "Allen", "King",
    "Wright", "Scott", "Torres", "Nguyen", "Hill", "Flores", "Green", "Adams",
    "Nelson", "Baker", "Hall", "Rivera", "Campbell", "Mitchell", "Carter", "Roberts",
    "Gomez", "Phillips", "Evans", "Turner", "Diaz", "Parker", "Cruz", "Edwards",
    "Collins", "Reyes", "Stewart", "Morris", "Morales", "Murphy", "Cook", "Rogers",
    "Gutierrez", "Ortiz", "Morgan", "Cooper", "Peterson", "Bailey", "Reed", "Kelly",
    "Howard", "Ramos", "Kim", "Cox", "Ward", "Richardson", "Watson", "Brooks",
    "Chavez", "Wood", "James", "Bennett", "Gray", "Mendoza", "Ruiz", "Hughes"
]

ROLES = ["employee", "manager", "senior_developer", "junior_developer", "analyst", 
         "designer", "engineer", "consultant", "specialist", "coordinator"]

SKILLS_DATA = [
    # Technical Skills
    {"name": "Python", "category": "Programming", "description": "Python programming language"},
    {"name": "JavaScript", "category": "Programming", "description": "JavaScript programming language"},
    {"name": "Java", "category": "Programming", "description": "Java programming language"},
    {"name": "React", "category": "Frontend", "description": "React.js framework"},
    {"name": "Node.js", "category": "Backend", "description": "Node.js runtime"},
    {"name": "SQL", "category": "Database", "description": "Structured Query Language"},
    {"name": "MongoDB", "category": "Database", "description": "MongoDB NoSQL database"},
    {"name": "Docker", "category": "DevOps", "description": "Containerization with Docker"},
    {"name": "AWS", "category": "Cloud", "description": "Amazon Web Services"},
    {"name": "Git", "category": "Tools", "description": "Version control with Git"},
    
    # Soft Skills
    {"name": "Communication", "category": "Soft Skills", "description": "Verbal and written communication"},
    {"name": "Leadership", "category": "Soft Skills", "description": "Team leadership and management"},
    {"name": "Problem Solving", "category": "Soft Skills", "description": "Analytical problem solving"},
    {"name": "Teamwork", "category": "Soft Skills", "description": "Collaboration and teamwork"},
    {"name": "Time Management", "category": "Soft Skills", "description": "Effective time management"},
    {"name": "Project Management", "category": "Management", "description": "Project planning and execution"},
    {"name": "Agile/Scrum", "category": "Methodology", "description": "Agile and Scrum methodologies"},
    
    # Domain Skills
    {"name": "Data Analysis", "category": "Analytics", "description": "Data analysis and interpretation"},
    {"name": "Machine Learning", "category": "AI/ML", "description": "Machine learning algorithms"},
    {"name": "UI/UX Design", "category": "Design", "description": "User interface and experience design"},
    {"name": "API Development", "category": "Backend", "description": "RESTful API development"},
    {"name": "Testing", "category": "Quality", "description": "Software testing and QA"},
    {"name": "Security", "category": "Security", "description": "Cybersecurity and data protection"},
    {"name": "DevOps", "category": "DevOps", "description": "DevOps practices and CI/CD"},
]

def generate_email(first_name, last_name):
    """Generate a realistic email address"""
    domains = ["gmail.com", "yahoo.com", "outlook.com", "company.com", "techcorp.com"]
    formats = [
        f"{first_name.lower()}.{last_name.lower()}",
        f"{first_name.lower()}{last_name.lower()}",
        f"{first_name[0].lower()}{last_name.lower()}",
        f"{first_name.lower()}{random.randint(1, 99)}"
    ]
    return f"{random.choice(formats)}@{random.choice(domains)}"

def populate_skills(db: Session):
    """Create skills in the database"""
    print("Creating skills...")
    skills = []
    for skill_data in SKILLS_DATA:
        # Check if skill already exists
        existing = db.query(Skill).filter(Skill.name == skill_data["name"]).first()
        if not existing:
            skill = Skill(**skill_data)
            db.add(skill)
            skills.append(skill)
        else:
            skills.append(existing)
    db.commit()
    for skill in skills:
        db.refresh(skill)
    print(f"Created/Found {len(skills)} skills")
    return skills

def populate_users(db: Session, count=100):
    """Create random users"""
    print(f"Creating {count} users...")
    users = []
    used_emails = set()
    
    for i in range(count):
        first_name = random.choice(FIRST_NAMES)
        last_name = random.choice(LAST_NAMES)
        name = f"{first_name} {last_name}"
        
        # Ensure unique email
        email = generate_email(first_name, last_name)
        attempts = 0
        while email in used_emails and attempts < 10:
            email = generate_email(first_name, last_name)
            attempts += 1
        
        if email in used_emails:
            email = f"{first_name.lower()}.{last_name.lower()}.{i}@company.com"
        
        used_emails.add(email)
        role = random.choice(ROLES)
        
        user = User(name=name, email=email, role=role)
        db.add(user)
        users.append(user)
    
    db.commit()
    for user in users:
        db.refresh(user)
    print(f"Created {len(users)} users")
    return users

def populate_assessments(db: Session, users, skills):
    """Create random skill assessments for users"""
    print("Creating skill assessments...")
    assessment_count = 0
    
    for user in users:
        # Each user gets 3-8 random skills
        num_skills = random.randint(3, 8)
        user_skills = random.sample(skills, min(num_skills, len(skills)))
        
        for skill in user_skills:
            # Random skill level between 1-10
            current_level = round(random.uniform(1.0, 10.0), 1)
            
            # Some notes
            notes_options = [
                None,
                f"Assessed on {random.choice(['2024-01', '2024-02', '2024-03', '2024-04', '2024-05'])}",
                "Self-assessed",
                "Manager reviewed",
                "Certified",
                None
            ]
            notes = random.choice(notes_options)
            
            assessment = SkillAssessment(
                user_id=user.id,
                skill_id=skill.id,
                current_level=current_level,
                notes=notes
            )
            db.add(assessment)
            assessment_count += 1
    
    db.commit()
    print(f"Created {assessment_count} skill assessments")

def populate_roles(db: Session, skills):
    """Create some sample roles with required skills"""
    print("Creating roles...")
    
    role_data = [
        {
            "name": "Senior Full Stack Developer",
            "description": "Experienced full stack developer role",
            "required_skills": [
                ("Python", 8.0), ("JavaScript", 8.0), ("React", 7.0), 
                ("Node.js", 7.0), ("SQL", 7.0), ("Git", 8.0)
            ]
        },
        {
            "name": "Data Analyst",
            "description": "Data analysis and reporting role",
            "required_skills": [
                ("Python", 7.0), ("SQL", 8.0), ("Data Analysis", 9.0),
                ("Communication", 7.0), ("Problem Solving", 8.0)
            ]
        },
        {
            "name": "Project Manager",
            "description": "Project management and coordination",
            "required_skills": [
                ("Project Management", 9.0), ("Communication", 9.0),
                ("Leadership", 8.0), ("Agile/Scrum", 8.0), ("Time Management", 8.0)
            ]
        },
        {
            "name": "UI/UX Designer",
            "description": "User interface and experience design",
            "required_skills": [
                ("UI/UX Design", 9.0), ("Communication", 7.0),
                ("Problem Solving", 7.0), ("Teamwork", 7.0)
            ]
        }
    ]
    
    for role_info in role_data:
        # Check if role exists
        existing_role = db.query(Role).filter(Role.name == role_info["name"]).first()
        if existing_role:
            role = existing_role
        else:
            role = Role(name=role_info["name"], description=role_info["description"])
            db.add(role)
            db.commit()
            db.refresh(role)
        
        # Add required skills
        for skill_name, required_level in role_info["required_skills"]:
            skill = next((s for s in skills if s.name == skill_name), None)
            if skill:
                # Check if required skill already exists
                existing = db.query(RequiredSkill).filter(
                    RequiredSkill.role_id == role.id,
                    RequiredSkill.skill_id == skill.id
                ).first()
                if not existing:
                    required_skill = RequiredSkill(
                        role_id=role.id,
                        skill_id=skill.id,
                        required_level=required_level
                    )
                    db.add(required_skill)
        
        db.commit()
    
    print("Created roles with required skills")

def main():
    """Main function to populate database"""
    db = SessionLocal()
    try:
        print("=" * 50)
        print("Populating database with random data...")
        print("=" * 50)
        
        # Create skills
        skills = populate_skills(db)
        
        # Create users
        users = populate_users(db, count=100)
        
        # Create assessments
        populate_assessments(db, users, skills)
        
        # Create roles
        populate_roles(db, skills)
        
        print("=" * 50)
        print("Database population completed successfully!")
        print("=" * 50)
        print(f"Total users: {len(users)}")
        print(f"Total skills: {len(skills)}")
        print(f"Total assessments: {db.query(SkillAssessment).count()}")
        print(f"Total roles: {db.query(Role).count()}")
        
    except Exception as e:
        print(f"Error: {e}")
        db.rollback()
        raise
    finally:
        db.close()

if __name__ == "__main__":
    main()

