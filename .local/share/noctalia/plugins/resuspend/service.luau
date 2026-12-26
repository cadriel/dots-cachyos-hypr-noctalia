-- Noctalia doesn't restart its idle timers after a wake with no input, so a stray
-- wake leaves the machine on. Remove this once noctalia-dev/noctalia#5959 is fixed.

local TIMEOUT_SECONDS = 5 * 60

local watchId: number? = nil

local function stopWatching()
  if watchId then
    noctalia.idle.unwatch(watchId)
    watchId = nil
  end
end

function onResume()
  stopWatching()
  -- A new watch counts from now, and any input restarts the count.
  watchId = noctalia.idle.watch(TIMEOUT_SECONDS, function(idle)
    if not idle then
      return
    end
    stopWatching()
    -- Only suspend if still locked. Once unlocked, the normal idle timers take over.
    noctalia.runAsync(
      'test "$(loginctl show-session "$XDG_SESSION_ID" -p LockedHint --value)" = yes && systemctl suspend'
    )
  end)
end
