Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733261;
	b=uKyy3tyCYm676DUXKkrizESNTYYGuHPndgik3YJcQMgzjTOQCeracgLhDN4s70Cy3SqY
	 heRcbkfsf9azQJ738cMQdUn7YTDal/zURmptzwdD9VsX5Zles7uyySky9oHVci217Dxvz
	 TxYr+x8H2kewtTwfgCGKOwmK1+oW7DBcAr8ZP6S2ndJTL0/kcjHQColV1qvmKKzD1Fnq4
	 9OvoaNEEqzPynMLNqrpkmEvm3WkEJbQ7wcWkF3vNz1f+0Y2L52xVnJYvUGwUbTzU06Vo3
	 F4gbOklvDKmDTMdxglAOiMJLEuzUIJnqfE+EBYVDSjDNcSpsDzLZc8Pe1JzJxKFd6Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733261;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=s/Nvof1qe0BFh5T1z2537wC5FfUlboipZmAGgc6ABAI=;
	b=thh3s0w7sosCAecmC2j02kErKOT03XBpWKsTIncw+24rLYSArKn/RugGtXjsDQ6HoIbY
	 PaG5se5A3ZSYx/V7CCmfYZVJevUyU5JyYB04PWgDgtirgkFBbF5gR2I1B2vLB1Ae/1VT2
	 YU1pvzFygsGuBwcWom+D7ymcxkyxx099H9GyoWWk/+RCZ/NR3VkXUnyMSOag7tL5eu6xB
	 113dtckluOotGtI5v30njcepUx3ZFNpgGpaKPvn9xkXPxAi3s8rnUPVCfwjQzeoNj9ZW+
	 C17oEcTc0oQHQCdFe24fYyonqLWycFflL4qLUEzeWMoEAsNtHdRUtYJLPVX2Q9KCLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP+T0bRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A994606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 12:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP+T0bRY
Received: by smtp.kernel.org (Postfix) with ESMTPS id E286E1F00A06
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 12:34:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733260;
	bh=s/Nvof1qe0BFh5T1z2537wC5FfUlboipZmAGgc6ABAI=;
	h=From:To:Subject:Date;
	b=KP+T0bRY1gkxAISuUgmoiBgNRUuWxBRq3ZokC5OVHvd8hIwY68ueMGoxSqrTYfjDV
	 nvStmd2espfGeelHhCw7Ds75CxTKguUjQf3Qjqz6WITgyTD3DO4zeXUfzAWOEMnnga
	 icC10qzSxJqIvKdpXodsVW+/cyTk5DRRV4zDj2BHXIDwU5/bH0m7LM3YxCXdkrEFyG
	 naZGO5EcLaLi2LEKFPQj5b3s72xwiu74Yow5BD9HzM0jKZyP9Jh5ZHXWTRmcsz3c+F
	 ddBsiDdh5rD3Rlw56F27+y144NU/gvd1LrqZFRS4qn7Wq14cCxNQZVVLArKe10r3pA
	 JLcnDejmmC/CA==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id DFB42240040C; Tue,  8 Dec 2026 12:34:20 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222401] New: btusb: MediaTek MT7925U (0e8d:7925) selects wrong
 bulk OUT endpoint (0x01 instead of 0x02), breaking all ACL TX / SDP / A2DP
Date: Tue, 08 Dec 2026 12:34:20 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: 2960163011@qq.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version
 cf_kernel_version rep_platform op_sys bug_status bug_severity priority
 component assigned_to reporter cf_regression
Message-ID: <bug-222401-62941@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222401

            Bug ID: 222401
           Summary: btusb: MediaTek MT7925U (0e8d:7925) selects wrong bulk
                    OUT endpoint (0x01 instead of 0x02), breaking all ACL
                    TX / SDP / A2DP
           Product: Drivers
           Version: 2.5
    Kernel Version: 7.0.14 (Ubuntu 7.0.0-44-generic)
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Bluetooth
          Assignee: linux-bluetooth@vger.kernel.org
          Reporter: 2960163011@qq.com
        Regression: No

### Summary
On an external USB MediaTek MT7925U Wi-Fi 7 / Bluetooth 5.4 combo adapter
(`0e8d:7925`), `btusb_probe()` binds `data->bulk_tx_ep` to Bulk OUT endpoint
`0x01` instead of `0x02`. Because HCI commands and events (EP 0 / INT IN
`0x81`) still work, scanning, RSSI, ACL link establishment, and SSP pairing
appear to work, but all outgoing ACL packets (L2CAP / SDP / A2DP) are sent =
to
`0x01` and receive zero replies (`RX acl: 0`), causing every profile connec=
tion
and SDP query to time out.

### Environment
- Distribution: Ubuntu 24.04.4 LTS
- Stock kernel tested: `7.0.0-44-generic` (Ubuntu HWE 7.0, upstream base
`7.0.14`, with `usb_find_common_endpoints()` in `btusb_probe`) =E2=80=94 al=
so present
in `6.17.0-14-generic`
- Bluetooth firmware:
`/lib/firmware/mediatek/BT_RAM_CODE_MT7925_1_1_hdr.bin.zst` (Build Time:
`20251210093205`)
- BlueZ: `5.72`
- Hardware: External USB Wi-Fi/BT dongle `0e8d:7925` (`MediaTek Inc.
Wireless_Device`), Wi-Fi handled by `mt7925u` (Interface 3), BT handled by
`btusb` / `btmtk` (Interfaces 0=E2=80=932)

