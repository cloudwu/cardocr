## 用于桌游卡片的 OCR

这个 Lua 程序通过调用 ollama ，使用 qwen3-vl 提取一张桌游卡片上的文本及图标信息 。

它依赖命令行程序 curl 和 base64 ，分别用于调用 ollama 的 api 以及对图片文件的编码。模型参数写在 request.lua 中。可在 msys/mingw 环境运行：

```
chcp.com 65001
lua ocr.lua test.jpg
```

测试用的卡片图片 test.jpg 来源于 Tabletop Simulator 创意工坊中的 mod : [Star Trek: Captain's Chair W/ Promo Cards](https://steamcommunity.com/sharedfiles/filedetails/?id=3474332258) 

![test.jpg](test.jpg)

结果输出在控制台，以下是输出结果：

---

### 识别出的文本列表
- MICHAEL BURNHAM (顶部左侧，白色背景，黑色字体)
- CAPTAIN [CHAIR] (顶部中间，白色背景，左侧有椅子图标)
- 5 [GROUP] (左侧，蓝色背景，白色字体，图标为两人对话框)
- HUMAN [FIGURE] (右上角橙色竖条，白色字体，图标为人形)
- SCIENTIST [SPHERE] (右上角蓝色竖条，白色字体，图标为球形)
- STARFLEET [STARFLEET_ICON] (右上角蓝色竖条，白色字体，图标为星舰标志)
- PASSIVE: During your Clean-up step, remove 1 [GEAR] from the Stardate card and place 2 [GEM] on a card in the Market instead. (下方蓝色区域，白色字体)

- ACTIVATION: Spend 3 [GEM] to gain an [ALLY] and 1 [GEAR]. (下方蓝色区域，白色字体)
- 1BUR01/26 (底部，黑色背景，白色字体)
- [ATOMIC] [QUESTION] (底部右侧，黄色背景，图标为原子符号和问号)

### 中央区域图片描述
卡片中央是一位身着红色星际舰队制服、留有长辫子的女性角色，背景为橙红色星云，整体呈现科幻风格。

### 图标标签及描述列表
- [CHAIR]：椅子形状的图标，用于标识船长职务
- [GROUP]：包含两个人形的对话框形状图标，用于表示群体数值
- [FIGURE]：人形图标，用于标识种族（如HUMAN）
- [SPHERE]：球形图标，用于标识科学家职业（如SCIENTIST）
- [STARFLEET_ICON]：星舰标志图标，用于标识星际舰队组织（如STARFLEET）
- [GEAR]：齿轮形状图标，用于表示机械类资源（如Stardate card中的齿轮）
- [GEM]：宝石形状图标，用于表示珍贵类资源（如Market中的宝石）
- [ALLY]：对话框形状图标，用于表示盟友（如gain an ally）
- [ATOMIC]：原子符号图标，用于表示原子类资源（如科学相关资源）
- [QUESTION]：问号图标，用于表示提问功能（如卡片中的未知信息）
