import { router } from '@kit.ArkUI';

interface RouterParams {
  result: string;
}

@Entry
@Component
struct Detail {
  @State inputText: string = '';
  private router = this.getUIContext().getRouter();

  build() {
    Column() {
      Text('请输入内容')
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 50, bottom: 20 })

      TextInput({ text: this.inputText, placeholder: '在此输入...' })
        .width('80%')
        .height(50)
        .margin({ bottom: 30 })
        .onChange((value: string) => {
          this.inputText = value;
        })

      Button('返回')
        .width('60%')
        .height(50)
        .onClick(() => {
          const result: RouterParams = { result: this.inputText };
          this.router.back({ url: 'pages/Index', params: result });
        })
    }
    .width('100%')
    .height('100%')
  }
}
