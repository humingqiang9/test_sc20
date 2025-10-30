using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Controller_5c70b0bf448f6fa2 : ControllerBase
    {
        private readonly ILogger<Controller_5c70b0bf448f6fa2> _logger;

        public Controller_5c70b0bf448f6fa2(ILogger<Controller_5c70b0bf448f6fa2> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            return Ok(new { message = "Hello from the randomly named controller", timestamp = DateTime.UtcNow });
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            return Ok(new { id = id, name = $"Item {id}", timestamp = DateTime.UtcNow });
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }

            return Ok(new { 
                message = "Data received successfully", 
                receivedAt = DateTime.UtcNow,
                data = data 
            });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }

            return Ok(new { 
                message = $"Data updated for ID {id}", 
                id = id, 
                updatedAt = DateTime.UtcNow,
                data = data 
            });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            return Ok(new { 
                message = $"Item with ID {id} has been deleted", 
                deletedAt = DateTime.UtcNow 
            });
        }
    }
}