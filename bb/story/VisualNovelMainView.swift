import SwiftUI
import AVFoundation
import Combine


class AudioManager: ObservableObject {
    static let shared = AudioManager()
    private init() {}
    
    private var player: AVAudioPlayer?
    @Published var volume: Float = 0.5 { didSet { player?.volume = volume } }
    @Published var isPlaying: Bool = false
    
    func playBGM(soundName: String?) {
        
        guard let name = soundName else {
            stopBGM()
            return
        }
        
       
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else {
            print("找不到音效檔案: \(name)")
            return
        }

        do {
            if player?.url == url && isPlaying { return } //
            player = try AVAudioPlayer(contentsOf: url)
            player?.numberOfLoops = -1
            player?.volume = volume
            player?.prepareToPlay()
            player?.play()
            self.isPlaying = true
        } catch { print("播放失敗: \(error)") }
    }
    
    func stopBGM() {
        player?.stop()
        isPlaying = false
    }
}


struct DialogueLine: Codable {
    let speaker: String?
    let text: String
    let backgroundName: String
    let bgmName: String?
}

struct SaveData: Codable, Identifiable {
    var id: Int // Slot ID (1, 2, 3...)
    let currentLineIndex: Int
    let playerName: String
    let currentBGMName: String?
    let timestamp: Date
    let previewText: String
    
    
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy/MM/dd HH:mm"
        return formatter.string(from: timestamp)
    }
}


