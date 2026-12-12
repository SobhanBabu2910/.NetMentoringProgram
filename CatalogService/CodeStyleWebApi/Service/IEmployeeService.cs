using CodeStyleWebApi.Models;

namespace CodeStyleWebApi.Service
{

    public interface IEmployeeService
    {
        IReadOnlyCollection<Employee> GetAll();

        Employee? GetById(int id);

        Employee Create(CreateEmployeeRequest request);
    }
}
