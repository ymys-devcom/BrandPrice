<App>
  <Include src="./functions.rsx" />
  <AppStyles id="$appStyles" css={include("./lib/$appStyles.css", "string")} />
  <UrlFragments
    id="$urlFragments"
    value={{
      ordered: [
        { searchTerm: "{{quickSearch.value}}" },
        {
          filters:
            "{{ sharedFilters.value ? btoa(JSON.stringify(sharedFilters.value)) : null}}",
        },
        { dateFrom: "{{ dateRange.value.start}}" },
        { dateTo: "{{ dateRange.value.end}}" },
      ],
    }}
  />
  <Include src="./src/modalTasks.rsx" />
  <Frame
    id="$main"
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    paddingType="normal"
    sticky={false}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Spacer id="spacer1" />
    <Text
      id="containerTitle6"
      _disclosedFields={{ array: ["color"] }}
      marginType="normal"
      style={{ ordered: [{ color: "rgba(0, 0, 0, 1)" }] }}
      value="### Prices for all Brands"
      verticalAlign="center"
    />
    <Spacer id="spacer2" />
    <Container
      id="container5"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      padding="12px"
      showBody={true}
      showHeader={true}
    >
      <Header>
        <Text
          id="containerTitle5"
          value="#### PY and Sage input"
          verticalAlign="center"
        />
      </Header>
      <View id="5198b" viewKey="View 1">
        <RadioGroup
          id="radioGroup1"
          hideLabel={true}
          itemMode="static"
          labelPosition="top"
          value="{{ self.values[0] }}"
        >
          <Option id="0bb50" label="PY-Number" value="Option1" />
          <Option id="2c385" label="SAGE Code" value="Option2" />
        </RadioGroup>
        <TextArea
          id="textArea4"
          autoResize={true}
          hideLabel={true}
          labelPosition="top"
          maxLines="8"
          minLines={2}
          placeholder="Enter PY-Number(s) or SAGE Code(s)"
        />
        <Button id="button6" text="Get Prices">
          <Event
            id="7b77193d"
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
            pluginId="PY_SAGE"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
      </View>
    </Container>
    <Spacer id="spacer3" />
    <TextInput
      id="quickSearch"
      _defaultValue=""
      _disclosedFields={{ array: ["iconBefore"] }}
      iconBefore="bold/interface-search"
      label=""
      labelPosition="top"
      marginType="normal"
      placeholder="Search"
    />
    <Spacer id="spacer4" />
    <Table
      id="table1"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ PY_SAGE_Brand_Price.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      heightType="auto"
      overflowType="pagination"
      primaryKeyColumnId="0485b"
      rowHeight="large"
      searchTerm="{{ quickSearch.value }}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      templatePageSize="20"
    >
      <Column
        id="0485b"
        alignment="left"
        editable={false}
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="pyN"
        label="PY-Number"
        placeholder="Enter value"
        position="center"
        size={106.421875}
        summaryAggregationMode="none"
      >
        <Event
          id="a9c1f809"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'var pyNum = table1.selectedRow.pyN;\n\nvar baseURL = "https://uatpyr-db01.pyrworkshop.com/kruto/nua.php?brand=0&id=";\n\nvar fullURL = baseURL + pyNum;\n\nutils.openUrl(fullURL, { newTab: true });',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="600f2"
        alignment="left"
        editable="false"
        format="image"
        formatOptions={{
          showUnderline: "hover",
          underlineStyle: "solid",
          widthType: "fit",
        }}
        groupAggregationMode="none"
        key="SmallImage"
        label="Image"
        placeholder="Enter value"
        position="center"
        size={66.359375}
        summaryAggregationMode="none"
        valueOverride={
          '{{ \n  "https://pyramydair.com/images/" + (currentSourceRow.SmallImage != null && !currentSourceRow.SmallImage.startsWith("thumbnails/") ? "thumbnails/" : "") +\n  (currentSourceRow.SmallImage || "")\n//    .replace(/^.*?(PY-[AP]?-)/, "$1")  // keep clean PY format if needed\n}}\n'
        }
      >
        <Event
          id="30f6dc3f"
          event="clickCell"
          method="trigger"
          params={{ ordered: [] }}
          pluginId="SAGE_Brand_Price"
          type="datasource"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="df78a"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="Reference"
        label="SAGE Code"
        placeholder="Enter value"
        position="center"
        size={143.15625}
      />
      <Column
        id="4e126"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        groupAggregationMode="sum"
        key="Price"
        label="PYR MSRP"
        placeholder="Enter value"
        position="center"
        size={82.5625}
        summaryAggregationMode="none"
      />
      <Column
        id="bb395"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        groupAggregationMode="sum"
        key="DiscountPrice"
        label="PYR Price"
        placeholder="Enter value"
        position="center"
        size={97.546875}
        summaryAggregationMode="none"
      />
      <Column
        id="45883"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        groupAggregationMode="sum"
        key="DealerPrice"
        label="AV Price"
        placeholder="Enter value"
        position="center"
        size={84.28125}
        summaryAggregationMode="none"
      />
      <Column
        id="39364"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        groupAggregationMode="sum"
        key="agdMSRP"
        label="AGD MSRP"
        placeholder="Enter value"
        position="center"
        size={94.65625}
        summaryAggregationMode="none"
      />
      <Column
        id="dcfdf"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        groupAggregationMode="sum"
        key="agdPrice"
        label="AGD Price"
        placeholder="Enter value"
        position="center"
        size={82.484375}
        summaryAggregationMode="none"
      />
      <Column
        id="0654f"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="Name"
        label="Description"
        placeholder="Enter value"
        position="center"
        size={477.65625}
      />
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="3c"
        icon="bold/interface-download-button-2"
        label="Download"
        type="custom"
      >
        <Event
          id="7496d0fb"
          event="clickToolbar"
          method="exportData"
          params={{
            ordered: [{ options: { ordered: [{ fileType: "csv" }] } }],
          }}
          pluginId="table1"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <ToolbarButton
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="5fef4950"
          event="clickToolbar"
          method="refresh"
          pluginId="table1"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
    </Table>
  </Frame>
</App>
