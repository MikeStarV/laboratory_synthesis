-- Save the new session before revoking the old session for this browser.
local created = redis.call("SET", KEYS[1], ARGV[2], "EX", ARGV[1], "NX")
if not created then
    return 0
end
if KEYS[2] then
    redis.call("DEL", KEYS[2])
end
return 1
