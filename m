Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388371;
	b=rVy7EIuzRSOoSH0k6KJMxl46FAnQO0hGhR+bhXQHRaGCfeKbX8vKpbcAt/gqMCFWyN/v
	 Mp/qG/oqC8TTLUmU5TwxgjTIL8QUQY2LJTeaeqArNV438VSd8jB1o9Wulr8TWSAa5BpB0
	 b7OqfcQdFy7/dAzsXJxT8hcO8LAuHwLp/5kcN/AnXlEwYk43x920XiTUd8XLyrVzszCJ5
	 UvibtQ1obdkNI3QG7bvZ/lgRNub7CNsLiaF0jx/Qps2iZZeH7pGDV8gyWuxnLFdkjBDiC
	 LUPkGEgFxXOjvsnaucaaHZ/stmwZ4RSBim2Vic+o986m0FaWahpTZHFgce+jO9hUGDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388371;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=GViqg08yslkWhonhrspOYUcQdxo+g9JyciGVoxdfHU0=;
	b=js1Tsy8UO5zegpgZ1vNB+D9m+VDNPWjfm+05MQAd/7AEoTFnF7+e2jPLvR6SVG5OMDVM
	 zsKwNqGYan/4KVkgTwyqZ+260wkqLvNdKZIwJL4TQxBddzGtzIPzMf7PZiG16uLwIzKZm
	 bxH5xsVGqdpNyIPg5/SBMFczIl38Yf1TA5VaJQn1xoRfK8Y/Ze1R4BqFu+wj0mUA1NXqD
	 HYqDnjEpkd68ZumWh/Oo8tfgykXsPF0ouiKDJlz81VD/TZ0Q8sSEDWDb+4RHlzSegYNz6
	 1tv9R2KONSeHBAiGaclD7COa+UTu0rLXNRUW1o8sSp1JjWleAD/A16ZKpmxTdX1w2nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n76Ynhc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8FF606A32C
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 12:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n76Ynhc+
Received: by smtp.kernel.org (Postfix) with ESMTPS id 012F61F00931
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 12:46:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388371;
	bh=GViqg08yslkWhonhrspOYUcQdxo+g9JyciGVoxdfHU0=;
	h=From:To:Subject:Date;
	b=n76Ynhc+EC4CEMuYpvJp2cJBBFSUNGYrRGeDWt+jXsfMqJlTlP4+X7aOYNy7FRujy
	 rIfuLQzfGzMy656w8NqbzTJLWOPAZG0nGlGzWBldqU7mnmUXPokhwXDZ5EYDxPNz1k
	 vo1+IRMz1V/mX1tB7fm9/f+NoQbHNYtKOvpPhwnFQbczQfeAFXuNuozCiffFMSIr24
	 Quf/ErnM0j+9ul78I246ws5hbwgYHgprnNLcLPui7gB2zaJdp7W5boz4Gpb9sn5HXE
	 m3UgbSznlCnCxa/Rh6YbfNa0DkKcOs2Hz2qYWLVZjLiYoWB5N16eGh0jzUN9s83TVX
	 wYVJoi/4viMHQ==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id EBE47240040C; Fri,  4 Dec 2026 12:46:10 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-bluetooth@vger.kernel.org
Subject: [Bug 222383] New: Bluetooth: btrtl: RTL8852AU (0bda:385a)
 disconnects HFP headset after 30s with LMP Response Timeout (0x22)
Date: Fri, 04 Dec 2026 12:46:10 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: Bluetooth
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: tunamert@mail.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-bluetooth@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression attachments.created
Message-ID: <bug-222383-62941@https.bugzilla.kernel.org/>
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

https://bugzilla.kernel.org/show_bug.cgi?id=3D222383

            Bug ID: 222383
           Summary: Bluetooth: btrtl: RTL8852AU (0bda:385a) disconnects
                    HFP headset after 30s with LMP Response Timeout (0x22)
           Product: Drivers
           Version: 2.5
          Hardware: Intel
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: Bluetooth
          Assignee: linux-bluetooth@vger.kernel.org
          Reporter: tunamert@mail.com
        Regression: No

