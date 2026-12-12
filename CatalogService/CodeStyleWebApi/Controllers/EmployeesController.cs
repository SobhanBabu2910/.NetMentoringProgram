using CodeStyleWebApi.Models;
using CodeStyleWebApi.Service;
using Microsoft.AspNetCore.Mvc;

namespace CodeStyleWebApi.Controllers
{
    public sealed class EmployeesController : ControllerBase
    {
        private readonly IEmployeeService _employeeService;

        public EmployeesController(IEmployeeService employeeService)
        {
            _employeeService = employeeService;
        }

        [HttpGet]
        public ActionResult<IReadOnlyCollection<Employee>> GetAll()
        {
            return Ok(_employeeService.GetAll());
        }

        [HttpGet("{id:int}")]
        public ActionResult<Employee> GetById(int id)
        {
            var employee = _employeeService.GetById(id);

            if (employee is null)
            {
                return NotFound();
            }

            return Ok(employee);
        }

        [HttpPost]
        public ActionResult<Employee> Create(
            [FromBody] CreateEmployeeRequest request)
        {
            var employee = _employeeService.Create(request);

            return CreatedAtAction(
                nameof(GetById),
                new { id = employee.Id },
                employee
            );
        }
    }
}
