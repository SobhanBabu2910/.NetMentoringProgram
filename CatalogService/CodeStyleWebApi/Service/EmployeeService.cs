using System.Collections.Concurrent;
using CodeStyleWebApi.Models;

namespace CodeStyleWebApi.Service
{
    public sealed class EmployeeService : IEmployeeService
    {
        private readonly ConcurrentDictionary<int, Employee> _employees = new();

        private int _nextId;

        public IReadOnlyCollection<Employee> GetAll()
        {
            return _employees.Values
                .OrderBy(employee => employee.Id)
                .ToArray();
        }

        public Employee? GetById(int id)
        {
            return _employees.TryGetValue(id, out var employee)
                ? employee
                : null;
        }

        public Employee Create(CreateEmployeeRequest request)
        {
            var id = Interlocked.Increment(ref _nextId);

            var employee = new Employee(
                id,
                request.Name.Trim(),
                request.Department.Trim()
            );

            _employees[id] = employee;

            return employee;
        }
    }
}
