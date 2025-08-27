
RegisterCommand('turfstatus', function()
    print('--- Bonezz Turfs ---')
    for _,t in ipairs(BonezzTurfs) do
        print(('* %s (radius %.0f)'):format(t.name, t.radius))
    end
end)

CreateThread(function()
    for _,t in ipairs(BonezzTurfs) do
        local z = CircleZone:Create(vector3(t.center.x, t.center.y, t.center.z), t.radius, {
            name='bonezz_turf_'..t.name, useZ=false
        })
    end
end)