class GameEngine: ObservableObject {
    @Published var currentLineIndex: Int = 0
    @Published var playerName: String = ""
    @Published var showSettings: Bool = false
    
   
    let script: [DialogueLine] = [
        DialogueLine(
            speaker: nil,
            text: "在名為房間的策略室中。",
            backgroundName: "bed",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "……幫我。",
            backgroundName: "i",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "朋友",
            text: "這次又是什麼問題，是他和哪個女生聊的很開心，是不是在一起了，我是不是沒機會了，還是……",
            backgroundName: "bed",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "不是啦！我只是想問……到底要怎麼樣，他才會喜歡上我？",
            backgroundName: "i2",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "朋友",
            text: "喔？",
            backgroundName: "bed",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "我們明明從小就一直在一起，暗示也暗示過很多次了，但他就是一點反應都沒有。",
            backgroundName: "i3",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "朋友",
            text: "嗯……那要不要試試「投其所好」？",
            backgroundName: "bed",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "投其所好？",
            backgroundName: "i",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "朋友",
            text: "就是變成他喜歡的樣子啊。你們認識這麼久，總該知道他喜歡什麼吧？",
            backgroundName: "bed",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "他喜歡的東西……大概就是--",
            backgroundName: "i",
            bgmName: nil
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "我並沒有和他認識那天的記憶，因為幾乎是從有記憶以來，他就一直存在我身邊。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "家只隔著一條路，明明是這麼完美的青梅竹馬、兩小無猜的劇本，但我和他的關係卻像隔著透明的薄膜，近在咫尺，卻無法更進一步。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "我試過很多方法。不經意的觸碰作戰、這個我不會教我作戰、一起讀書作戰，還有每天都去他家咖啡廳看他作戰。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "但全都沒用。我已經沒有下一個作戰的想法了。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "哼哼，但現在謝謝你，我的朋友，你的提議讓我想到了必勝的方法。",
            backgroundName: "d1",
            bgmName: "BGMJ"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "--偶像。",
            backgroundName: "d2",
            bgmName: "BGMJ"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "他喜歡偶像這件事他藏得很好，但還是被我發現了。",
            backgroundName: "d2",
            bgmName: "BGMJ"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "如果他喜歡偶像，那我就成為偶像。只是……該從哪裡開始呢？",
            backgroundName: "d3",
            bgmName: "BGMJ"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "叮叮叮……再睡五分鐘……",
            backgroundName: "bed",
            bgmName: "GM"
        ),
        DialogueLine(
            speaker: "心中的天使",
            text: "起床了起床了！",
            backgroundName: "i6",
            bgmName: nil
        ),
        DialogueLine(
            speaker: "心中的惡魔",
            text: "沒用的，繼續睡吧。",
            backgroundName: "i5",
            bgmName: nil
        ),
        DialogueLine(
            speaker: "心中的天使",
            text: "想想你是為了誰努力的！",
            backgroundName: "i7",
            bgmName: "bgmh"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "--我坐起身。",
            backgroundName: "i",
            bgmName: "bgmh"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "eemu，打起精神來開始吧。",
            backgroundName: "i4",
            bgmName: "bgmh"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "最近，周圍好像有哪裡不一樣了。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "假日我總是早起準備幫店裡的備料，某天往窗外一看，看到了令我震驚的一幕。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "平常會睡到中午的她，竟然已經在跑步了。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "她來店裡時，也不再喝我為她調的特調，而是改點純黑咖啡。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "我大概猜到發生了什麼事。她一定有了新的目標，而身為她的朋友，我當然得支持。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),

        DialogueLine(
            speaker: "{player}",
            text: "今天又更早了一些起來備料，看著仍毫無動靜的，這間店真正的主人我的父母的房間，不禁感嘆這店到底是誰開的，處理好了，好這個時間點應該剛好(出了店門)。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "有點喘……但還能繼續。",
            backgroundName: "st1",
            bgmName: "W"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "……咦？前面那個身影是--他？糟了，素顏，運動服，形象全滅。",
            backgroundName: "st2",
            bgmName: "W"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "早安，在晨跑嗎？",
            backgroundName: "st",
            bgmName: "W"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "對、對啊(被看到了啦，冷靜冷靜，外表亂沒關係，姿態不能跟著亂），好巧。你也是？",
            backgroundName: "st3",
            bgmName: "W"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "開店前出來運動一下。你吃早餐了嗎？",
            backgroundName: "st",
            bgmName: "W"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "吃、吃了……（肚子叫，今天運氣也太爛了吧，完了我形象全毀了 ）",
            backgroundName: "st4",
            bgmName: "W"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "不要太勉強自己，要不要來店裡坐坐？",
            backgroundName: "st",
            bgmName: "W"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "……好（生無可戀，但被關心了又有點小開心） 。",
            backgroundName: "st3",
            bgmName: "W"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "恭喜，你是今天的第一位客人。要來點什麼嗎？",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "你幫我選吧。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: nil,
            text: "--一直都是這樣。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "這位小姐，這可難倒我了，不過待我去去就回。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "謝謝。",
            backgroundName: "cos",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: nil,
            text: "一段時間後，他端上來的是烤得恰到好處的吐司和撒了黑胡椒的荷包蛋，非常健康，正好符合我現在的狀態。",
            backgroundName: "di",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: nil,
            text: "飲料是黑咖啡。雖然不是那個，多少有點不習慣，但從這些東西來看，我知道--他注意到了我的變化。",
            backgroundName: "cou",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: nil,
            text: "（開心。這代表任務有進展了。）",
            backgroundName: "cos",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "你最近……是不是有什麼目標？",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "（計畫通。）我想當偶像。",
            backgroundName: "cos",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "是嗎。那我還挺期待的，親眼目睹一位偶像的誕生。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "可以讓我當你的觀眾嗎？",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "……當然。",
            backgroundName: "cos",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: nil,
            text: "從那天開始，我的練習多了一個專屬觀眾。",
            backgroundName: "t",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: nil,
            text: "我也成了，只屬於他的偶像。",
            backgroundName: "t",
            bgmName: nil
        ),
        DialogueLine(
            speaker: nil,
            text: "不知不覺，我開始喜歡上了表演，或者該說--喜歡上當偶像這件事本身。",
            backgroundName: "t",
            bgmName: nil
        ),
        DialogueLine(
            speaker: nil,
            text: "暑假結束，生活回到正軌，練習卻沒有停，他也一直陪著我。",
            backgroundName: "t",
            bgmName: nil
        ),
        DialogueLine(
            speaker: "{player}",
            text: "今天辛苦了，我去準備東西給你喝。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: nil,
            text: "（好久沒喝那個了，好想喝……但為了控制糖分，他應該會拿黑咖啡吧。）",
            backgroundName: "cof",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "怎麼一臉驚訝的樣子？你不是最喜歡喝這個了嗎？",
            backgroundName: "scof",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "不控制糖分……可以嗎？",
            backgroundName: "cou",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "偶爾一次當然沒問題，不要把自己逼太緊。來，快喝吧。",
            backgroundName: "co",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "謝謝 ^-^",
            backgroundName: "cos",
            bgmName: "bgmc"
        ),

        DialogueLine(
            speaker: "月城 雪音",
            text: "你有想過要讀哪裡嗎？",
            backgroundName: "cou",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "不知道，哪裡都無所謂，反正都行。",
            backgroundName: "co",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "……是嗎。我想讀演藝學校。",
            backgroundName: "co",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: nil,
            text: "（想到上大學就有點不安，我不想現在這樣的生活結束，不想和他分開。）",
            backgroundName: "cou",
            bgmName: "ko"
        ),

        DialogueLine(
            speaker: nil,
            text: "之後過了一陣子，我參加了很多大學的術科考試，最後幸運地考上了一間還不錯的演藝學校。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: nil,
            text: "但他會去哪裡，我還不知道。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: nil,
            text: "我不想聽到他會去到離我很遠的答案，但還是只能去問他。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: nil,
            text: "在家門口看到了他。我努力保持自然，問出口。",
            backgroundName: "hm",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "你……考到哪裡？",
            backgroundName: "hm1",
            bgmName: nil
        ),
        DialogueLine(
            speaker: "{player}",
            text: "正巧，和你一樣，在同個城市呢。",
            backgroundName: "hm",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: nil,
            text: "（心裡的顧慮瞬間消失，有點想哭，忍住，忍不住。）",
            backgroundName: "hmc",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "怎麼了嗎？",
            backgroundName: "hm",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "沒事，我只是……太開心了。",
            backgroundName: "hmc",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "開心什麼？",
            backgroundName: "hm",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "秘密。",
            backgroundName: "hms",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: nil,
            text: "就這樣，我們一起前往了同一個地方。",
            backgroundName: "t",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: nil,
            text: "大學生活相當充實，我學到了很多，也非常喜歡。",
            backgroundName: "t",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: nil,
            text: "唯一的不足，是不能每天見到他。但每個週末，都是我最期待的時候。",
            backgroundName: "t",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: nil,
            text: "   因為可以去找他，每次去找他也是有咖啡可以喝，雖然因為沒有設備，味道有些不同，但仍然非常好喝，但最重要的是繼續我的計劃",
            backgroundName: "t",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: nil,
            text: "有時候是唱歌練習、有時候是舞蹈、又有時候會是隨便練些什麼，他總能指出我沒注意到的地方。",
            backgroundName: "t",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: nil,
            text: "兩年後，我決定真正成為偶像，參加徵選。",
            backgroundName: "t",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: nil,
            text: "徵選的團體，是我特意選的--「blue wind」。",
            backgroundName: "t",
            bgmName: "bgmd"
        ),
        DialogueLine(
            speaker: nil,
            text: "那是我發現他喜歡偶像時，他最喜歡的團體。",
            backgroundName: "t",
            bgmName: "bgmh"
        ),
        DialogueLine(
            speaker: nil,
            text: "徵選的過程相當困難，但我可以的。",
            backgroundName: "ts",
            bgmName: "bgmh"
        ),
        DialogueLine(
            speaker: nil,
            text: "為了他--我可以的。",
            backgroundName: "ts",
            bgmName: "bgmh"
        ),
        DialogueLine(
            speaker: nil,
            text: "過了一段時間。",
            backgroundName: "t",
            bgmName: nil
        ),
        DialogueLine(
            speaker: nil,
            text: "過了一段時間結果信寄過來了，我一個人不敢開，就叫他過來了。忐忑不安的心，顫抖不已的手，拿在手上的信，在我身旁的他，滿奇特的景象，還是有點不敢打開。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "不管了我要打開了。",
            backgroundName: "t",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "選選上了，我終於是偶像了。",
            backgroundName: "hmss",
            bgmName: nil
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "(情不自禁地抱了上去)",
            backgroundName: "hmsss",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "恭喜......",
            backgroundName: "hmsss",
            bgmName: nil
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "（都已經到了這種情況了仍是一點反應都沒有呢）",
            backgroundName: "hm1",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "你就沒有什麼其他想說的嗎？你不是最喜歡偶像了嗎？",
            backgroundName: "hm1",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: nil,
            text: "......",
            backgroundName: "hm",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "為什麼要保持沈默,明明明明關係都已經那麼近了？為什麼就是不向我告白？",
            backgroundName: "hmc",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "如果不喜歡我，為什麼對我這麼好？",
            backgroundName: "hmc",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "……對不起。",
            backgroundName: "hmc",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "......",
            backgroundName: "hmc",
            bgmName: "ko"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "我喜歡你。",
            backgroundName: "hmsss",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: "月城 雪音",
            text: "笨蛋,為什麼不早點說,害我等了這麼久。",
            backgroundName: "hmsss",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "……對不起。",
            backgroundName: "hmsss",
            bgmName: "Untitled"
        ),

        DialogueLine(
            speaker: "月城 雪音",
            text: "我和他就這樣在一起了耶～，這也是我偶像之路的起點。\nＴＨＥ ＥＮＤ",
            backgroundName: "ts",
            bgmName: "Untitled"
        ),
        DialogueLine(
            speaker: nil,
            text: "番外：喜歡偶像的理由",
            backgroundName: "t",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "在小時候，因為很喜歡一個女孩，想更和他接近，所已將他所說的一切都記了下來。",
            backgroundName: "t",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "有一天，他說：「我的夢想是，長大後想要當偶像。」，不知道偶像是什麼的男孩為了他，展開了研究，結果一個不小心就著了迷。",
            backgroundName: "t",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: "{player}",
            text: "很久以後，也許女孩已經忘記兒時所說的夢想，但男孩卻一直記了下來，和喜歡他的感情也一直存留在心中。",
            backgroundName: "t",
            bgmName: "bgmc"
        ),
        DialogueLine(
            speaker: nil,
            text: "作者結語",
            backgroundName: "t",
            bgmName: "so"
        ),
        DialogueLine(
            speaker: nil,
            text: "希望大家喜歡這篇簡單的小故事，這是為了這堂通識通識課專門寫的。",
            backgroundName: "tm",
            bgmName: "so"
        ),
        DialogueLine(
            speaker: nil,
            text: "因為時間有一點趕，加上我文筆不好，收尾沒做好真的非常抱歉，有請看到這邊的各位海涵。",
            backgroundName: "tm",
            bgmName: "so"
        ),
        DialogueLine(
            speaker: nil,
            text: "非常感謝看完的玩家，向你們獻上我最誠摯的感謝。",
            backgroundName: "tmb",
            bgmName: "so"
        ),
    ]

    
    var currentLine: DialogueLine {
        
        let index = min(max(currentLineIndex, 0), script.count - 1)
        let line = script[index]
        return DialogueLine(
            speaker: line.speaker?.replacingOccurrences(of: "{player}", with: playerName),
            text: line.text.replacingOccurrences(of: "{player}", with: playerName),
            backgroundName: line.backgroundName,
            bgmName: line.bgmName
        )
    }
    
    func nextLine() {
            if currentLineIndex < script.count - 1 {
                currentLineIndex += 1
                
               
                AudioManager.shared.playBGM(soundName: script[currentLineIndex].bgmName)
            }
        }
    
    
    func saveGame(to slot: Int) {
        let data = SaveData(
            id: slot,
            currentLineIndex: currentLineIndex,
            playerName: playerName,
            currentBGMName: script[currentLineIndex].bgmName,
            timestamp: Date(),
            previewText: currentLine.text
        )
        
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: "VNSave_Slot_\(slot)")
            print("遊戲已存檔至 Slot \(slot)")
        }
    }
    
    func loadGame(from slot: Int) -> Bool {
            guard let data = UserDefaults.standard.data(forKey: "VNSave_Slot_\(slot)"),
                  let decoded = try? JSONDecoder().decode(SaveData.self, from: data) else { return false }
            
            self.currentLineIndex = decoded.currentLineIndex
            self.playerName = decoded.playerName
            
          
            AudioManager.shared.playBGM(soundName: decoded.currentBGMName)
            
            return true
        }
    
    
    func getSaveInfo(slot: Int) -> SaveData? {
        guard let data = UserDefaults.standard.data(forKey: "VNSave_Slot_\(slot)"),
              let decoded = try? JSONDecoder().decode(SaveData.self, from: data) else { return nil }
        return decoded
    }
}


