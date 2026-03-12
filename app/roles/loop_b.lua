local cartridge = require('cartridge')

local role_name = 'app.roles.loop_b'

local function ping_b()
    print('router2 -> router1')
    -- Infinite recursion point: ping_b() calls ping_a() back on the first router.
    return cartridge.rpc.call('app.roles.loop_a', 'ping_a')
end

local function init(opts)
    return true
end

return {
    role_name = role_name,
    init = init,
    ping_b = ping_b,
}
