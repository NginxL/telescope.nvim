local make_entry = require "telescope.make_entry"

describe("gen_from_apropos", function()
  it("makes all command names and the section searchable", function()
    local entry_maker = make_entry.gen_from_apropos { sections = { "ALL" } }
    local entry = entry_maker "pclose(3), popen(3)      - process I/O"

    assert.are.same("pclose", entry.value)
    assert.are.same("pclose(3), popen(3)", entry.keyword)
    assert.are.same("pclose(3), popen(3)", entry.ordinal)
  end)
end)
