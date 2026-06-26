<App>
  <Include src="./functions.rsx" />
  <UrlFragments
    id="$urlFragments"
    value={{
      ordered: [
        { startdate: "{{ dateRange.value.start }}" },
        { enddate: "{{ dateRange.value.end }}" },
      ],
    }}
  />
  <Frame
    id="$main"
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    sticky={null}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Spacer id="spacer1" marginType="normal" />
    <Text
      id="text1"
      marginType="normal"
      value="## Sezzle Payment"
      verticalAlign="center"
    />
    <Spacer id="spacer2" marginType="normal" />
    <Include src="./src/container1.rsx" />
    <Button
      id="button1"
      loading="{{ settlement_report.isFetching }}"
      text="Download"
    >
      <Event
        id="e5556757"
        event="click"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="settlement_report"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Frame>
</App>
