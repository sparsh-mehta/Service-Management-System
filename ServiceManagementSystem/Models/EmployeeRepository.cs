using System;
using System.Data;
using System.Data.Entity;
using System.Linq;
using System.Linq.Expressions;

namespace ServiceManagementSystem.Models
{
    public class EmployeeRepository : IEmployeeRepository
    {
        readonly ServiceManagementSystemEntities _context = new ServiceManagementSystemEntities();

        public IQueryable<Employee> All
        {
            get { return _context.Employees.Include(u=>u.Role).Where(n => n.disable == false); }
        }
        public IQueryable<Employee> AllIncludingDisabled
        {
            get { return _context.Employees.Include(u=>u.Role); }
        }

        public IQueryable<Employee> AllIncluding(params Expression<Func<Employee, object>>[] includeProperties)
        {
            IQueryable<Employee> query = _context.Employees;
            foreach (var includeProperty in includeProperties)
            {
                query = query.Include(includeProperty);
            }
            return query;
        }

        public Employee Find(string email)
        {
            return _context.Employees.Include(u => u.Role)
                .FirstOrDefault(emp => emp.email == email && emp.disable == false);
        }

        public Employee Find(long id)
        {
            return _context.Employees.Include(u => u.Role).FirstOrDefault(e => e.id == id);
        }

        public void InsertOrUpdate(Employee employee)
        {
            if (employee.id == default(long))
            {
                // New entity
                _context.Employees.Add(employee);
            }
            else
            {
                // Existing entity
                _context.Entry(employee).State = EntityState.Modified;
            }
        }

        public void Delete(long id)
        {
            var employee = _context.Employees.Find(id);
            if (employee != null) _context.Employees.Remove(employee);
        }

        public void Save()
        {
            _context.SaveChanges();
        }

        public void Dispose()
        {
            _context.Dispose();
        }
    }

    public interface IEmployeeRepository : IDisposable
    {
        IQueryable<Employee> All { get; }
        IQueryable<Employee> AllIncluding(params Expression<Func<Employee, object>>[] includeProperties);
        Employee Find(long id);
        void InsertOrUpdate(Employee employee);
        void Delete(long id);
        void Save();
    }
}