struct SaveLoadView: View {
    @ObservedObject var engine: GameEngine
    @Binding var isPresented: Bool
    let mode: Mode
    
   
    var onLoadSuccess: (() -> Void)? = nil
    
    enum Mode {
        case save
        case load
        var title: String { self == .save ? "儲存進度" : "讀取進度" }
    }
    
    let slots = Array(1...5)
    
    var body: some View {
        ZStack {
            backgb()
            VStack {
               
                HStack {
                    Button("關閉") { isPresented = false }
                        .foregroundColor(.gray)
                    Spacer()
                    Text(mode.title).font(.title2).bold().foregroundColor(.pink)
                    Spacer()
                    Color.clear.frame(width: 40)
                }
                .padding()
                .background(Color.white.opacity(0.9))

                
                ScrollView {
                    VStack(spacing: 15) {
                        ForEach(slots, id: \.self) { slot in
                            SlotRow(slot: slot, saveData: engine.getSaveInfo(slot: slot), mode: mode) {
                               
                                if mode == .save {
                                    engine.saveGame(to: slot)
                                    isPresented = false
                                } else {
                                   
                                    if engine.loadGame(from: slot) {
                                        onLoadSuccess?()
                                        isPresented = false
                                                        }
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
        }
    }
}


struct SlotRow: View {
    let slot: Int
    let saveData: SaveData?
    let mode: SaveLoadView.Mode
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
               
                Text("NO.\(slot)")
                    .font(.largeTitle)
                    .bold()
                    .foregroundColor(.pink.opacity(0.5))
                    .frame(width: 80)
                
               
                VStack(alignment: .leading, spacing: 5) {
                    if let data = saveData {
                        Text(data.dateString)
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(data.previewText)
                            .font(.subheadline)
                            .foregroundColor(.black)
                            .lineLimit(1)
                    } else {
                        Text("---- 空白存檔 ----")
                            .foregroundColor(.gray.opacity(0.5))
                    }
                }
                Spacer()
                
                
                if mode == .save {
                    Image(systemName: "square.and.arrow.down")
                        .foregroundColor(.pink)
                } else if saveData != nil {
                    Image(systemName: "play.fill")
                        .foregroundColor(.pink)
                }
            }
            .padding()
            .background(Color.white.opacity(0.9))
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 3)
        }
        .disabled(mode == .load && saveData == nil) //
    }
}


struct VisualNovelMainView: View {
    @StateObject private var engine = GameEngine()
    @ObservedObject private var audio = AudioManager.shared
    
    
    let menuBGMName = "Untitled"
    
    @State private var appState: AppState = .mainMenu
    @State private var showSecondView = false
    
    @State private var showSaveLoadScreen = false
    @State private var saveLoadMode: SaveLoadView.Mode = .load
    
    enum AppState { case mainMenu, nameInput, inGame }
    
    var body: some View {
        ZStack {
            switch appState {
            case .mainMenu:
                MainMenu(
                    onNew: { appState = .nameInput },
                    onLoad: {
                        saveLoadMode = .load
                        showSaveLoadScreen = true
                    },
                    onSet: { engine.showSettings = true },
                    offgame: { showSecondView = true }
                )
                
                .onAppear {
                    AudioManager.shared.playBGM(soundName: menuBGMName)
                }
                
            case .nameInput:
                NameInputScreen(
                    name: $engine.playerName,
                    onStart: {
                        engine.currentLineIndex = 0
                        
                        AudioManager.shared.playBGM(soundName: engine.script[0].bgmName)
                        appState = .inGame
                    },
                    onBack: { appState = .mainMenu }
                )
                
            case .inGame:
                GameScreen(
                    engine: engine,
                    onHome: {
                      
                        appState = .mainMenu
                    },
                    onSave: {
                        saveLoadMode = .save
                        showSaveLoadScreen = true
                    }
                )
            }
            
            if engine.showSettings {
                            SettingsPopup(show: $engine.showSettings, audio: audio)
                        }
        }
        .sheet(isPresented: $showSaveLoadScreen) {
            SaveLoadView(
                            engine: engine,
                            isPresented: $showSaveLoadScreen,
                            mode: saveLoadMode,
                            onLoadSuccess: {
                                
                                self.appState = .inGame
                            }
                        )
        }
    }
}



struct GameScreen: View {
    @ObservedObject var engine: GameEngine
    let onHome: () -> Void
    let onSave: () -> Void
    
    var body: some View {
        ZStack {
           
            Image(engine.currentLine.backgroundName)
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
           
            if let characterName = engine.currentLine.speaker {
                Image(characterName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 350)
                    .offset(y: 50)
                   
                    .id("char_\(characterName)")
                    .transition(.opacity)
            }
            
            VStack {
                
                HStack(spacing: 220) {
                    VNIconButton(system: "square.and.arrow.down.fill", action: onSave)
                    VNIconButton(system: "house.fill", action: onHome)
                }
                .padding(.horizontal, 20)
                .padding(.top, 40)
                
                Spacer()
                
                
                VNDialogueBox(
                    speaker: engine.currentLine.speaker,
                    text: engine.currentLine.text
                ) {
                    engine.nextLine()
                }
                .id(engine.currentLineIndex)
            }
        }
       
        
        .animation(.default, value: engine.currentLineIndex)
    }
}


struct VNDialogueBox: View {
    let speaker: String?
    let text: String
    let onNext: () -> Void
    
    @State private var displayedText: String = ""
    @State private var isTyping: Bool = false
    @State private var timer: Timer?
    @State private var arrowBounce = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if let speaker = speaker, !speaker.isEmpty {
                Text(speaker)
                    .font(.headline)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(Color.white)
                    .foregroundColor(.pink)
                    .cornerRadius(8)
            }
            
            Text(displayedText)
                .font(.title3)
                .foregroundColor(.white)
                .lineSpacing(5)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            HStack {
                Spacer()
                if !isTyping {
                    Image(systemName: "chevron.down.circle.fill")
                        .foregroundColor(.white)
                        .font(.title)
                        .offset(y: arrowBounce ? 5 : 0)
                        .onAppear {
                            withAnimation(.easeInOut(duration: 0.6).repeatForever()) { arrowBounce = true }
                        }
                }
            }
        }
        .padding(20)
        .padding(.bottom, 20)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(LinearGradient(colors: [Color.pink.opacity(0.9), Color.pink.opacity(0.7)],
                                     startPoint: .top,
                                     endPoint: .bottom))
                .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.8), lineWidth: 3))
                .shadow(radius: 10)
        )
        .frame(width: 370, height: 200)
        
        .onAppear {
            startTyping()
        }
        .onTapGesture {
            if isTyping { completeImmediately() }
            else { onNext() }
        }
    }
    
    private func startTyping() {
        timer?.invalidate()
        isTyping = true
        displayedText = ""
        
        let characters = Array(text)
        guard !characters.isEmpty else {
            isTyping = false
            return
        }

        
        displayedText = String(characters[0])
        var charIndex = 1

        timer = Timer.scheduledTimer(withTimeInterval: 0.04, repeats: true) { t in
            if charIndex < characters.count {
                displayedText.append(characters[charIndex])
                charIndex += 1
            } else {
                t.invalidate()
                isTyping = false
            }
        }
    }
    
    private func completeImmediately() {
        timer?.invalidate()
        displayedText = text
        isTyping = false
    }
}



