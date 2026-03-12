local cartridge = require('cartridge')
local fiber = require('fiber')

local role_name = 'app.roles.loop_a'

local function ping_a()
    print('router1 -> router2')
    -- Infinite recursion point: ping_a() calls ping_b() on the other router.
    return cartridge.rpc.call('app.roles.loop_b', 'ping_b')
end

local function init(opts)
    fiber.create(function()
        fiber.sleep(2)
        pcall(ping_a)
    end)
    return true
end

return {
    role_name = role_name,
    init = init,
    ping_a = ping_a,
}
