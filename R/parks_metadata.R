#' Meta data for Disney Touring Plan Park Data
#'
#' A dataset containing daily details on Disney World Parks
#'
#' @format A data frame with 2079 rows and 181 variables:
#' \describe{
#'   \item{date}{Park Day (not actual date stamp of the wait time, since some are after midnight), Date}
#'   \item{wdw_ticket_season}{Walt Disney World Single Day Price Type, alphanumeric}
#'   \item{dayofweek}{Day of Week, numeric}
#'   \item{dayofyear}{Day of Year (0 to 365), numeric}
#'   \item{weekofyear}{Week of Year (0 to 53), numeric}
#'   \item{monthofyear}{Month of Year (1 to 12), numeric}
#'   \item{year}{Year, numeric}
#'   \item{season}{Seasonal Category (Fall, Winter, Thanksgiving, etc.), alphanumeric}
#'   \item{holidaypx}{Proximity to Holiday (2-directional) (in days), numeric}
#'   \item{holidaym}{Holiday Metric (1 to 5 ranking), numeric}
#'   \item{holidayn}{Name of Holiday, alphanumeric}
#'   \item{holiday}{Day is a Holiday (1 = yes, 0 = no), numeric}
#'   \item{wdwticketseason}{WDW 1-day ticket season, alphanumeric}
#'   \item{wdwracen}{XXX Event Code, alphanumeric}
#'   \item{wdweventn}{XXX Event Code, alphanumeric}
#'   \item{wdwevent}{WDW Event (1 = yes, 0 = no), numeric}
#'   \item{wdwrace}{WDW Race (1 = yes, 0 = no), numeric}
#'   \item{wdwseason}{WDW Season, alphanumeric}
#'   \item{wdwmaxtemp}{Historic WDW high temperature recorded on that day (in degrees Fahrenheit), numeric}
#'   \item{wdwmintemp}{Historic WDW low temperature recorded on that day (in degrees Fahrenheit), numeric}
#'   \item{wdwmeantemp}{Historic WDW average temperature recorded on that day (in degrees Fahrenheit), numeric}
#'   \item{mkeventn}{Magic Kingdom Event Code, alphanumeric}
#'   \item{mkevent}{Magic Kingdom Event (1 = yes, 0 = no), numeric}
#'   \item{epeventn}{Epcot Event Code, alphanumeric}
#'   \item{epevent}{Epcot Event (1 = yes, 0 = no), numeric}
#'   \item{hseventn}{Hollywood Studios Event Code, alphanumeric}
#'   \item{hsevent}{Hollywood Studios Event (1 = yes, 0 = no), numeric}
#'   \item{akeventn}{Animal Kingdom Event Code, alphanumeric}
#'   \item{akevent}{Animal Kingdom Event (1 = yes, 0 = no), numeric}
#'   \item{holidayj}{Name of Jewish Holiday, alphanumeric}
#'   \item{insession}{Percentage of Schools in Session, character (a percentage such as "67%")}
#'   \item{insession_enrollment}{Percentage of Schools in Session Weighted by Enrollment, character (a percentage such as "67%")}
#'   \item{insession_wdw}{Percentage of Schools in Session WDW markets only, character (a percentage such as "67%")}
#'   \item{insession_dlr}{Percentage of Schools in Session DLR markets only, character (a percentage such as "67%")}
#'   \item{insession_sqrt_wdw}{Percentage of Schools in Session Weighted by Square Root of Distance to WDW, character (a percentage such as "67%")}
#'   \item{insession_sqrt_dlr}{Percentage of Schools in Session Weighted by Square Root of Distance to DLR, character (a percentage such as "67%")}
#'   \item{insession_california}{Percentage of Schools in Session California Only, character (a percentage such as "67%")}
#'   \item{insession_dc}{Percentage of Schools in Session D.C. Only, character (a percentage such as "67%")}
#'   \item{insession_central_fl}{Percentage of Schools in Session Within Central Florida Only, character (a percentage such as "67%")}
#'   \item{insession_drive1_fl}{Percentage of Schools in Session Within Driving Distance to Florida Only, character (a percentage such as "67%")}
#'   \item{insession_drive2_fl}{Percentage of Schools in Session Within Driving Distance to Florida Only, character (a percentage such as "67%")}
#'   \item{insession_drive_ca}{Percentage of Schools in Session Within Driving Distance to California Only, character (a percentage such as "67%")}
#'   \item{insession_florida}{Percentage of Schools in Session Florida Only, character (a percentage such as "67%")}
#'   \item{insession_mardi_gras}{Percentage of Schools in Session Mardi Gras States Only, character (a percentage such as "67%")}
#'   \item{insession_midwest}{Percentage of Schools in Session Midwest Only, character (a percentage such as "67%")}
#'   \item{insession_ny_nj}{Percentage of Schools in Session New York and New Jersey Only, character (a percentage such as "67%")}
#'   \item{insession_ny_nj_pa}{Percentage of Schools in Session New York, New Jersey and Pennsylvania Only, character (a percentage such as "67%")}
#'   \item{insession_new_england}{Percentage of Schools in Session New England Only, character (a percentage such as "67%")}
#'   \item{insession_new_jersey}{Percentage of Schools in Session New Jersey Only, character (a percentage such as "67%")}
#'   \item{insession_nothwest}{Percentage of Schools in Session Northwest Only, character (a percentage such as "67%")}
#'   \item{insession_planes}{Percentage of Schools in Session Planes Only, character (a percentage such as "67%")}
#'   \item{insession_socal}{Percentage of Schools in Session Southern California Only, character (a percentage such as "67%")}
#'   \item{insession_southwest}{Percentage of Schools in Session Southwest Only, character (a percentage such as "67%")}
#'   \item{mkemhmorn}{Magic Kingdom Extra Magic Hour Morning (1 = yes, 0 = no), numeric}
#'   \item{mkemhmyest}{Magic Kingdom Extra Magic Hour Morning Yesterday (1 = yes, 0 = no), numeric}
#'   \item{mkemhmtom}{Magic Kingdom Extra Magic Hour Morning Tomorrow (1 = yes, 0 = no), numeric}
#'   \item{mkemheve}{Magic Kingdom Extra Magic Hour Evening (1 = yes, 0 = no), numeric}
#'   \item{mkhoursemh}{Total Opening Hours including EMH for Magic Kingdom, numeric}
#'   \item{mkhoursemhyest}{Yesterday\'s Total Opening Hours including EMH for Magic Kingdom, numeric}
#'   \item{mkhoursemhtom}{Tomorrow\'s Total Opening Hours including EMH for Magic Kingdom, numeric}
#'   \item{mkemheyest}{Magic Kingdom Extra Magic Hour Evening Yesterday (1 = yes, 0 = no), numeric}
#'   \item{mkemhetom}{Magic Kingdom Extra Magic Hour Evening Tomorrow (1 = yes, 0 = no), numeric}
#'   \item{epemhmorn}{Epcot Extra Magic Hour Morning (1 = yes, 0 = no), numeric}
#'   \item{epemhmyest}{Epcot Extra Magic Hour Morning Yesterday (1 = yes, 0 = no), numeric}
#'   \item{epemhmtom}{Epcot Extra Magic Hour Morning Tomorrow (1 = yes, 0 = no), numeric}
#'   \item{epemheve}{Epcot Extra Magic Hour Evening (1 = yes, 0 = no), numeric}
#'   \item{epemheyest}{Epcot Extra Magic Hour Evening Yesterday (1 = yes, 0 = no), numeric}
#'   \item{epemhetom}{Epcot Extra Magic Hour Evening Tomorrow (1 = yes, 0 = no), numeric}
#'   \item{ephoursemh}{Total Opening Hours including EMH for Epcot, numeric}
#'   \item{ephoursemhyest}{Yesterday\'s Total Opening Hours including EMH for Epcot, numeric}
#'   \item{ephoursemhtom}{Tomorrow\'s Total Opening Hours including EMH for Epcot, numeric}
#'   \item{hsemhmorn}{Hollywood Studios Extra Magic Hour Morning (1 = yes, 0 = no), numeric}
#'   \item{hsemhmyest}{Hollywood Studios Extra Magic Hour Morning Yesterday (1 = yes, 0 = no), numeric}
#'   \item{hsemhmtom}{Hollywood Studios Extra Magic Hour Morning Tomorrow (1 = yes, 0 = no), numeric}
#'   \item{hsemheve}{Hollywood Studios Extra Magic Hour Evening (1 = yes, 0 = no), numeric}
#'   \item{hsemheyest}{Hollywood Studios Extra Magic Hour Evening Yesterday (1 = yes, 0 = no), numeric}
#'   \item{hsemhetom}{Hollywood Studios Extra Magic Hour Evening Tomorrow (1 = yes, 0 = no), numeric}
#'   \item{hshoursemh}{Total Opening Hours including EMH for Hollywood Studios, numeric}
#'   \item{hshoursemhyest}{Yesterday\'s Total Opening Hours including EMH for Hollywood Studios, numeric}
#'   \item{hshoursemhtom}{Tomorrow\'s Total Opening Hours including EMH for Hollywood Studios, numeric}
#'   \item{akemhmorn}{Animal Kingdom Extra Animal Hour Morning (1 = yes, 0 = no), numeric}
#'   \item{akemhmyest}{Animal Kingdom Extra Animal Hour Morning Yesterday (1 = yes, 0 = no), numeric}
#'   \item{akemhmtom}{Animal Kingdom Extra Animal Hour Morning Tomorrow (1 = yes, 0 = no), numeric}
#'   \item{akemheve}{Animal Kingdom Extra Animal Hour Evening (1 = yes, 0 = no), numeric}
#'   \item{akemheyest}{Animal Kingdom Extra Animal Hour Evening Yesterday (1 = yes, 0 = no), numeric}
#'   \item{akemhetom}{Animal Kingdom Extra Animal Hour Evening Tomorrow (1 = yes, 0 = no), numeric}
#'   \item{akhoursemh}{Total Opening Hours including EMH for Animal Kingdom, numeric}
#'   \item{akhoursemhyest}{Yesterday\'s Total Opening Hours including EMH for Animal Kingdom, numeric}
#'   \item{akhoursemhtom}{Tomorrow\'s Total Opening Hours including EMH for Animal Kingdom, numeric}
#'   \item{mkopen}{Opening Hour for Magic Kingdom, HH:MM}
#'   \item{mkclose}{Closing Hour for Magic Kingdom, HH:MM}
#'   \item{mkhours}{Total Opening Hours for Magic Kingdom, numeric}
#'   \item{mkemhopen}{Magic Kingdom Extra Magic Hour Opening Time, HH:MM}
#'   \item{mkemhclose}{Magic Kingdom Extra Magic Hour Closing Time, HH:MM}
#'   \item{mkopenyest}{Yesterday\'s Opening Hour for Magic Kingdom, HH:MM}
#'   \item{mkcloseyest}{Yesterday\'s Closing Hour for Magic Kingdom, HH:MM}
#'   \item{mkhoursyest}{Yesterday\'s Total Opening Hours for Magic Kingdom, numeric}
#'   \item{mkopentom}{Tomorrow\'s Opening Hour for Magic Kingdom, HH:MM}
#'   \item{mkclosetom}{Tomorrow\'s Closing Hour for Magic Kingdom, HH:MM}
#'   \item{mkhourstom}{Tomorrow\'s Total Opening Hours for Magic Kingdom, numeric}
#'   \item{epopen}{Opening Hour for Epcot, HH:MM}
#'   \item{epclose}{Closing Hour for Epcot, HH:MM}
#'   \item{ephours}{Total Opening Hours for Epcot, numeric}
#'   \item{epemhopen}{Epcot Extra Magic Hour Opening Time, HH:MM}
#'   \item{epemhclose}{Epcot Extra Magic Hour Closing Time, HH:MM}
#'   \item{epopenyest}{Yesterday\'s Opening Hour for Epcot, HH:MM}
#'   \item{epcloseyest}{Yesterday\'s Closing Hour for Epcot, HH:MM}
#'   \item{ephoursyest}{Yesterday\'s Total Opening Hours for Epcot, numeric}
#'   \item{epopentom}{Tomorrow\'s Opening Hour for Epcot, HH:MM}
#'   \item{epclosetom}{Tomorrow\'s Closing Hour for Epcot, HH:MM}
#'   \item{ephourstom}{Tomorrow\'s Total Opening Hours for Epcot, numeric}
#'   \item{hsopen}{Opening Hour for Disney Hollywood Studios, HH:MM}
#'   \item{hsclose}{Closing Hour for Disney Hollywood Studios, HH:MM}
#'   \item{hshours}{Total Opening Hours for Disney Hollywood Studios, numeric}
#'   \item{hsemhopen}{Hollywood Studios Extra Magic Hour Opening Time, HH:MM}
#'   \item{hsemhclose}{Hollywood Studios Extra Magic Hour Closing Time, HH:MM}
#'   \item{hsopenyest}{Yesterday\'s Opening Hour for Hollywood Studios, HH:MM}
#'   \item{hscloseyest}{Yesterday\'s Closing Hour for Hollywood Studios, HH:MM}
#'   \item{hshoursyest}{Yesterday\'s Total Opening Hours for Hollywood Studios, numeric}
#'   \item{hsopentom}{Tomorrow\'s Opening Hour for Hollywood Studios, HH:MM}
#'   \item{hsclosetom}{Tomorrow\'s Closing Hour for Hollywood Studios, HH:MM}
#'   \item{hshourstom}{Tomorrow\'s Total Opening Hours for Hollywood Studios, numeric}
#'   \item{akopen}{Opening Hour for Animal Kingdom, HH:MM}
#'   \item{akclose}{Closing Hour for Animal Kingdom, HH:MM}
#'   \item{akhours}{Total Opening Hours for Animal Kingdom, numeric}
#'   \item{akemhopen}{Animal Kingdom Extra Magic Hour Opening Time, HH:MM}
#'   \item{akemhclose}{Animal Kingdom Extra Magic Hour Closing Time, HH:MM}
#'   \item{akopenyest}{Yesterday\'s Opening Hour for Animal Kingdom, HH:MM}
#'   \item{akcloseyest}{Yesterday\'s Closing Hour for Animal Kingdom, HH:MM}
#'   \item{akhoursyest}{Yesterday\'s Total Opening Hours for Animal Kingdom, numeric}
#'   \item{akopentom}{Tomorrow\'s Opening Hour for Animal Kingdom, HH:MM}
#'   \item{akclosetom}{Tomorrow\'s Closing Hour for Animal Kingdom, HH:MM}
#'   \item{akhourstom}{Tomorrow\'s Total Opening Hours for Animal Kingdom, numeric}
#'   \item{weather_wdwhigh}{Normal (long-run average) WDW high temperature for that date (in degrees Fahrenheit), numeric}
#'   \item{weather_wdwlow}{Normal (long-run average) WDW low temperature for that date (in degrees Fahrenheit), numeric}
#'   \item{weather_wdwprecip}{Normal (long-run average) WDW daily precipitation for that date (in inches), numeric}
#'   \item{capacitylost_mk}{Total hourly capacity lost on that park day (due to attraction closures), numeric}
#'   \item{capacitylost_ep}{Total hourly capacity lost on that park day, numeric}
#'   \item{capacitylost_hs}{Total hourly capacity lost on that park day, numeric}
#'   \item{capacitylost_ak}{Total hourly capacity lost on that park day, numeric}
#'   \item{capacitylostwgt_mk}{Total hourly capacity lost on that park day, weighted by attraction popularity, numeric}
#'   \item{capacitylostwgt_ep}{Total hourly capacity lost on that park day, weighted by attraction popularity, numeric}
#'   \item{capacitylostwgt_hs}{Total hourly capacity lost on that park day, weighted by attraction popularity, numeric}
#'   \item{capacitylostwgt_ak}{Total hourly capacity lost on that park day, weighted by attraction popularity, numeric}
#'   \item{mkprdday}{Number of Daytime Parades at Magic Kingdom, numeric}
#'   \item{mkprddt1}{1st Parade Time at Magic Kingdom, HH:MM}
#'   \item{mkprddt2}{2nd Parade Time at Magic Kingdom, HH:MM}
#'   \item{mkprddn}{Magic Kingdom Day Time Parade Name, alphanumeric}
#'   \item{mkprdngt}{Number of Night Time Parades at Magic Kingdom, numeric}
#'   \item{mkprdnt1}{1st Night Parade Time at Magic Kingdom, HH:MM}
#'   \item{mkprdnt2}{2nd Night Parade Time at Magic Kingdom, HH:MM}
#'   \item{mkprdnn}{Magic Kingdom Night Parade Name, alphanumeric}
#'   \item{mkfirewk}{Number of Fireworks Shows at Magic Kingdom, numeric}
#'   \item{mkfiret1}{1st Magic Kingdom Fireworks time, HH:MM}
#'   \item{mkfiret2}{2nd Magic Kingdom Fireworks time, HH:MM}
#'   \item{mkfiren}{Evening Fireworks Name at Magic Kingdom, alphanumeric}
#'   \item{epfirewk}{Number of Fireworks Shows at Epcot, numeric}
#'   \item{epfiret1}{1st Epcot Fireworks time, HH:MM}
#'   \item{epfiret2}{2nd Epcot Fireworks time, HH:MM}
#'   \item{epfiren}{Evening Fireworks Name at Epcot, alphanumeric}
#'   \item{hsprdday}{Number of Daytime Parades at Hollywood Studios, numeric}
#'   \item{hsprddt1}{1st Parade Time at Hollywood Studios (all values missing), logical}
#'   \item{hsprddn}{Hollywood Studios Day Time Parade Name (all values missing), logical}
#'   \item{hsfirewk}{Number of Fireworks Shows at Hollywood Studios, numeric}
#'   \item{hsfiret1}{1st Hollywood Studios Fireworks time, HH:MM}
#'   \item{hsfiret2}{2nd Hollywood Studios Fireworks time, HH:MM}
#'   \item{hsfiren}{Evening Fireworks Name at Hollywood Studios, alphanumeric}
#'   \item{hsshwngt}{Number of Night Time Shows at Hollywood Studios, numeric}
#'   \item{hsshwnt1}{1st Hollywood Studios Night Time Show time, HH:MM}
#'   \item{hsshwnt2}{2nd Hollywood Studios Night Time Show time, HH:MM}
#'   \item{hsshwnn}{Night Time Show Name at Hollywood Studios, alphanumeric}
#'   \item{hsfirewks}{Number of Fireworks Shows at Hollywood Studios, numeric}
#'   \item{akprdday}{Number of Daytime Parades at Animal Kingdom, numeric}
#'   \item{akprddt1}{1st Parade Time at Animal Kingdom (all values missing), logical}
#'   \item{akprddt2}{2nd Parade Time at Animal Kingdom (all values missing), logical}
#'   \item{akprddn}{Animal Kingdom Day Time Parade Name (all values missing), logical}
#'   \item{akfiren}{Fireworks Name at Animal Kingdom (all values missing), logical}
#'   \item{akshwngt}{Number of Night Time Shows at Animal Kingdom, numeric}
#'   \item{akshwnt1}{1st Animal Kingdom Night Time Show time, HH:MM}
#'   \item{akshwnt2}{2nd Animal Kingdom Night Time Show time, HH:MM}
#'   \item{akshwnn}{Night Time Show Name at Animal Kingdom, alphanumeric}
#'}
#' @section Variable labels:
#' Each column has a `label` attribute. ggplot2 uses these labels as default
#' axis and legend titles, and gt uses them as default column labels. See
#' [variable_labels] for instructions on using or removing labels.
#'
#' `r label_table(parks_metadata_raw)`
#'
#' @source `metadata.csv` Disney World Ride Wait Time Datasets, TouringPlans.com, August 2023,
#' \url{https://touringplans.com/walt-disney-world/crowd-calendar#DataSets}, Accessed 28 August 2023
"parks_metadata_raw"
