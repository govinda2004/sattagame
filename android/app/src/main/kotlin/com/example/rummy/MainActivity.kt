package com.example.rummy
import android.content.Intent
import android.os.Bundle
import android.os.PersistableBundle
import android.util.Log
import android.widget.Toast
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.lang.Exception

class MainActivity: FlutterActivity() {
    private val channel = "com.game.main"
    override fun onCreate(savedInstanceState: Bundle?, persistentState: PersistableBundle?) {
        super.onCreate(savedInstanceState, persistentState)
        
    }
    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channel).setMethodCallHandler {
          call, _ -> 
         // Get Permission from user to install unknown packages
            when (call.method) {                                                            
                "run_apk" -> {
                    try {
                      val intent = Intent()
                      intent.action =call.argument("intent_name")         
                      val playerId = call.argument<String>("player_id")
                      val token = call.argument<String>("token")
                      val userName = call.argument<String>("user_name")
                      val gameId = call.argument<String>("game_id")
                      val battleId = call.argument<String>("battle_id")
                      val battleTournamentId = call.argument<String>("battle_tournament_id")
                      val profileImage = call.argument<String>("profile_image")
                      val gameMode = call.argument<String>("game_mode")
                      val gameFee = call.argument<String>("game_fee")
                      val walletAmount = call.argument<String>("wallet_amount")
                      val tourMode = call.argument<String>("tour_mode")
                      val tourName = call.argument<String>("tour_name")
                      val tourId = call.argument<String>("tour_id")
                      val noOfAttempts = call.argument<String>("no_of_attempts")
                      val noOfPlayers = call.argument<String>("no_of_players")
                      val gameCharge = call.argument<String>("game_charge")
                      val round = call.argument<String>("round")
                      val buyin_amount = call.argument<String>("buyin_amount")
                      val big_blind = call.argument<String>("big_blind")
                      val small_blind = call.argument<String>("small_blind")
                      val commission = call.argument<String>("commission")
                      val sitAndGoBuyIn = call.argument<String>("sitAndGoBuyIn")
                      val NumberOfWinners = call.argument<String>("NumberOfWinners")
                      val sitWinAmount = call.argument<String>("sitWinAmount")                                                                                        
                      val entryType = call.argument<String>("entry_type") 
                      val mmPlayer = call.argument<String>("mm_player")
                      val game_type = call.argument<String>("game_type") 
                      val player_balance = call.argument<String>("player_balance") 
                      val player_bonus = call.argument<String>("player_bonus") 
                      val noOfPlayersLudo = call.argument<String>("no_of_players_ludo")
                      val multiPlayerGameMode = call.argument<String>("multiplayer_game_mode")
                      intent.putExtra("player_id",playerId)
                      intent.putExtra("token",token)
                      intent.putExtra("user_name",userName)
                      intent.putExtra("game_type",game_type)
                      intent.putExtra("game_id",gameId)
                      intent.putExtra("player_balance",player_balance)
                      intent.putExtra("player_bonus",player_bonus)
                      intent.putExtra("battle_id",battleId)
                      intent.putExtra("profile_image",profileImage)
                      intent.putExtra("no_of_players_ludo",noOfPlayersLudo)
                      intent.putExtra("game_mode",gameMode)
                      intent.putExtra("game_fee",gameFee)
                      intent.putExtra("wallet_amount",walletAmount)
                      intent.putExtra("tour_mode",tourMode)
                      intent.putExtra("tour_name",tourName)
                      intent.putExtra("mm_player",mmPlayer)
                      intent.putExtra("tour_id",tourId)
                      intent.putExtra("no_of_players",noOfPlayers)
                      intent.putExtra("no_of_attempts",noOfAttempts)
                      intent.putExtra("entry_type",entryType)
                      intent.putExtra("multiplayer_game_mode",multiPlayerGameMode)
                      intent.putExtra("game_charge",gameCharge)
                      intent.putExtra("round",round)
                      intent.putExtra("buyin_amount",buyin_amount)
                      intent.putExtra("big_blind",big_blind)
                      intent.putExtra("small_blind",small_blind)
                      intent.putExtra("sitAndGoBuyIn",sitAndGoBuyIn)
                      intent.putExtra("sitWinAmount",sitWinAmount)
                      intent.putExtra("NumberOfWinners",NumberOfWinners)
                      intent.putExtra("commision",commission)
                      intent.putExtra("battle_tournament_id",battleTournamentId)
                      startActivity(intent)
                    }catch (e:Exception){
                        Toast.makeText(context,"Something Went wrong!.",Toast.LENGTH_SHORT).show()
                        throw Exception(e)              }
                }
            }
        }
      }
      
}