require('strict').on()

local cartridge = require('cartridge')

cartridge.cfg({
    workdir = 'tmp/{{ instance_name }}',
    cluster_cookie = 'test-cookie',
    roles = {
        'app.roles.loop_a',
        'app.roles.loop_b',
    },
})
