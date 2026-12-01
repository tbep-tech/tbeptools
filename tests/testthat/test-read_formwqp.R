# minimal inputs mimicking Water Quality Portal results and station metadata
mkres <- function(stations){
  data.frame(
    ActivityStartDate = '2026-01-06',
    ActivityTypeCode = 'Sample-Routine',
    ActivityStartTime.Time = '10:00:00',
    MonitoringLocationIdentifier = paste0('21FLMANA_WQX-', stations),
    CharacteristicName = 'Escherichia coli',
    ResultMeasureValue = '100',
    ResultMeasure.MeasureUnitCode = 'MPN/100mL',
    ActivityDepthHeightMeasure.MeasureValue = NA_real_,
    ActivityDepthHeightMeasure.MeasureUnitCode = NA_character_
  )
}

mksta <- function(stations){
  data.frame(
    MonitoringLocationIdentifier = paste0('21FLMANA_WQX-', stations),
    LatitudeMeasure = 27.4,
    LongitudeMeasure = -82.5,
    HorizontalCoordinateReferenceSystemDatumName = 'NAD83',
    MonitoringLocationTypeName = 'River/Stream'
  )
}

test_that("read_formwqp assigns areas to recognized Manatee County FIB stations", {

  stations <- c('BR1', 'YCC1', 'YGC1')
  result <- read_formwqp(mkres(stations), mksta(stations), '21FLMANA_WQX', type = 'fib')

  expect_false(any(is.na(result$area)))
  expect_equal(result$area[result$manco_station == 'YGC1'], 'Manatee River')

})

test_that("read_formwqp error lists unrecognized Manatee County FIB stations", {

  stations <- c('BR1', 'ZZZ2', 'ZZZ1')
  expect_error(
    read_formwqp(mkres(stations), mksta(stations), '21FLMANA_WQX', type = 'fib'),
    'Missing area information for FIB stations: ZZZ1, ZZZ2',
    fixed = TRUE
  )

})
