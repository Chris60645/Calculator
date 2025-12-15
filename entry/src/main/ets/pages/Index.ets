@Entry
@Component
struct Calculator {
  @State currentInput: string = '';
  @State result: string = '';
  @State operator: string = '';
  @State firstOperand: number = 0;

  build() {
    Column() {
      // 显示区域
      Column() {
        Text(this.result)
          .fontSize(20)
          .fontColor('#888888')
          .textAlign(TextAlign.End) // 替换Right为End
          .width('100%')
          .padding(5);

        Text(this.currentInput || '0')
          .fontSize(35)
          .fontWeight(FontWeight.Bold)
          .textAlign(TextAlign.End) // 替换Right为End
          .width('100%')
          .padding(5);
      }
      .width('100%')
      .backgroundColor('#f5f5f5')
      .borderRadius(10)
      .padding(10)
      .margin(10);

      // 按键区域（Grid布局）
      Grid() {
        // 第一行
        GridItem() { Button('AC').onClick(() => this.clear()) }
        GridItem() { Button('÷').onClick(() => this.setOperator('÷')) }
        GridItem() { Button('×').onClick(() => this.setOperator('×')) }
        GridItem() { Button('-').onClick(() => this.setOperator('-')) }

        // 第二行
        GridItem() { Button('7').onClick(() => this.appendNumber('7')) }
        GridItem() { Button('8').onClick(() => this.appendNumber('8')) }
        GridItem() { Button('9').onClick(() => this.appendNumber('9')) }
        GridItem() { Button('+').onClick(() => this.setOperator('+')) }

        // 第三行：=键跨列用.columnSpan(1)（实际无需跨列，你之前写1列等于没跨）
        GridItem() { Button('4').onClick(() => this.appendNumber('4')) }
        GridItem() { Button('5').onClick(() => this.appendNumber('5')) }
        GridItem() { Button('6').onClick(() => this.appendNumber('6')) }
        GridItem() { Button('=').onClick(() => this.calculate()).backgroundColor('#ff9500') }

        // 第四行
        GridItem() { Button('1').onClick(() => this.appendNumber('1')) }
        GridItem() { Button('2').onClick(() => this.appendNumber('2')) }
        GridItem() { Button('3').onClick(() => this.appendNumber('3')) }
        GridItem() { Button('=').onClick(() => this.calculate()).backgroundColor('#ff9500') }

        // 第五行：修正=按钮事件
        GridItem() { Button('0').onClick(() => this.appendNumber('0')) }
        GridItem() { Button('.').onClick(() => this.appendDot()) }
        GridItem() { Button('←').onClick(() => this.backspace()) }
        GridItem() { Button('=').onClick(() => this.calculate()).backgroundColor('#ff9500') }
      }
      .columnsTemplate('1fr 1fr 1fr 1fr')
      .rowsTemplate('1fr 1fr 1fr 1fr 1fr')
      .width('100%')
      .height('70%')
      .margin(10)
      .rowsGap(5) // 行间距
      .columnsGap(5); // 列间距（替代gap）

    }
    .width('100%')
    .height('100%')
    .backgroundColor('#ffffff');
  }

  // 以下方法保持不变
  appendNumber(num: string) {
    if (this.currentInput === '0' && num !== '.') {
      this.currentInput = num;
    } else {
      this.currentInput += num;
    }
  }

  appendDot() {
    if (!this.currentInput.includes('.')) {
      this.currentInput = this.currentInput || '0';
      this.currentInput += '.';
    }
  }

  setOperator(op: string) {
    if (this.currentInput) {
      this.firstOperand = parseFloat(this.currentInput);
      this.operator = op;
      this.result = `${this.firstOperand} ${op}`;
      this.currentInput = '';
    }
  }

  calculate() {
    if (this.firstOperand && this.operator && this.currentInput) {
      const secondOperand = parseFloat(this.currentInput);
      let res = 0;

      switch (this.operator) {
        case '+':
          res = this.firstOperand + secondOperand;
          break;
        case '-':
          res = this.firstOperand - secondOperand;
          break;
        case '×':
          res = this.firstOperand * secondOperand;
          break;
        case '÷':
          if (secondOperand === 0) {
            this.result = '错误：除数不能为0';
            this.currentInput = '';
            return;
          }
          res = this.firstOperand / secondOperand;
          break;
      }

      this.result = `${this.firstOperand} ${this.operator} ${secondOperand} =`;
      this.currentInput = res.toString().length > 10 ? res.toFixed(6) : res.toString();
      this.firstOperand = res;
      this.operator = '';
    }
  }

  clear() {
    this.currentInput = '';
    this.result = '';
    this.firstOperand = 0;
    this.operator = '';
  }

  backspace() {
    if (this.currentInput) {
      this.currentInput = this.currentInput.slice(0, -1);
    }
  }
}