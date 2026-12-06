# RIME 自用配置

本 repo 用来存档自己的 RIME 配置。

---

## 结构等

```
RIMECustom
  default.custom.yaml
  luna_pinyin.custom.yaml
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
