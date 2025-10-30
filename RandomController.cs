using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var random = new Random();
            var randomNumber = random.Next(1, 100);
            return Ok(new { message = "Random number generated", value = randomNumber });
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            return Ok(new { id = id, description = $"Item with ID {id}" });
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }

            return Ok(new { message = "Data received successfully", receivedData = data });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            if (data == null)
            {
                return BadRequest("Data cannot be null");
            }

            return Ok(new { message = $"Data updated for ID {id}", id = id, updatedData = data });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            return Ok(new { message = $"Item with ID {id} has been deleted" });
        }
    }
}