using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ASP26121401.Models;
using ASP26121401.Data;

[Route("api/[controller]")]
[ApiController]
public class BoardGamesController : ControllerBase
{
    private readonly ApplicationDbContext _context;
    public BoardGamesController(ApplicationDbContext context)
    {
        _context = context;
    }

    // GET: api/BoardGame
    [HttpGet]
    public async Task<ActionResult<IEnumerable<BoardGame>>> GetBoardGame()
    {
        return await _context.BoardGames.ToListAsync();
    }

    // GET: api/BoardGame/5
    [HttpGet("{id}")]
    public async Task<ActionResult<BoardGame>> GetBoardGame(int id)
    {
        var boardgame = await _context.BoardGames.FindAsync(id);

        if (boardgame == null)
        {
            return NotFound();
        }

        return boardgame;
    }

    // PUT: api/BoardGame/5
    // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
    [HttpPut("{id}")]
    public async Task<IActionResult> PutBoardGame(int? id, BoardGame boardgame)
    {
        if (id != boardgame.Id)
        {
            return BadRequest();
        }

        _context.Entry(boardgame).State = EntityState.Modified;

        try
        {
            await _context.SaveChangesAsync();
        }
        catch (DbUpdateConcurrencyException)
        {
            if (!BoardGameExists(id))
            {
                return NotFound();
            }
            else
            {
                throw;
            }
        }

        return NoContent();
    }

    // POST: api/BoardGame
    // To protect from overposting attacks, see https://go.microsoft.com/fwlink/?linkid=2123754
    [HttpPost]
    public async Task<ActionResult<BoardGame>> PostBoardGame(BoardGame boardgame)
    {
        _context.BoardGames.Add(boardgame);
        await _context.SaveChangesAsync();

        return CreatedAtAction("GetBoardGame", new { id = boardgame.Id }, boardgame);
    }

    // DELETE: api/BoardGame/5
    [HttpDelete("{id}")]
    public async Task<IActionResult> DeleteBoardGame(int? id)
    {
        var boardgame = await _context.BoardGames.FindAsync(id);
        if (boardgame == null)
        {
            return NotFound();
        }

        _context.BoardGames.Remove(boardgame);
        await _context.SaveChangesAsync();

        return NoContent();
    }

    private bool BoardGameExists(int? id)
    {
        return _context.BoardGames.Any(e => e.Id == id);
    }
}