Created attachment 311668
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311668&action=3Dedit
btmon btsnoop capture showing 0x22 LMP Response Timeout 30s after HFP SLC on
RTL8852AU (0bda:385a)

SUMMARY:

When connecting an Anker Soundcore Life Q30 Bluetooth headset to the built-=
in
Realtek RTL8852AU (0bda:385a) Bluetooth controller with HFP (0000111f) enab=
led,
the connection drops exactly 30.00 seconds after the HFP Service-Level
Connection finishes, reporting:

HCI Event: Disconnect Complete (0x05) - Reason: LMP Response Timeout / LL
Response Timeout (0x22)

Swapping to a TP-Link UB500 USB Bluetooth adapter (2357:0604, RTL8761B) on =
the
exact same system, kernel, BlueZ, and PipeWire stack completely resolves the
issue, isolating the fault to the Realtek RTL8852AU (0bda:385a)
controller/firmware.


HARDWARE & SOFTWARE DETAILS:

- Distro / Kernel: CachyOS, Linux 7.3.7-2-cachyos (x86_64)

- Built-in Bluetooth Controller (Affected): Realtek Semiconductor Corp.
Bluetooth Radio [0bda:385a] (RTL8852AE / RTL8852AU combo card, PCI [10ec:a8=
5a],
HP Subsystem [103c:88e2])

- Controller LMP / Firmware Info (from dmesg):
  Bluetooth: hci0: RTL: examining hci_ver=3D0b hci_rev=3D000a lmp_ver=3D0b
lmp_subver=3D8852
  Bluetooth: hci0: RTL: rom_version status=3D0 version=3D1
  Bluetooth: hci0: RTL: loading rtl_bt/rtl8852au_fw.bin
  Bluetooth: hci0: RTL: loading rtl_bt/rtl8852au_config.bin
  Bluetooth: hci0: RTL: cfg_sz 6, total sz 63299
  Bluetooth: hci0: RTL: fw version 0x244f91b6

- Comparison USB Adapter (Working): TP-Link UB500 [2357:0604]

- Headset: Anker Soundcore Life Q30 (98:47:44:AE:B0:5A)


STEPS TO REPRODUCE:

1. Connect Anker Soundcore Life Q30 to the built-in 0bda:385a adapter with =
HFP
enabled.

2. Leave the headset idle or play A2DP audio (Wi-Fi off).

3. Approximately 30 seconds after HFP SLC completes (AT+IPHONEACCEV), the l=
ink
drops with Reason 0x22.


PACKET TRACE ANALYSIS (btmon):

- Host opens RFCOMM channel (SABM) and completes HFP SLC (AT+BRSF, CIND, CM=
ER,
CLIP, XAPL, BIA, volume setup, AT+IPHONEACCEV).

- ~115 ms after HFP SLC finishes, a 30-second LMP timer begins with no HCI
command sent by the Linux host (no Setup Synchronous Connection / eSCO, no
Switch Role, no Set Connection Encryption, and no Mode: Sniff).

- Exactly 30.00 seconds later, the controller emits Disconnect Complete (0x=
05)
with Reason: LMP Response Timeout / LL Response Timeout (0x22).

- Raw btmon .btsnoop capture is attached.


RULED-OUT VARIABLES & ISOLATION TESTS:

- Controller swap: Testing the same Soundcore Q30 on a TP-Link UB500
(2357:0604) on the same machine works indefinitely with both A2DP and HFP m=
ic
active.

- Profile isolation: Disabling HFP on 0bda:385a (DisableProfile =3D hfp /
A2DP-only) completely prevents the disconnect.

- Link policy / Sniff / eSCO: Disabled Sniff Mode via
HCI_Write_Default_Link_Policy_Settings (0x0001); btmon confirmed zero Mode:
Sniff events and zero eSCO setup commands, yet the 30.00s 0x22 timeout still
occurred.

- Userspace stacks tested: BlueZ 5.88-1.1, 5.86-6, and 5.82-1; PipeWire nat=
ive
HFP and oFono + phonesim; disabled battery and avrcp plugins; disabled btusb
autosuspend and rtw89 ASPM/PS; disabled Q30 Dual Connections (Multipoint) a=
nd
cleared pairing memory.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
