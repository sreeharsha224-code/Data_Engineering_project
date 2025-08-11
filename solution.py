import pandas as pd

def load_employees(file_path):
    return pd.read_csv(file_path)

def load_attendance(file_path):
    df = pd.read_csv(file_path, parse_dates=['Date'])
    df['HoursWorked'] = pd.to_numeric(df['HoursWorked'], errors='coerce').fillna(0)
    df['Late'] = pd.to_numeric(df['Late'], errors='coerce').fillna(0).astype(int)
    df['DaysPresent'] = pd.to_numeric(df['DaysPresent'], errors='coerce').fillna(0).astype(int)
    df['WorkingDays'] = pd.to_numeric(df['WorkingDays'], errors='coerce').fillna(0).astype(int)
    return df

def merge_employees_attendance(employees_df, attendance_df):
    return pd.merge(employees_df, attendance_df, on='EmployeeID', how='inner')

def total_hours_per_department(merged_df):
    merged_df['HoursWorked'] = pd.to_numeric(merged_df['HoursWorked'], errors='coerce').fillna(0)
    return merged_df.groupby('Department', as_index=False)['HoursWorked'].sum()

def attendance_rate(merged_df):
    grouped = merged_df.groupby(['EmployeeID', 'Name'], as_index=False).agg({'DaysPresent':'sum','WorkingDays':'sum'})
    grouped['AttendanceRate'] = grouped['DaysPresent'] / grouped['WorkingDays'] * 100
    return grouped[['EmployeeID', 'Name', 'DaysPresent', 'WorkingDays', 'AttendanceRate']]

def hours_agg_per_employee(merged_df):
    return merged_df.groupby(['EmployeeID', 'Name'], as_index=False).agg(
        AvgHours=('HoursWorked','mean'),
        MaxHours=('HoursWorked','max'),
        MinHours=('HoursWorked','min')
    )

def avg_age_by_role(employees_df):
    return employees_df.groupby('JobRole', as_index=False)['Age'].mean()

def total_attendance_entries(attendance_df):
    return attendance_df.groupby('EmployeeID').size().reset_index(name='EntryCount')

def top_performers(merged_df, top_n=3):
    total_hours = merged_df.groupby(['EmployeeID', 'Name'], as_index=False)['HoursWorked'].sum()
    return total_hours.sort_values('HoursWorked', ascending=False).head(top_n)

def avg_attendance_rate_per_department(merged_df):
    per_emp = attendance_rate(merged_df)
    dept = merged_df[['EmployeeID', 'Department']].drop_duplicates()
    per_emp = per_emp.merge(dept, on='EmployeeID')
    return per_emp.groupby('Department', as_index=False)['AttendanceRate'].mean()

def late_arrival_ratio(merged_df):
    total_days = merged_df.groupby('EmployeeID').size()
    late_days = merged_df.groupby('EmployeeID')['Late'].sum()
    ratio = (late_days / total_days).reset_index(name='LateArrivalRatio')
    return ratio