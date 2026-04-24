import { router } from '@kit.ArkUI';

interface RouterParams {
  result: string;
}

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  private router = this.getUIContext().getRouter();

  onPageShow(): void {
    const params = this.router.getParams() as RouterParams;
    if (params && params.result) {
      this.message = params.result;
    }
  }

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
        .onClick(() => {
          this.router.pushUrl({ url: 'pages/Detail' }).catch(() => {

          });
        })
    }
    .height('100%')
    .width('100%')
  }
}