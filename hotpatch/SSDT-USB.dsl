// USB Ports Injector for Lenovo ThinkPad X1 Carbon Gen 3.

//DefinitionBlock ("", "SSDT", 2, "X1CG3", "_USB", 0)
//{
    Device(UIAC)
    {
        Name(_HID, "UIA00000")

        Name(RMCF, Package()
        {
            // XHCI (8086_9cb1)
            "XHCI", Package()
            {
                "port-count", Buffer() { 0x0F, 0x00, 0x00, 0x00 },
                "ports", Package()
                {
                      "HSP0", Package()
                      {
                          "name", Buffer() { "HSP0" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x01, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "USB 2.0 Device - POWER" },
                      },
                      "HSP1", Package()
                      {
                          "name", Buffer() { "HSP1" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x02, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "USB 2.0 Device" },
                      },
                      "HSP2", Package()
                      {
                          "name", Buffer() { "HSP2" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x03, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "USB 2.0 Device - ThinkPad Dock" },
                      },
                      "HSP3", Package()
                      {
                          "name", Buffer() { "HSP3" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x04, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "4G The Network Card" },
                      },
                      "HSP4", Package()
                      {
                          "name", Buffer() { "HSP4" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x05, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "Touch Screen" },
                      },
                      "HSP5", Package()
                      {
                          "name", Buffer() { "HSP5" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x06, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "Fingerprint Reader" },
                      },
                      "HSP6", Package()
                      {
                          "name", Buffer() { "HSP6" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x07, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "Bluetooth" },
                      },
                      "HSP7", Package()
                      {
                          "name", Buffer() { "HSP7" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x08, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "Integrated Camera" },
                      },
                      "SSP0", Package()
                      {
                          "name", Buffer() { "SSP0" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x0C, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "USB 3.0 Device - POWER" },
                      },
                      "SSP1", Package()
                      {
                          "name", Buffer() { "SSP1" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x0D, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "USB 3.0 Device" },
                      },
                      "SSP2", Package()
                      {
                          "name", Buffer() { "SSP2" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x0E, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "USB 3.0 Device - ThinkPad Dock" },
                      },
                      "SSP3", Package()
                      {
                          "name", Buffer() { "SSP3" },
                          "UsbConnector", 2,
                          "port", Buffer() { 0x0F, 0x00, 0x00, 0x00 },
                          "Comment", Buffer() { "Smart Card" },
                      },
                },
            },
            // XHC (8086_9cb1)
            "XHC", Package()
            {
                "port-count", Buffer() { 0x0E, 0x00, 0x00, 0x00 },
                "ports", Package()
                {
                      "HS01", Package()
                      {
                          "name", Buffer() { "HS01" },
                          "UsbConnector", 0,
                          "port", Buffer() { 0x01, 0x00, 0x00, 0x00 },
                      },
                      "HS02", Package()
                      {
                          "name", Buffer() { "HS02" },
                          "UsbConnector", 0,
                          "port", Buffer() { 0x02, 0x00, 0x00, 0x00 },
                      },
                      "HS07", Package()
                      {
                          "name", Buffer() { "HS07" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x07, 0x00, 0x00, 0x00 },
                      },
                      "HS08", Package()
                      {
                          "name", Buffer() { "HS08" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x08, 0x00, 0x00, 0x00 },
                      },
                      "HSP2", Package()
                      {
                          "name", Buffer() { "HSP2" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x03, 0x00, 0x00, 0x00 },
                      },
                      "SS01", Package()
                      {
                          "name", Buffer() { "SS01" },
                          "UsbConnector", 0,
                          "port", Buffer() { 0x0C, 0x00, 0x00, 0x00 },
                      },
                      "SS02", Package()
                      {
                          "name", Buffer() { "SS02" },
                          "UsbConnector", 0,
                          "port", Buffer() { 0x0D, 0x00, 0x00, 0x00 },
                      },
                      "SSP2", Package()
                      {
                          "name", Buffer() { "SSP2" },
                          "UsbConnector", 255,
                          "port", Buffer() { 0x0E, 0x00, 0x00, 0x00 },
                      },
                },
            },
        })
    }
    
    External(_SB.PCI0.XHC, DeviceObj)
    // In DSDT, native ESEL is renamed ESEX
    // As a result, calls to it land here.
    Method(_SB.PCI0.XHC.ESEL)
    {
        // do nothing
    }
//}
//EOF