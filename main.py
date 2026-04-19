class Tenant:
    def __init__(self, id, name, email):
        self.id = id
        self.name = name
        self.email = email

class Database:
    def __init__(self):
        self.tenants = {}

    def add_tenant(self, tenant):
        self.tenants[tenant.id] = tenant

    def get_tenant(self, id):
        return self.tenants.get(id)

    def delete_tenant(self, id):
        if id in self.tenants:
            del self.tenants[id]

class MultiTenantSystem:
    def __init__(self):
        self.database = Database()

    def create_tenant(self, id, name, email):
        tenant = Tenant(id, name, email)
        self.database.add_tenant(tenant)

    def get_tenant_info(self, id):
        tenant = self.database.get_tenant(id)
        if tenant:
            return tenant.name, tenant.email
        else:
            return None

    def delete_tenant(self, id):
        self.database.delete_tenant(id)

    def display_tenants(self):
        for tenant in self.database.tenants.values():
            print(f"ID: {tenant.id}, Name: {tenant.name}, Email: {tenant.email}")

def main():
    system = MultiTenantSystem()
    while True:
        print("1. Create tenant")
        print("2. Get tenant info")
        print("3. Delete tenant")
        print("4. Display tenants")
        print("5. Exit")
        choice = input("Choose an option: ")
        if choice == "1":
            id = input("Enter tenant ID: ")
            name = input("Enter tenant name: ")
            email = input("Enter tenant email: ")
            system.create_tenant(id, name, email)
        elif choice == "2":
            id = input("Enter tenant ID: ")
            info = system.get_tenant_info(id)
            if info:
                print(f"Name: {info[0]}, Email: {info[1]}")
            else:
                print("Tenant not found")
        elif choice == "3":
            id = input("Enter tenant ID: ")
            system.delete_tenant(id)
        elif choice == "4":
            system.display_tenants()
        elif choice == "5":
            break
        else:
            print("Invalid option")

if __name__ == "__main__":
    main()