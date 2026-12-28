#===============================================================================
# Related to the Move list menu within the Data page.
#===============================================================================
class PokemonPokedexInfo_Scene
  MOVE_MENU_SPECIES_ICON_X = 320
  MOVE_MENU_SPECIES_ICON_Y = 80
  MOVE_MENU_TYPE_WIDTH = 64
  MOVE_MENU_TYPE_HEIGHT = 28
  MOVE_MENU_SPECIES_TYPE_SINGLE_X = 400
  MOVE_MENU_SPECIES_TYPE_MULTI_X = 366
  MOVE_MENU_SPECIES_TYPE_SPACING = 70
  MOVE_MENU_SPECIES_TYPE_Y = 66
  MOVE_MENU_TITLE_X = 130
  MOVE_MENU_TITLE_Y = 51

  MOVE_MENU_ROW_COUNT = 4
  MOVE_MENU_FIRST_ROW_Y = 90
  MOVE_MENU_ROW_SPACING = 64
  MOVE_MENU_TYPE_X = 56
  MOVE_MENU_TYPE_OFFSET_Y = 24
  MOVE_MENU_NAME_X = 58
  MOVE_MENU_NAME_MAX_LENGTH = 16
  MOVE_MENU_NAME_PREFIX_LENGTH = 15
  MOVE_MENU_PP_LABEL_X = 144
  MOVE_MENU_PP_VALUE_X = 230
  MOVE_MENU_PP_OFFSET_Y = 30

  MOVE_MENU_SOURCE_TEXT_X = 29
  MOVE_MENU_SOURCE_TEXT_NARROW_X = 28
  MOVE_MENU_EVOLUTION_OFFSET_Y = 16
  MOVE_MENU_LEVEL_ICON_X = 17
  MOVE_MENU_LEVEL_ICON_OFFSET_Y = 4
  MOVE_MENU_LEVEL_TEXT_OFFSET_Y = 26
  MOVE_MENU_LEVEL_NARROW_THRESHOLD = 100
  MOVE_MENU_MACHINE_PREFIX_LENGTH = 2
  MOVE_MENU_MACHINE_PREFIX_OFFSET_Y = 4
  MOVE_MENU_MACHINE_SUFFIX_OFFSET_Y = 28
  MOVE_MENU_MACHINE_NARROW_THRESHOLD = 5
  MOVE_MENU_UNKNOWN_MACHINE_OFFSET_Y = 17
  MOVE_MENU_EGG_ICON_X = -4
  MOVE_MENU_EGG_ICON_OFFSET_Y = -14
  MOVE_MENU_EGG_ICON_SIZE = 64
  MOVE_MENU_MEGA_ICON_X = 14
  MOVE_MENU_MEGA_ICON_OFFSET_Y = 11
  MOVE_MENU_Z_ICON_X = 4
  MOVE_MENU_Z_ICON_OFFSET_Y = 2
  MOVE_MENU_MAX_ICON_X = 11
  MOVE_MENU_MAX_ICON_OFFSET_Y = 8

  MOVE_MENU_CURSOR_X = 0
  MOVE_MENU_CURSOR_Y = 80
  MOVE_MENU_CURSOR_WIDTH = 258
  MOVE_MENU_CURSOR_HEIGHT = 70
  MOVE_MENU_DETAIL_LABEL_X = 344
  MOVE_MENU_DETAIL_VALUE_X = 468
  MOVE_MENU_CATEGORY_LABEL_Y = 116
  MOVE_MENU_POWER_Y = 150
  MOVE_MENU_ACCURACY_Y = 184
  MOVE_MENU_COUNT_X = 50
  MOVE_MENU_COUNT_Y = 357
  MOVE_MENU_SPECIAL_CATEGORY_Y = 115
  MOVE_MENU_CATEGORY_ICON_X = 436
  MOVE_MENU_CATEGORY_ICON_Y = 110
  MOVE_MENU_CATEGORY_ICON_WIDTH = 64
  MOVE_MENU_CATEGORY_ICON_HEIGHT = 28
  MOVE_MENU_SCROLL_DOWN_LAYOUT = [100, 350, 0, 70, 76, 32].freeze
  MOVE_MENU_SCROLL_UP_LAYOUT = [178, 350, 76, 70, 76, 32].freeze
  MOVE_MENU_DESCRIPTION_X = 272
  MOVE_MENU_DESCRIPTION_Y = 216
  MOVE_MENU_DESCRIPTION_WIDTH = 230
  MOVE_MENU_DESCRIPTION_LINES = 5

  #-----------------------------------------------------------------------------
  # Utility for generating lists of a species' learnable moves.
  #-----------------------------------------------------------------------------
  def pbGenerateMoveList(species_data, special_form)
    @moveCommands.clear
    @moveList.clear
    case @moveListIndex
    when 0  # Level-up moves
      species_data.moves.each do |m|
        next if @moveList.include?(m)
        @moveCommands.push(GameData::Move.get(m[1]).name)
        @moveList.push(m)
      end
    when 1  # Tutor moves
      species_data.get_tutor_moves.each do |m|
        next if @moveList.include?(m)
        @moveCommands.push(GameData::Move.get(m).name)
        @moveList.push(m)
      end
    when 2  # Egg moves
      species_data.get_inherited_moves.each do |m|
        next if @moveList.include?(m)
        @moveCommands.push(GameData::Move.get(m).name)
        @moveList.push(m)
      end
    when 3  # Mega Moves
      pbGenerateMegaMoves(species_data, special_form)
    when 4  # Z-Moves
      pbGenerateZMoves(species_data, special_form)
    when 5  # Max Moves
      pbGenerateMaxMoves(species_data, special_form)
    end
    @sprites["movecmds"].commands = @moveCommands
    @sprites["movecmds"].index = 0
  end
  
  #-----------------------------------------------------------------------------
  # Utility for generating list of all compatible Z-Moves.
  #-----------------------------------------------------------------------------
  def pbGenerateMegaMoves(species, special_form)
    return if special_form != :mega
    return if !MultipleForms.hasFunction?(species.species, "getMegaMoves")
    MultipleForms.call("getMegaMoves", species).each_value do |m|
      @moveCommands.push(GameData::Move.get(m).name)
      @moveList.push(m)
    end
  end
  
  #-----------------------------------------------------------------------------
  # Utility for generating list of all compatible Z-Moves.
  #-----------------------------------------------------------------------------
  def pbGenerateZMoves(species, special_form)
    return if !@zcrystals
    return if special_form && special_form != :ultra
    allMoves = []
    species.moves.each { |m| allMoves.push(m[1]) }
    allMoves.concat(species.get_tutor_moves.clone)
    allMoves.concat(species.get_inherited_moves.clone)
    allMoves.uniq!
    @zcrystals.each do |item|
      if item.has_zmove_combo?
        id = (item.has_flag?("UsableByAllForms")) ? species.species : species.id
        next if !item.zmove_species.include?(id)
        if allMoves.include?(item.zmove_base_move)
          @moveCommands.push(GameData::Move.get(item.zmove).name)
          @moveList.push(item.zmove)
        end
      else
        allMoves.each do |m|
          move = GameData::Move.get(m)
          next if move.power == 0 
          next if move.type != item.zmove_type
          @moveCommands.push(GameData::Move.get(item.zmove).name)
          @moveList.push(item.zmove)
          break
        end
      end
    end
  end
  
  #-----------------------------------------------------------------------------
  # Utility for generating list of all compatible Max Moves.
  #-----------------------------------------------------------------------------
  def pbGenerateMaxMoves(species, special_form)
    return if !@maxmoves
    return if special_form && ![:gmax, :emax].include?(special_form)
    allMoves = []
    species.moves.each { |m| allMoves.push(m[1]) }
    allMoves.concat(species.get_tutor_moves.clone)
    allMoves.concat(species.get_inherited_moves.clone)
    allMoves.uniq!
    maxGuard = false
    @maxmoves.each do |type, id|
      allMoves.each do |m|
        move = GameData::Move.get(m)
        maxGuard = true if move.power == 0 && !maxGuard
        next if move.power == 0
        next if move.type != type
        @moveCommands.push(GameData::Move.get(id).name)
        @moveList.push(id)
        break
      end
    end
    if maxGuard
      @moveCommands.insert(0, GameData::Move.get(:MAXGUARD).name)
      @moveList.insert(0, :MAXGUARD)
    end
    if species.gmax_move
      @moveCommands.push(GameData::Move.get(species.gmax_move).name)
      @moveList.push(species.gmax_move)
    end
  end
  
  #-----------------------------------------------------------------------------
  # Controls for navigating the move list UI.
  #-----------------------------------------------------------------------------
  def pbChooseMove(species_data, special_form = nil)
    pages = []
    pages.push(0) if !species_data.moves.empty?
    pages.push(1) if !species_data.get_tutor_moves.empty?
    pages.push(2) if !species_data.get_inherited_moves.empty?
    if special_form == :mega && MultipleForms.hasFunction?(species_data.species, "getMegaMoves")
      pages.push(3) if !MultipleForms.call("getMegaMoves", species_data).empty?
    end
    pages.push(4) if @zcrystals && [:ultra, nil].include?(special_form)
    pages.push(5) if @maxmoves && [:gmax, :emax, nil].include?(special_form)
    oldcmd = -1
    idxPage = 0
    maxPage = pages.length - 1
    @moveListIndex = pages[idxPage]
    @viewingMoves = true
    pbResetFamilyIcons
    pbSEPlay("GUI storage show party panel")
    pbGenerateMoveList(species_data, special_form)
    pbDrawMoveList
    pbActivateWindow(@sprites, "movecmds") do
      loop do
        oldcmd = @sprites["movecmds"].index
        Graphics.update
        Input.update
        pbUpdate
        #-----------------------------------------------------------------------
        # Scrolls through the different types of movelists.
        if Input.trigger?(Input::LEFT)
          idxPage -= 1
          idxPage = maxPage if idxPage < 0
          @moveListIndex = pages[idxPage]
          pbGenerateMoveList(species_data, special_form)
          pbPlayCursorSE
          pbDrawMoveList
        elsif Input.trigger?(Input::RIGHT)
          idxPage += 1
          idxPage = 0 if idxPage > maxPage
          @moveListIndex = pages[idxPage]
          pbGenerateMoveList(species_data, special_form)
          pbPlayCursorSE
          pbDrawMoveList
        #-----------------------------------------------------------------------
        # Views all owned species compatible with a highlighted move.
        elsif Input.trigger?(Input::USE)
          if @moveListIndex <= 2
            pbDeactivateWindows(@sprites)
            pbChooseSpeciesDataList(:move)
            break if @forceRefresh
            pbActivateWindow(@sprites, "movecmds")
          else
            pbPlayBuzzerSE
          end
        #-----------------------------------------------------------------------
        # Views all species in a similar Egg Group compatible with a highlighted move.
        elsif Input.trigger?(Input::ACTION)
          if @moveListIndex <= 2
            pbDeactivateWindows(@sprites)
            pbChooseSpeciesDataList(:egg)
            break if @forceRefresh
            pbActivateWindow(@sprites, "movecmds")
          else
            pbPlayBuzzerSE
          end
        #-----------------------------------------------------------------------
        # Closes the movelist menu.
        elsif Input.trigger?(Input::BACK)
          @moveListIndex = 0
          @viewingMoves = false
          @sprites["movecmds"].index = 0
          @sprites["leftarrow"].visible = false
          @sprites["rightarrow"].visible = false
          pbSEPlay("GUI storage hide party panel")
          drawPage(@page)
          pbDrawDataNotes
          break
        elsif @sprites["movecmds"].index != oldcmd
          pbDrawMoveList
        end
      end
    end
    pbDeactivateWindows(@sprites)
  end
  
  #-----------------------------------------------------------------------------
  # Utility for getting the ID of the currently highlighted move.
  #-----------------------------------------------------------------------------
  def pbCurrentMoveID
    selection = @moveList[@sprites["movecmds"].index]
    return (@moveListIndex == 0) ? selection[1] : selection
  end
  
  #-----------------------------------------------------------------------------
  # Used to draw the move list UI.
  #-----------------------------------------------------------------------------
  def pbDrawMoveList
    @sprites["familyicon0"].x = MOVE_MENU_SPECIES_ICON_X
    @sprites["familyicon0"].y = MOVE_MENU_SPECIES_ICON_Y
    @sprites["familyicon0"].visible = true
    @sprites["itemicon"].item = nil
    @sprites["leftarrow"].visible = true
    @sprites["rightarrow"].visible = true
    path = Settings::POKEDEX_DATA_PAGE_GRAPHICS_PATH
    @sprites["background"].setBitmap(_INTL(path + "bg_moves"))
    @sprites["data_overlay"].bitmap.clear
    overlay = @sprites["overlay"].bitmap
    overlay.clear
    drawPageIcons
    base     = DATA_TEXT_BASE_COLOR
    shadow   = DATA_TEXT_SHADOW_COLOR
    base2    = DATA_DETAIL_BASE_COLOR
    shadow2  = DATA_DETAIL_SHADOW_COLOR
    imagepos = []
    textpos  = []
    yPos     = MOVE_MENU_FIRST_ROW_Y
    species_data = GameData::Species.get_species_form(@species, @form)
    species_data.types.each_with_index do |type, i|
      type_number = GameData::Type.get(type).icon_position
      type_rect = Rect.new(0, type_number * MOVE_MENU_TYPE_HEIGHT, MOVE_MENU_TYPE_WIDTH, MOVE_MENU_TYPE_HEIGHT)
      type_x = (species_data.types.length == 1) ? MOVE_MENU_SPECIES_TYPE_SINGLE_X : MOVE_MENU_SPECIES_TYPE_MULTI_X + (MOVE_MENU_SPECIES_TYPE_SPACING * i)
      overlay.blt(type_x, MOVE_MENU_SPECIES_TYPE_Y, @typebitmap2.bitmap, type_rect)
    end
    case @moveListIndex
    when 0 then title = _INTL("NIVEL")
    when 1 then title = _INTL("MT/TUTOR")
    when 2 then title = _INTL("CRIANZA")
    when 3 then title = _INTL("MOVS. MEGA")
    when 4 then title = _INTL("MOVS. Z")
    when 5 then title = _INTL("MOVS. DINA.")
    end
    textpos.push([title, MOVE_MENU_TITLE_X, MOVE_MENU_TITLE_Y, :center, base, shadow, :outline])
    #---------------------------------------------------------------------------
    # Draws the move list.
    #---------------------------------------------------------------------------
    MOVE_MENU_ROW_COUNT.times do |i|
      moveID = @moveList[@sprites["movecmds"].top_item + i]
      next if moveID.nil?
      if moveID.is_a?(Array)
        moveLevel = moveID[0]
        moveData = GameData::Move.get(moveID[1])
      else
        moveData = GameData::Move.get(moveID)
      end
      type_number = GameData::Type.get(moveData.type).icon_position
      imagepos.push([_INTL("Graphics/UI/types"), MOVE_MENU_TYPE_X, yPos + MOVE_MENU_TYPE_OFFSET_Y, 0, type_number * MOVE_MENU_TYPE_HEIGHT, MOVE_MENU_TYPE_WIDTH, MOVE_MENU_TYPE_HEIGHT])
      moveName = (moveData.name.length > MOVE_MENU_NAME_MAX_LENGTH) ? moveData.name[0, MOVE_MENU_NAME_PREFIX_LENGTH] + "..." : moveData.name
      movePP = (defined?(moveData.powerMove?) && moveData.powerMove?) ? 0 : moveData.total_pp
      textpos.push([moveName, MOVE_MENU_NAME_X, yPos, :left, base, shadow, :outline],
           [_INTL("PP"), MOVE_MENU_PP_LABEL_X, yPos + MOVE_MENU_PP_OFFSET_Y, :left, base2, shadow2],
           [movePP > 0 ? movePP.to_s : "??", MOVE_MENU_PP_VALUE_X, yPos + MOVE_MENU_PP_OFFSET_Y, :right, base2, shadow2])
      case @moveListIndex
      #-------------------------------------------------------------------------
      when 0  # Level-up moves
        if moveLevel == 0
          textpos.push(["Ev.", MOVE_MENU_SOURCE_TEXT_X, yPos + MOVE_MENU_EVOLUTION_OFFSET_Y, :center, base, shadow, :outline])
        elsif moveLevel == 1 || moveLevel < 0
          imagepos.push([_INTL("Graphics/UI/Party/overlay_lv"), MOVE_MENU_LEVEL_ICON_X, yPos + MOVE_MENU_LEVEL_ICON_OFFSET_Y])
          textpos.push(["--", MOVE_MENU_SOURCE_TEXT_X, yPos + MOVE_MENU_LEVEL_TEXT_OFFSET_Y, :center, base, shadow, :outline])
        else moveLevel > 0
          imagepos.push([_INTL("Graphics/UI/Party/overlay_lv"), MOVE_MENU_LEVEL_ICON_X, yPos + MOVE_MENU_LEVEL_ICON_OFFSET_Y])
          textpos.push([moveLevel.to_s, (moveLevel < MOVE_MENU_LEVEL_NARROW_THRESHOLD) ? MOVE_MENU_SOURCE_TEXT_X : MOVE_MENU_SOURCE_TEXT_NARROW_X, yPos + MOVE_MENU_LEVEL_TEXT_OFFSET_Y, :center, base, shadow, :outline])
        end
      #-------------------------------------------------------------------------
      when 1  # TM/Tutor moves
        machine = "??"
        GameData::Item.each do |item|
          next if !item.is_machine?
          next if item.move != moveData.id
          next if !$bag.has?(item.id)
          machine = item.id
        end
        case machine
        when Symbol
          name = GameData::Item.get(machine).name
          textpos.push([name[0, MOVE_MENU_MACHINE_PREFIX_LENGTH], MOVE_MENU_SOURCE_TEXT_X, yPos + MOVE_MENU_MACHINE_PREFIX_OFFSET_Y, :center, base, shadow, :outline],
                       [name[MOVE_MENU_MACHINE_PREFIX_LENGTH..machine.length], (machine.length < MOVE_MENU_MACHINE_NARROW_THRESHOLD) ? MOVE_MENU_SOURCE_TEXT_X : MOVE_MENU_SOURCE_TEXT_NARROW_X, yPos + MOVE_MENU_MACHINE_SUFFIX_OFFSET_Y, :center, base, shadow, :outline])
        else
          textpos.push([machine, MOVE_MENU_SOURCE_TEXT_X, yPos + MOVE_MENU_UNKNOWN_MACHINE_OFFSET_Y, :center, base, shadow, :outline])
        end
      #-------------------------------------------------------------------------
      when 2  # Egg moves
        imagepos.push([_INTL("Graphics/Pokemon/Eggs/000_icon"), MOVE_MENU_EGG_ICON_X, yPos + MOVE_MENU_EGG_ICON_OFFSET_Y, 0, 0, MOVE_MENU_EGG_ICON_SIZE, MOVE_MENU_EGG_ICON_SIZE])
      #-------------------------------------------------------------------------
      when 3  # Mega Moves
        imagepos.push([_INTL("Graphics/UI/Battle/icon_mega"), MOVE_MENU_MEGA_ICON_X, yPos + MOVE_MENU_MEGA_ICON_OFFSET_Y])
      #-------------------------------------------------------------------------
      when 4  # Z-Moves
        @zcrystals.each do |item|
          next if moveData.id != item.zmove
          imagepos.push([_INTL("Graphics/Items/#{item.id}"), MOVE_MENU_Z_ICON_X, yPos + MOVE_MENU_Z_ICON_OFFSET_Y])
          break		  
        end
      #-------------------------------------------------------------------------
      when 5  # Max Moves
        icon = Settings::DYNAMAX_GRAPHICS_PATH + "icon_dynamax"
        imagepos.push([icon, MOVE_MENU_MAX_ICON_X, yPos + MOVE_MENU_MAX_ICON_OFFSET_Y])
      end
      yPos += MOVE_MENU_ROW_SPACING
    end
    #---------------------------------------------------------------------------
    # Draws the info for the highlighted move.
    #---------------------------------------------------------------------------
    if !@moveCommands.empty?
      cursorY = MOVE_MENU_CURSOR_Y + ((@sprites["movecmds"].index - @sprites["movecmds"].top_item) * MOVE_MENU_ROW_SPACING)
      imagepos.push([path + "page_cursor", MOVE_MENU_CURSOR_X, cursorY, 0, 0, MOVE_MENU_CURSOR_WIDTH, MOVE_MENU_CURSOR_HEIGHT])
      selMoveID = pbCurrentMoveID
      selMoveData = GameData::Move.get(selMoveID)
      power = selMoveData.power
      category = selMoveData.category
      accuracy = selMoveData.accuracy
      movecount = (@sprites["movecmds"].index + 1).to_s + "/" + @moveCommands.length.to_s
      textpos.push(
        [_INTL("CATEGORÍA"), MOVE_MENU_DETAIL_LABEL_X, MOVE_MENU_CATEGORY_LABEL_Y, :center, base, shadow, :outline],
        [_INTL("POTENCIA"), MOVE_MENU_DETAIL_LABEL_X, MOVE_MENU_POWER_Y, :center, base, shadow, :outline],
        [power <= 1 ? power == 1 ? "???" : "---" : power.to_s, MOVE_MENU_DETAIL_VALUE_X, MOVE_MENU_POWER_Y, :center, base2, shadow2],
        [_INTL("PRECISIÓN"), MOVE_MENU_DETAIL_LABEL_X, MOVE_MENU_ACCURACY_Y, :center, base, shadow, :outline],
        [accuracy == 0 ? "---" : "#{accuracy}%", MOVE_MENU_DETAIL_VALUE_X, MOVE_MENU_ACCURACY_Y, :center, base2, shadow2],
        [movecount, MOVE_MENU_COUNT_X, MOVE_MENU_COUNT_Y, :center, base, shadow, :outline]
      )
      if defined?(selMoveData.powerMove?) && selMoveData.powerMove? && selMoveData.power == 1
        textpos.push(["???", MOVE_MENU_DETAIL_VALUE_X, MOVE_MENU_SPECIAL_CATEGORY_Y, :center, base2, shadow2])
      else
        imagepos.push(["Graphics/UI/category", MOVE_MENU_CATEGORY_ICON_X, MOVE_MENU_CATEGORY_ICON_Y, 0, category * MOVE_MENU_CATEGORY_ICON_HEIGHT, MOVE_MENU_CATEGORY_ICON_WIDTH, MOVE_MENU_CATEGORY_ICON_HEIGHT])
      end
      if @sprites["movecmds"].index < @moveCommands.length - 1
        imagepos.push([path + "page_cursor", *MOVE_MENU_SCROLL_DOWN_LAYOUT])
      end
      if @sprites["movecmds"].index > 0
        imagepos.push([path + "page_cursor", *MOVE_MENU_SCROLL_UP_LAYOUT])
      end
      drawTextEx(overlay, MOVE_MENU_DESCRIPTION_X, MOVE_MENU_DESCRIPTION_Y, MOVE_MENU_DESCRIPTION_WIDTH, MOVE_MENU_DESCRIPTION_LINES, selMoveData.description, base2, shadow2)
    end
    pbDrawImagePositions(overlay, imagepos)
    pbDrawTextPositions(overlay, textpos)
  end
end