struct MainMenu: View {
    let onNew: () -> Void
    let onLoad: () -> Void
    let onSet: () -> Void
    let offgame: () -> Void
    var body: some View {
        NavigationView{
            ZStack {
                backgb()
                VStack {
                    Image(.taro)
                        .resizable()
                        .scaledToFit()
                    
                        .scaleEffect(8)
                        .foregroundColor(.pink.opacity(0.3))
                        .frame(width: 200)
                        .padding(.top,-150)
                        .padding(.leading, 20)
                }.padding(.top, -150)
                VStack(spacing: 25) {
                    
                    
                    
                    MenuBtn(t: "新遊戲", a: onNew)
                    
                    MenuBtn(t: "載入進度", a: onLoad)
                    MenuBtn(t: "設定音量", a: onSet)
                    
                   
                    NavigationLink(destination: cc().navigationBarBackButtonHidden(true)) {
                        ZStack {
                            Rectangle()
                                .frame(width: 220, height: 55)
                                .background(Color.white)
                                .foregroundColor(.white)
                                .cornerRadius(28)
                                .shadow(color: .pink.opacity(0.3), radius: 5)
                            
                            Text("退出")
                                .bold()
                                .foregroundStyle(.pink)
                        }
                    }
                    .simultaneousGesture(TapGesture().onEnded {
                       
                        AudioManager.shared.stopBGM()
                        print("已停止 BGM 並退出至 CC 畫面")
                    })
                }
                .padding(.bottom,-350)
            }
        }
    }
}
struct backgb: View {
    var body: some View {
        ZStack {
            Color.pink.opacity(0.1).ignoresSafeArea()
            GeometryReader { geo in
                Path { path in
                    let size: CGFloat = 40
                    for y in stride(from: 0, to: geo.size.height, by: size) {
                        for x in stride(from: 0, to: geo.size.width, by: size) { path.addEllipse(in: CGRect(x: x, y: y, width: 4, height: 4)) }
                    }
                }.fill(Color.pink.opacity(0.2))
            }
        }
    }
}

