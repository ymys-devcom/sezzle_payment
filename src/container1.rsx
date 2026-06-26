<Container
  id="container1"
  _direction="vertical"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  padding="12px"
  showBody={true}
  showHeader="false"
>
  <Header>
    <Text
      id="containerTitle1"
      value="#### Download file"
      verticalAlign="center"
    />
  </Header>
  <View id="51a1e" viewKey="View 1">
    <RadioGroup
      id="radioGroup1"
      groupLayout="wrap"
      itemMode="static"
      label="Brand"
      labelPosition="top"
      value="{{ null /*self.values[0]*/ }}"
    >
      <Option id="61cad" label="PYR" value="0" />
      <Option id="680f5" label="AGD" value="2" />
    </RadioGroup>
    <Text
      id="text2"
      value="Please set brand and a date range to download a Sezzle Payment file with payment details."
      verticalAlign="center"
    />
    <Spacer id="spacer3" />
    <DateRange
      id="dateRange"
      dateFormat="MMM d, yyyy"
      endPlaceholder="End date"
      iconBefore="bold/interface-calendar-remove"
      label="Report Date Range"
      labelWidth="150"
      labelWidthUnit="px"
      startPlaceholder="Start date"
      textBetween="-"
      value={{
        ordered: [
          {
            start:
              "{{ sharedFrom.value ?? new Date(moment().subtract(1,'months').startOf('month')) }}",
          },
          {
            end: "{{ sharedTo.value ??  new Date(moment().subtract(1,'months').endOf('month')) }}",
          },
        ],
      }}
    />
  </View>
</Container>
