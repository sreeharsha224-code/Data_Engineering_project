# class Test:
#     # Class variable 'a' is defined at class level
#     a = 10

#     # Constructor (__init__) is called automatically when object is created
#     def __init__(self):
#         # Adds a class variable 'b' to the class (not to the instance)
#         Test.b = 20

#     # Instance method - can be called using object
#     def m1(self):
#         # Adds class variable 'c' to the class
#         Test.c = 30

#     @classmethod
#     def m2(cls):
#         # Adds class variable 'd1' using class reference
#         cls.d1 = 40
#         # Also adds another class variable 'd2'
#         Test.d2 = 400

#     @staticmethod
#     def m3():
#         # Static method: also modifies class variable
#         Test.e = 50


# # Before creating any object — only 'a' exists
# print("🔹 Initial class dictionary:")
# print(Test.__dict__)
# print("-----------")

# # Create object → constructor runs → adds 'b' to class
# t = Test()

# print("🔹 After object creation (constructor adds b):")
# print(Test.__dict__)
# print("-----------")

# # Call instance method → adds 'c' to class
# t.m1()

# print("🔹 After calling instance method m1 (adds c):")
# print(Test.__dict__)
# print("-----------")

# # Call class method → adds 'd1' via cls, 'd2' via Test
# Test.m2()

# print("🔹 After calling class method m2 (adds d1, d2):")
# print(Test.__dict__)
# print("-----------")

# # Call static method → adds 'e'
# Test.m3()

# print("🔹 After calling static method m3 (adds e):")
# print(Test.__dict__)
# print("-----------")

# # Manually add another class variable 'f'
# Test.f = 60

# print("🔹 After manually adding Test.f = 60:")
# print(Test.__dict__)
# print("-----------") 




class employee:
    def __init__(self,eno,ename,esal):
        self.eno=eno
        self.ename = ename
        self.esal = esal
    def display(self):
        print("employee number:",self.eno)
        print("employee name",self.ename)
        print("employee salary",self.esal)
class test:
    def modify(emp):
        emp.esal=emp.esal+10000
        emp.display()
e=employee(100,'durga',10000)
test.modify(e)



