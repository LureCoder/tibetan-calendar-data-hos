export interface DayData {
  gregorian_year: number;
  gregorian_month: number;
  gregorian_day: number;
  weekday: number;
  tibetan_year: string;
  tibetan_year_element: string;
  tibetan_year_animal: string;
  tibetan_month: string;
  tibetan_month_name: string;
  tibetan_day: string;
  is_leap_day: boolean;
  is_month_start: boolean;
  is_year_start: boolean;
  festival: string;
  special_note: string;
  solar_eclipse: boolean;
  lunar_eclipse: boolean;
  eclipse_detail: string;
}

export interface MonthData {
  month: number;
  days: DayData[];
}

export interface YearData {
  year: number;
  months: MonthData[];
}