struct NameInputScreen: View {
    @Binding var name: String
    let onStart: () -> Void
    let onBack: () -> Void
    var body: some View {
        ZStack {
            backgb()
            VStack(spacing: 30) {
                Text("輸入你的名字").font(.title).bold().foregroundColor(.pink)
                TextField("在這裡輸入...", text: $name).textFieldStyle(.roundedBorder).padding(.horizontal, 50).multilineTextAlignment(.center)
                HStack(spacing: 20) {
                    Button("返回", action: onBack).buttonStyle(.bordered).tint(.gray)
                    Button("開始", action: onStart).buttonStyle(.borderedProminent).tint(.pink).disabled(name.isEmpty)
                }
            }
        }
    }
}

struct SettingsPopup: View {
    @Binding var show: Bool
    @ObservedObject var audio: AudioManager
    var body: some View {
        ZStack {
            Color.black.opacity(0.5).ignoresSafeArea().onTapGesture { show = false }
            VStack(spacing: 20) {
                Text("音量設定").font(.headline)
                HStack {
                    Image(systemName: "speaker.fill")
                    Slider(value: $audio.volume, in: 0...1).accentColor(.pink)
                    Image(systemName: "speaker.wave.3.fill")
                }
                Button("確定") { show = false }.buttonStyle(.borderedProminent).tint(.pink)
            }
            .padding(30).background(Color.white).cornerRadius(20).padding(40)
        }
    }
}

struct MenuBtn: View {
    let t: String, a: () -> Void
    var body: some View {
        Button(action: a) {
            Text(t).bold().frame(width: 220, height: 55).background(Color.white).foregroundColor(.pink).cornerRadius(28).shadow(color: .pink.opacity(0.3), radius: 5)
        }
    }
}

struct VNIconButton: View {
    let system: String, action: () -> Void
    var body: some View {
        Button(action: action) {
            Image(systemName: system).padding(12).background(Color.white.opacity(0.9)).foregroundColor(.black).clipShape(Circle()).shadow(radius: 2).frame(width: 100)
        }
    }
}

struct VN_Preview: PreviewProvider {
    static var previews: some View {
        VisualNovelMainView()
           
    }
}
