extends Node

var data = SaveManager.get_save_info(GameState.lastUsedSave)

func nextday():
    GameState.day = str(int(GameState.day) + 1)
    print(GameState.day)