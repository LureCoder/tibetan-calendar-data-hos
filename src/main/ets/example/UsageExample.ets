import { TibetanCalendarDataProvider, DayData } from 'tibetan-calendar-data';
import { resourceManager } from '@kit.LocalizationKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { common } from '@kit.AbilityKit';

type Context = common.UIAbilityContext;

const TAG = 'TibetanCalendarExample';
const DOMAIN = 0xFF00;

export class TibetanCalendarExample {
  private provider: TibetanCalendarDataProvider;

  constructor(context: Context) {
    this.provider = TibetanCalendarDataProvider.getInstance();
    const resMgr = resourceManager.getResourceManagerSync(context);
    this.provider.initialize(resMgr);
  }

  async runAllTests(): Promise<void> {
    await this.testGetDayData();
    await this.testGetDayDataByDate();
    await this.testGetMonthData();
    await this.testGetYearData();
    await this.testAvailableYears();
    await this.testPreloadAndCache();
    hilog.info(DOMAIN, TAG, 'All tests completed.');
  }

  private async testGetDayData(): Promise<void> {
    const dayData = await this.provider.getDayData(2024, 1, 1);
    if (dayData) {
      hilog.info(DOMAIN, TAG, `公历日期: ${dayData.gregorian_year}-${dayData.gregorian_month}-${dayData.gregorian_day}`);
      hilog.info(DOMAIN, TAG, `藏历日期: ${dayData.tibetan_year}年 ${dayData.tibetan_month}月 ${dayData.tibetan_day}日`);
      hilog.info(DOMAIN, TAG, `节日: ${dayData.festival || '无'}`);
      hilog.info(DOMAIN, TAG, `特殊备注: ${dayData.special_note || '无'}`);
    }
  }

  private async testGetDayDataByDate(): Promise<void> {
    const date = new Date(2024, 0, 15);
    const dayData = await this.provider.getDayDataByDate(date);
    if (dayData) {
      hilog.info(DOMAIN, TAG, `通过Date对象查询: ${dayData.tibetan_day}`);
    }
  }

  private async testGetMonthData(): Promise<void> {
    const monthData = await this.provider.getMonthData(2024, 1);
    hilog.info(DOMAIN, TAG, `2024年1月共有 ${monthData.length} 天的数据`);
  }

  private async testGetYearData(): Promise<void> {
    const yearData = await this.provider.getYearData(2024);
    hilog.info(DOMAIN, TAG, `2024年共有 ${yearData.length} 天的数据`);
  }

  private async testAvailableYears(): Promise<void> {
    const years = this.provider.availableYears;
    const range = this.provider.availableYearsRange;
    hilog.info(DOMAIN, TAG, `可用年份范围: ${years[0]} 到 ${years[years.length - 1]}`);
    hilog.info(DOMAIN, TAG, `范围对象: ${range.start} - ${range.end}`);
  }

  private async testPreloadAndCache(): Promise<void> {
    await this.provider.preloadYear(2025);
    hilog.info(DOMAIN, TAG, '已预加载2025年数据');

    this.provider.clearCache();
    hilog.info(DOMAIN, TAG, '已清除缓存');
  }
}

export function displayDayData(dayData: DayData): string {
  const lines: string[] = [
    `公历日期: ${dayData.gregorian_year}年${dayData.gregorian_month}月${dayData.gregorian_day}日`,
    `星期: ${['日', '一', '二', '三', '四', '五', '六'][dayData.weekday]}`,
    `藏历日期: ${dayData.tibetan_year}年 ${dayData.tibetan_month}月 ${dayData.tibetan_day}日`,
    `藏历年: ${dayData.tibetan_year} (${dayData.tibetan_year_element}${dayData.tibetan_year_animal})`,
    `藏历月: ${dayData.tibetan_month} (${dayData.tibetan_month_name})`,
  ];

  if (dayData.festival) {
    lines.push(`节日: ${dayData.festival}`);
  }

  if (dayData.special_note) {
    lines.push(`特殊备注: ${dayData.special_note}`);
  }

  if (dayData.solar_eclipse) {
    lines.push(`日食: ${dayData.eclipse_detail || '有'}`);
  }

  if (dayData.lunar_eclipse) {
    lines.push(`月食: ${dayData.eclipse_detail || '有'}`);
  }

  if (dayData.is_leap_day) {
    lines.push('闰日');
  }

  if (dayData.is_month_start) {
    lines.push('月初');
  }

  if (dayData.is_year_start) {
    lines.push('年初');
  }

  return lines.join('\n');
}