### USB Descriptors (`lsusb -v -d 0e8d:7925`, Interface 0)
Interface 0 exposes **two** Bulk OUT endpoints, with `EP 1 OUT (0x01)` list=
ed
*before* `EP 2 OUT (0x02)`:

    Interface Descriptor:
      bInterfaceNumber        0
      bAlternateSetting       0
      bNumEndpoints           5
      bInterfaceClass       224 Wireless
      bInterfaceSubClass      1 Radio Frequency
      bInterfaceProtocol      1 Bluetooth
      Endpoint Descriptor:
        bEndpointAddress     0x81  EP 1 IN   (Interrupt, 16/64 bytes)
      Endpoint Descriptor:
        bEndpointAddress     0x01  EP 1 OUT  (Bulk, 512/1024 bytes)  <--
grabbed by btusb_probe()
      Endpoint Descriptor:
        bEndpointAddress     0x82  EP 2 IN   (Bulk, 512/1024 bytes)  <-- AC=
L RX
      Endpoint Descriptor:
        bEndpointAddress     0x02  EP 2 OUT  (Bulk, 512/1024 bytes)  <-- ac=
tual
ACL TX, ignored
      Endpoint Descriptor:
        bEndpointAddress     0x8f  EP 15 IN  (Interrupt, 2 bytes)

### Symptoms Before Patch
1. `bluetoothctl scan on`, `hcitool rssi` (`-11`), and `bluetoothctl pair`
succeed at the HCI command/event level (`Connected: yes`).
2. SDP service discovery always hangs for ~40s and fails:
   - `bluetoothd`: `src/device.c:search_cb() <MAC>: error updating services:
Connection timed out (110)`
   - `bluetoothctl connect`: `Failed to connect: org.bluez.Error.Failed
br-connection-timeout`
   - Device has zero cached UUIDs (`Audio Sink` never resolved).
3. `hciconfig -a` shows zero received ACL packets despite outgoing ACL
attempts:
   `RX bytes:3821 acl:0 sco:0 events:323 errors:0`
   `TX bytes:46831 acl:4 sco:0 commands:285 errors:0`

### Root Cause
Both the manual endpoint loop in upstream `v7.0.14` `btusb_probe()` and
`usb_find_common_endpoints()` (commit `5c31aaa05624`, backported in Ubuntu
`7.0.0-44-generic`) unconditionally pick the **first** Bulk OUT endpoint
(`0x01`) for `data->bulk_tx_ep`, ignoring `0x02`. On MT7925U (`0e8d:7925`),=
 ACL
TX must use `EP 2 OUT (0x02)` (matching `EP 2 IN (0x82)`).

### Verification / Workaround Patch
Tested against `v7.0.14` `drivers/bluetooth/btusb.c` built for
`7.0.0-44-generic` by selecting Bulk OUT endpoint `0x02` for `0e8d:7925`:

```diff
--- a/drivers/bluetooth/btusb.c
+++ b/drivers/bluetooth/btusb.c
@@ -4091,6 +4091,28 @@ static int btusb_probe(struct usb_interface *intf,
                }
        }

+       /* MediaTek MT7925U (0e8d:7925) exposes bulk OUT EP 0x01 before
+        * standard ACL bulk OUT EP 0x02; prefer EP 0x02 for ACL TX.
+        */
+       if (id->driver_info & BTUSB_MEDIATEK) {
+               struct usb_device *udev =3D interface_to_usbdev(intf);
+
+               if (le16_to_cpu(udev->descriptor.idVendor) =3D=3D 0x0e8d &&
+                   le16_to_cpu(udev->descriptor.idProduct) =3D=3D 0x7925) {
+                       for (i =3D 0; i <
intf->cur_altsetting->desc.bNumEndpoints; i++) {
+                               ep_desc =3D
&intf->cur_altsetting->endpoint[i].desc;
+                               if (usb_endpoint_is_bulk_out(ep_desc) &&
+                                   ep_desc->bEndpointAddress =3D=3D 0x02) {
+                                       data->bulk_tx_ep =3D ep_desc;
+                                       break;
+                               }
+                       }
+               }
+       }
+
        if (!data->intr_ep || !data->bulk_tx_ep || !data->bulk_rx_ep) {
```

### Results After Patch
- Pairing and SDP service discovery complete in ~1 second with all UUIDs
(`Audio Sink`, `A/V Remote Control`, `Handsfree`) resolved.
- `hciconfig -a` immediately shows bidirectional ACL traffic with zero erro=
rs:
  `RX bytes:7663 acl:72 sco:0 events:518 errors:0`
  `TX bytes:132116 acl:196 sco:0 commands:286 errors:0`
- A2DP audio (`LDAC` and `SBC-XQ`) streams normally via PipeWire/WirePlumbe=
r on
both USB 3.0 (`5000M`) and USB 2.0 (`480M`) ports.

Note: On newer trees using `usb_find_common_endpoints()`, the same quirk or=
 a
MediaTek endpoint-selection check after `usb_find_common_endpoints()` would=
 be
needed (potentially also checking whether other `BTUSB_MEDIATEK` USB varian=
ts
expose `EP 1 OUT` before `EP 2 OUT`).

--=20
You are receiving this mail because:
You are the assignee for the bug.=
