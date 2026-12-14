import Foundation

/// 界面语言选择：跟随系统 / 简体中文 / English
enum AppLanguage: String, CaseIterable, Identifiable {
    case system = "system"
    case chinese = "zh"
    case english = "en"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .system: return "跟随系统"
        case .chinese: return "简体中文"
        case .english: return "English"
        }
    }
}

/// 界面本地化工具。语言选择存入 UserDefaults，切换后由 RootView 重建界面树刷新。
enum Localization {
    static let languageKey = "appLanguage"

    static var current: AppLanguage {
        let raw = UserDefaults.standard.string(forKey: languageKey) ?? AppLanguage.system.rawValue
        return AppLanguage(rawValue: raw) ?? .system
    }

    /// 当前是否应显示中文：显式选中文时用中文；选英文时用英文；跟随系统时看系统首选语言。
    static var isChinese: Bool {
        switch current {
        case .chinese: return true
        case .english: return false
        case .system:
            return Locale.preferredLanguages.first?.hasPrefix("zh") ?? false
        }
    }

    /// 查表：中文模式返回译文，否则返回原文（英文 key 本身即英文文案）。
    static func localized(_ english: String) -> String {
        guard isChinese else { return english }
        return zh[english] ?? english
    }
}

/// 全局简写
func L(_ english: String) -> String {
    Localization.localized(english)
}

/// 英文原文 -> 简体中文
private let zh: [String: String] = [
    // 主视图 / 导航
    "Transcribe": "转写",
    "History": "历史",
    "Translation (%@)": "译文（%@）",
    "Warning: %@": "警告：%@",
    "Translating...": "翻译中...",
    "Listening...": "聆听中...",
    "Saved": "已保存",
    "OK": "好",
    "Cancel": "取消",
    "Error": "错误",
    "Transcription saved to history.": "转写内容已保存到历史记录。",
    "Open Settings": "打开设置",
    "Microphone access is required to transcribe speech.": "需要麦克风权限才能进行语音转写。",
    "Tap the microphone button to start transcribing.": "点按麦克风按钮开始转写。",
    "Recording interrupted. Tap stop to finish.": "录音被中断，点按停止以结束。",

    // 音频源
    "Audio Source": "音频来源",
    "Voice": "麦克风",
    "System": "系统",
    "Start System Broadcast": "开始系统音频捕获",
    "Stop recording": "停止录音",
    "Start recording": "开始录音",

    // 语言与语音卡片
    "Language & Speech": "语言与语音",
    "Enable Translation": "启用翻译",
    "Speak Translated Audio": "朗读译文",
    "Source": "源语言",
    "Target": "目标语言",
    "Speech rate: %@": "语速：%@",
    "TTS Text": "语音文本",
    "No translated text yet.": "暂无译文。",
    "Checking translation availability...": "正在检查翻译可用性...",
    "Downloading translation models...": "正在下载翻译模型...",
    "Translation ready": "翻译就绪",
    "Language pair not supported": "不支持该语言对",
    "Download failed: %@": "下载失败：%@",

    // 翻译语言名
    "English": "英语",
    "Chinese": "中文",
    "Japanese": "日语",
    "Korean": "韩语",
    "Cantonese": "粤语",
    "Select language": "选择语言",

    // 设置页
    "Settings": "设置",
    "Actions": "操作",
    "Copy Text": "复制文本",
    "Clear Transcription": "清空转写",
    "Current Model": "当前模型",
    "Inference: %@": "推理方式：%@",
    "Transcription Settings": "转写设置",
    "Voice Activity Detection": "语音活动检测",
    "Enable Timestamps": "启用时间戳",
    "Done": "完成",
    "Language": "语言",

    // 历史页
    "No Transcriptions Yet": "暂无转写记录",
    "Your saved transcriptions will appear here.": "保存的转写内容会显示在这里。",

    // 详情页
    "Export Failed": "导出失败",
    "Transcription": "转写详情",
    "Model: %@": "模型：%@",

    // 启动/下载
    "Offline Transcription": "离线转写",
    "Downloading model...": "正在下载模型...",
    "Loading model...": "正在加载模型...",
    "Preparing...": "准备中...",

    // 错误信息
    "Microphone access was denied. Please enable it in Settings.": "麦克风访问被拒绝，请在“设置”中允许。",
    "Microphone access is restricted on this device.": "本设备限制了麦克风访问。",
    "Failed to download the model: %@": "模型下载失败：%@",
    "Failed to load the model: %@": "模型加载失败：%@",
    "Transcription failed: %@": "转写失败：%@",
    "Audio session setup failed: %@": "音频会话设置失败：%@",
    "No transcription model selected.": "未选择转写模型。",
    "The transcription model is not ready yet.": "转写模型尚未就绪。",
    "Recording was interrupted by another app or phone call.": "录音被其他应用或来电中断。",
    "Native translation is unavailable. Requires iOS 18.0+ with the Translation framework.": "本机翻译不可用，需要 iOS 18.0 及以上且支持翻译框架。",
    "Translation failed: %@": "翻译失败：%@",
    "Text-to-speech failed: %@": "语音合成失败：%@",
    "Failed to save: %@": "保存失败：%@",
]
