if defined?(RELEASE_BUILD) && RELEASE_BUILD && Settings::BLOCK_DEBUG_IN_RELEASE
  unlocked = false
  begin
    unlocked = defined?(DebugUnlock) && DebugUnlock.valid?
  rescue Exception
    # Any license validation failure keeps debug mode blocked.
    unlocked = false
  end
  unless unlocked
    $DEBUG = false
    $TEST = false
  end
end
