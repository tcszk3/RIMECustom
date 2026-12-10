# RIME 自用配置

本 repo 用来存档自己的 RIME 配置。

---

## 结构等

```
RIMECustom/
  default.custom.yaml           自定义设定
  luna_pinyin.custom.yaml       朙月拼音的总设定
  luna_pinyin_simp.custom.yaml  简体版朙月拼音的设定
  fuzzy.yaml                    模糊音设定
  weasel.custom.yaml            主题等设定
  zh.ico                        Windows11 风格的 IME 输入状态指示器，下同
  en.ico
  mobile/                       适用于手机 RIME 插件的设定 
```

---

## 特性

1. 类似于 Windows 11 日语 IME 的输入法候选主题与修改版的缓冲区提示类型的主题。另外同步修改 RIME 原本样式的输入状态指示器为 Windows 11 风格的指示器，暂时不支持 dark theme。
2. 修改版的输入缓冲区指示器，示例如下

```
nin hao  [ * １您好   ２宁浩   ３您   ４宁   ５凝  ]
```

3. 类似于微软拼音的“以词定字”输入方式，示例如下

```
da jia hao => 大家好
按 - -> 选取"大" 即词语首字
按 = -> 选取"好" 即词语末字
```

4. 跨平台使用，兼容 Fcitx5-Android.fx 版本的 RIME 插件。

---

## 注意

Linux 平台下不应该将 `weasel.custom.yaml` 进行复制，需另外自行配置相关内容

实测 ibus-rime 环境下可以使用除了主题自定义之外的其他的全部内容
