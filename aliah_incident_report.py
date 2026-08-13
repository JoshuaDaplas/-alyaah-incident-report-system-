vali_incident_type = [
    "lost id",
    "room issue",
    "lab equipment damage",
    "bullying",
]
min_incident_type = 15

def evaluate_initial_status(incident_type, priority, description, has_evidence):
    if incident_type.strip().lower() not in vali_incident_type:
        return "Rejected"
    if len(description.strip()) < min_incident_type:
        return "Needs Revision"
    if priority.strip().lower() == "high" and has_evidence:
        return "For Review"
    return "On Progress"

def submit_report():
    print("\n=== SUBMIT NEW REPORT ===")
    reporter_name = input("Enter Reporter Name: ")
    incident_type = input("Enter incident type (lost id / room issue / lab equipment damage / bullying): ")
    priority = input("Enter priority (low / medium / high): ")
    description = input("Enter incident description: ")
    
    evidence_input = input("Is there evidence attached? (yes/no): ").strip().lower()
    has_evidence = evidence_input in ["yes", "y"]

    status = evaluate_initial_status(incident_type, priority, description, has_evidence)
    
    print(f"\nReport Submitted by: {reporter_name}")
    print(f"Initial Status: {status}")
    return status

submit_report()