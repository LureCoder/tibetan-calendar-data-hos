import { DayData, MonthData, YearData } from './types/index';
import { resourceManager } from '@kit.LocalizationKit';
import { util } from '@kit.ArkTS';

export class TibetanCalendarDataProvider {
  private static instance: TibetanCalendarDataProvider;
  private yearDataCache: Map<number, YearData> = new Map();
  private resMgr: resourceManager.ResourceManager | null = null;
  private _availableYears: number[] = [];

  private constructor() {
    for (let year = 1952; year <= 2050; year++) {
      this._availableYears.push(year);
    }
  }

  public static getInstance(): TibetanCalendarDataProvider {
    if (!TibetanCalendarDataProvider.instance) {
      TibetanCalendarDataProvider.instance = new TibetanCalendarDataProvider();
    }
    return TibetanCalendarDataProvider.instance;
  }

  public initialize(resMgr: resourceManager.ResourceManager): void {
    this.resMgr = resMgr;
  }

  private ensureInitialized(): void {
    if (!this.resMgr) {
      throw new Error('TibetanCalendarDataProvider has not been initialized. Call initialize(resMgr) first.');
    }
  }

  public async getDayData(year: number, month: number, day: number): Promise<DayData | null> {
    this.ensureInitialized();

    if (year < 1952 || year > 2050) {
      return null;
    }

    const yearData = await this.loadYearData(year);
    if (!yearData) {
      return null;
    }

    for (const monthData of yearData.months) {
      if (monthData.month === month) {
        for (const dayData of monthData.days) {
          if (dayData.gregorian_day === day) {
            return dayData;
          }
        }
      }
    }

    return null;
  }

  public async getDayDataByDate(date: Date): Promise<DayData | null> {
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();

    return await this.getDayData(year, month, day);
  }

  public async getMonthData(year: number, month: number): Promise<DayData[]> {
    this.ensureInitialized();

    if (year < 1952 || year > 2050) {
      return [];
    }

    const yearData = await this.loadYearData(year);
    if (!yearData) {
      return [];
    }

    for (const monthData of yearData.months) {
      if (monthData.month === month) {
        return monthData.days;
      }
    }

    return [];
  }

  public async getYearData(year: number): Promise<DayData[]> {
    this.ensureInitialized();

    if (year < 1952 || year > 2050) {
      return [];
    }

    const yearData = await this.loadYearData(year);
    if (!yearData) {
      return [];
    }

    const allDays: DayData[] = [];
    for (const monthData of yearData.months) {
      allDays.push(...monthData.days);
    }
    return allDays;
  }

  public get availableYears(): number[] {
    return this._availableYears.slice();
  }

  public get availableYearsRange(): { start: number; end: number } {
    return { start: 1952, end: 2050 };
  }

  public async preloadYear(year: number): Promise<void> {
    this.ensureInitialized();
    await this.loadYearData(year);
  }

  public async preloadAllYears(): Promise<void> {
    this.ensureInitialized();
    const promises: Promise<YearData | null>[] = [];
    for (const year of this._availableYears) {
      promises.push(this.loadYearData(year));
    }
    await Promise.all(promises);
  }

  public clearCache(): void {
    this.yearDataCache.clear();
  }

  private async loadYearData(year: number): Promise<YearData | null> {
    const cached = this.yearDataCache.get(year);
    if (cached) {
      return cached;
    }

    try {
      const resMgr = this.resMgr!;
      const fileData = await resMgr.getRawFileContent(`${year}.json`);
      const decoder = new util.TextDecoder('utf-8');
      const jsonString = decoder.decodeToString(fileData);
      const yearData: YearData = JSON.parse(jsonString);

      this.yearDataCache.set(year, yearData);
      return yearData;
    } catch (error) {
      console.error(`Failed to load year data for ${year}:`, JSON.stringify(error));
      return null;
    }
  }
}

export default TibetanCalendarDataProvider;