Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967567;
	b=fZD1yRnDj/0ylm3yeA6ly2V60Ka7LMqqAxor8XYr6NuvS0z0NfZZME+ptkVqgPyhZOWv
	 komV2QIE05NM7Fs2QtExTrvzwGZ2V4S7Ey8ZSYIw+4ilI0guSoOoAAlSQk4cUBc3RaYVH
	 wAf8ibDkr2rLhP4Lst9GWXdUvmUiju/uHNQI68hQ7wI7+4f3XYa7zU7xjmucFQ4Wjd4UR
	 bqb6hsciTr8lQDYK5QrkOynXrKznuoWlvjJgupVBpKnzd76uK7ja0B3RrmIBw5PDCVb03
	 tzu6/TYMBwkjFGyUdDkWBbgOQY8FZ1fibYf+38qcqppsTMtxVLDjxgHZxtHx/iDniRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967567;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xC+/4NgDUR5pI7bZGgWBh83vpHsjbD/YE06aBbUeHG4=;
	b=xpWlXNhrDxtaVvo+podO06I3ZvaYhPO44MZPmwpEwVVDsPNqMmSsNlo9H8p4M0jUN1gA
	 HBGZjwq1/GDMxGTCQhviFzk2NmguMavQdQxegvOI5EsgM98NgzAJ/RC3hIF90Gi5+rYns
	 dO4FcAgYLtP6NEcRJhcwZ1eYGjgJVl7KmqnVM8BgTiYIlrD2lnVU1pkKZzetRdLrFk40Q
	 Jzh8t+UgSFzusInavCYeANHi77MKo8flqvu9I7oFbsj4Mi6L+l4CnzxRZnarcmb0Wg/in
	 kqlS1EntfEDn3jTwb7kdQr2b7Jw5ejlt1WwgSd3oxKtMgPoftiMDu6wBXhzsZ2upGGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=3fyzxezhe5dvjlm4g45h7mlage.protonmail2 header.b=YWFEPvQO;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA84606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 05:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA84606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=3fyzxezhe5dvjlm4g45h7mlage.protonmail2 header.b=YWFEPvQO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=3fyzxezhe5dvjlm4g45h7mlage.protonmail2; t=1796967563;
	x=1797226763; bh=xC+/4NgDUR5pI7bZGgWBh83vpHsjbD/YE06aBbUeHG4=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=YWFEPvQOPV7s2YYzVfmTHZyQnB5EYZ880tn5mxiomwHjScaUsBEO3MR6t3BFzL0Nz
	 IxU5cOATO8pGrwz+RE89JbRutat7gCAZfXj7rVF2C6qgW+vJwirIu5aIwFT7N3W0MD
	 nF9DvoJpAJ6H9SwiLERatBpuLF6vW+P9GGuFU4Qorip8zdPv8xGKf1P+W9RMpweDoU
	 L8/ET3deqQyZaR0ZyIG4XSU4Qdt9wFDKfuISXzsK2q37IPkEglzm8uZCnDgmxiwCc/
	 sWAn/AfqFcaQ3DiRAnMoCGGaWqwH/JzKLJYu9rp8Ix4qGXrnuuhtPq95062dvCdwKH
	 PjL9U1pRVf7Dw==
Date: Fri, 11 Dec 2026 05:39:16 +0000
To: Sean Wang <sean.wang@kernel.org>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Chris Lu <chris.lu@mediatek.com>, linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-bluetooth@vger.kernel.org
Subject: MT7961 (mt7921u, btmtk): what is the last resort on USB?
Message-ID: <20261211053912.503768-1-hexlabsecurity@proton.me>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 68f63954989ac1e4ebfbc3b3fbf6edb8e0ad4ce4
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Sean,

On 12 Mar 2026 you wrote about my recovery patch: "I do not think we
should add this recovery path without first understanding the actual
failure". You suggested a bug report, and I sent it the same day
("mt7921u unrecoverable chip hang requiring system reboot"). I still
don't have a kernel log of the device leaving the bus. What I have is
a reading of the firmware and of MediaTek's own drivers. The reading
leaves questions that I cannot answer from the code.

The short version
-----------------
AFAICT the WiFi firmware on USB does not restart itself after a fatal
error. It runs the dump, ends in a jump to itself and leaves the reset
to the host. Mainline does reset from the host, and since
161596f033e8 it escalates to a USB reset of the device when EP0 stops
answering. What I cannot find is the step after that: what brings the
chip back when a USB reset does not. On my first adapter only a
replug or a reboot of the host did. That adapter sat behind a USB hub.
I think the reboot worked because the hub cut power to its port.

What I read
-----------
- mt76 and btmtk in wireless-next (59b2054f5e1d).
- MediaTek's gen4-mt79xx WLAN driver and its BT USB driver
  (bt/linux_v2), as Xiaomi published them
  (github.com/MiCode/MTK_kernel_modules, branch bsp-rodin-v-oss,
  commit 26e64cd4c795).
- The firmware. The chip has one CPU for WiFi and one for BT. I read
  both mask ROMs, the WiFi ROM patch build 20260224110909, the WiFi
  RAM code build 20260224110949, and the BT ROM patches
  20240219111427 and 20260224111243. The firmware reading is static.

Marks: [C] what the code shows, [I] my inference, [M] measured on my
adapter, [NM] not measured.

The reset path
--------------
1. In mainline, the host resets the chip after a fatal error.

   [C] mt7921_coredump_work() collects the firmware dump and then
   calls mt792x_reset() (the reset call was added by 0c1ce9884607).
   btmtk does the same when the dump ends, times out or aborts
   (btmtk_coredump_notify() -> btmtk_reset_sync()). The commit message
   of 0b7015132878 says so: "Once we finished the whole process, the
   driver would reset the controller to recover the kind of fatal
   error."

2. The firmware side.

   [C] WiFi: the exception handler in the WiFi ROM patch (0x90DDB8)
   first clears bit 0 of the watchdog MODE register 0x89030030 (at
   0x90DDF4). Then it calls the dump hooks. Then the routine at
   0x90A9A0 sets bit 3 of MODE, sets bit 0 again and ends in a jump to
   itself (0x90A9D2).
   [C] The callback behind the dump hooks, in the WiFi RAM code, calls
   its send routine again for as long as it fails, with no limit
   (0x9183CE-0x9183D6). The send routine fails only when it gets no
   buffer (0x921DE2). To get a buffer, it asks for a page of the packet
   buffer (PSE). The request goes to 0x820C8350. Once the page is
   queued, the send routine does not free it.
   [C] The ROM can call the callback for a dump block through the RAM
   cell [0x02014C38] (0x8037C6-0x8037CA).
   [M] On my running adapter that cell holds 0x009183BA, the entry of
   the callback.
   [I] I expect a page to be freed only when the host reads the dump
   data. So if the host stops reading the dump, the handler may never
   get to 0x90A9A0, and then the watchdog stays off.
   [C] BT: the assert path also ends in a jump to itself, at 0x9015A2
   (the same address in both BT ROM patches). Before the jump, the
   code sets bit 3 and then bit 0 of the BT watchdog MODE register
   0x81026030.
   [M] On a healthy adapter with WiFi up, the WiFi MODE reads 0x9:
   bits 0 and 3.
   [NM] I have not read the BT register on a running adapter.
   [C] mtk_wdt.c in the kernel has the same bit positions:
   WDT_MODE_EN is bit 0 and WDT_MODE_IRQ_EN is bit 3. Its
   WDT_RST_RELOAD is 0x1971, the value this firmware writes to restart
   the count. Its key 0x22 is in bits 31:24. In this register the key
   is in bits 15:8.
   [I] So I take bit 0 to be the enable bit, and bit 3 to select an
   interrupt instead of a reset.
   [C] The WiFi ROM has a routine that uses the watchdog reset
   (0x816636: it clears bit 3, enables the watchdog and waits). It can
   run only from one pin interrupt handler. The ROM installs that
   handler only when the bus type byte [0x020045BD] is 4 (0x802ED6).
   For bus types 2 and 3 the ROM runs the USB init instead (0x802EE6).
   [M] On my adapter the bus type byte reads 3.
   [I] So on USB the WiFi firmware has no watchdog reset of its own.
   I don't claim the same for BT: I haven't measured its watchdog.

3. MediaTek's own USB drivers reset in three steps.

   [C] The watchdog event reaches the host as one byte 0xFF on an
   interrupt endpoint: 0x86 for WiFi (USB_WDT_EP_IN, hal_api.c), 0x8F
   for BT if the device has one (btmtkusb.c: "it's WDT interrupt to
   driver. WDT interrupt is a mechanism to do L0.5 reset"). After a
   firmware assert the WLAN driver leaves the reset to that event
   (gl_rst.c, glResetSelectActionCe(): "If L0.5 is supported, then L0.5
   reset will be triggered automatically by RST_WDT. Otherwise, execute
   L0 reset.").
   [C] For MT7961 on USB the WLAN driver sets fgIsSupportWdtEp and
   fgIsSupportL0p5Reset to TRUE (chips/mt7961/mt7961.c).
   [C] L0.5 is the subsystem reset, by default over EP0 (0x70002600
   for WiFi, 0x70002610 for BT).
   [C] L0 is the reset by pin. On a DT board the pin is
   "wifireset-gpios". The WLAN driver pulls it low for 500 ms
   (reset.c). The BT driver pulls the same pin low for 100 ms
   (btmtk_usb_toggle_rst_pin()) when its subsystem reset fails.

4. What is left of those steps on a USB adapter in a PC.

   [C] mt76 uses only bulk endpoints besides EP0
   (mt76u_set_endpoints()). It never reads endpoint 0x86, so it never
   sees the watchdog byte. It resets, among other cases, after the
   dump event or after a command timeout.
   [M] My adapter has endpoint 0x86 on its WiFi interface (interrupt
   IN, wMaxPacketSize 2). It has no endpoint 0x8F.
   [C] The subsystem reset needs EP0 to answer. When a register access
   over EP0 times out, mt7921u marks the bus as hung and queues a USB
   reset (161596f033e8, e137e5fd245c).
   [C] mt7921u has no reset GPIO. btusb takes an optional "reset"
   GPIO.
   [I] On a USB adapter the host has no line to the chip other than
   USB.
   [C] btusb starts reading the BT endpoints in btusb_open() and stops
   in btusb_close(). The BT core opens hci0 once, when btusb
   registers it. The setup then loads the BT ROM patch, unless the
   chip reports it as loaded. When nothing in user space powers hci0
   on, the BT core closes it 2 s later (HCI_AUTO_OFF_TIMEOUT,
   hci_power_on()). If rfkill blocks BT, the BT core closes it right
   after the setup.
   [I] So on a machine with no bluetoothd the BT CPU runs its ROM
   patch with hci0 down.
   [C] With hci0 down no BT dump arrives, so btmtk_coredump_notify()
   never gets to btmtk_reset_sync(). A command timeout cannot happen
   either: the BT core cancels the command timer when it closes hci0.
   A write to the reset attribute in sysfs does reach
   btmtk_reset_sync(), and hci_cmd_sync_queue() returns -ENETDOWN.
   [M] dpkg shows no bluez on my server since before I plugged in my
   current adapter in July.
   [I] So no bluetoothd powered hci0 on, and it stayed down.
   [M] On 10 Dec 2026 I wrote to the reset attribute of hci0, which
   rfkill had also blocked since 3 Dec. The kernel log said "failed
   to reset (-100)".
   [M] The host can still reset BT by hand while EP0 answers. The
   same day, with btusb unbound, I sent the 0x7961 sequence of
   btmtk_usb_subsys_reset() from user space (usbfs, as vendor requests
   on EP0). After the sequence's 20 ms wait the reset was done
   (0x70002510 read 0x00000700). The port was not reset and mt7921u
   logged nothing. When I bound btusb again, it loaded the BT ROM
   patch (setup took 2.4 s).

5. How the device can leave the bus.

   [M] On my adapter (0e8d:7961, WiFi + BT) the function mask
   [0x7C0535D8] reads 3: bits 0 and 1 set, bit 2 clear.
   [C] Each ROM's USB interrupt routine tests that mask. The WiFi
   ROM's routine tests bit 0. With bit 0 set, it acks and passes on
   only the second set of USB interrupt registers (0x740110A0), and
   passes 0 for the other status values (0x814A4E-0x814A5E). With
   bit 0 clear, it reads and acks the first set (0x74011080) and the
   other status registers (0x814A60-0x814AAA) by itself. The BT ROM's
   routine tests bit 2. With bit 2 clear, it reads and acks the first
   set and the other status registers (0x81B8A8-0x81B8F0).
   [C] The offsets of the first set and of those other registers,
   from a base of 0x74011000, are those of the mtu3 driver: U3D_EPISR
   and U3D_EPIER (0x74011080, +4), U3D_DEV_LINK_INTR (0x74011854),
   U3D_LTSSM_INTR (0x74012540) and U3D_COMMON_USB_INTR (0x7401341C).
   In mtu3, RESET_INTR is in the last one.
   [I] If this is the same USB block, then with mask 3 only BT code
   handles a USB reset. If the BT CPU stops serving interrupts, nobody
   answers it.
   [M] My first adapter had no BT interface, and it enumerated.
   [I] So on such a board something other than BT code handles a USB
   reset.
   [NM] I never read its mask.
   [I] One place where the BT CPU can get stuck is the jump to itself
   at the end of its assert path (step 2). I could not tell if
   interrupts are still served in that jump.

What I have, and what I do not have
-----------------------------------
My first adapter was a TP-Link TXE50UH (35bc:0107, WiFi only). The log
in my March report lists 13 events between 11 Jan and 28 Feb 2026. The
soft reset of my rescue script (deauthorize, then authorize, in sysfs)
cleared 8 of them. In 5, none of the steps in the script helped. Only
a reboot of the host brought the adapter back, or a replug when I was
at the machine. The adapter sat behind a USB 3 hub (VIA VL822,
2109:0822). As far as I know, the hub cut power to the adapter's port
when the host rebooted. If so, a reboot and a replug were both power
cycles of the adapter. In two of the 5, the device stayed off the bus
until my nightly reboot, at least 3 hours in one and at least 6 hours
in the other. That is from the script's log, not from the kernel log.

From one later event (26 Apr 2026, kernel 6.19.10) I have four
excerpts of kernel log, ten minutes each, taken when the WiFi link had
been silent for 19 to 20 hours. In the log, every register access
fails with -110, one line every 3.1 s, with the device still on the
bus. My nightly reboot ended that event.

My first adapter died in June (its power amplifier, not the chip).
Since July I have used an ALFA AWUS036AXML. My logs since then show
one hang, on 20 Jul 2026, cleared by the same soft reset. hci0 was
not blocked by rfkill then.

I haven't seen a firmware dump: my rescue script resets with
chip_reset =3D 1, and nothing saved /sys/class/devcoredump. My March
report said that a uhubctl power cycle of the hub port did not help.
I never checked that VBUS actually went away on that port, so I take
that back.

Others report a device that dropped off the bus:
- Ubuntu bug 2167595 (0e8d:7961): EP0 times out, the USB core resets
  the device, and it does not enumerate again.
- The regression report from 5 Dec 2026 on linux-bluetooth ("btmtk:
  MT7921 (13d3:3563) drops off USB and cannot re-enumerate (-71)
  with BT fw 20260224111243"): WiFi on PCIe keeps working, while the
  BT function is gone until a reboot.
- openwrt/mt76 pull request 1152 (Oct 2026, closed, on an MT7961
  combo card): BT stopped enumerating. A warm reboot and a reprobe of
  the USB port did not help. The btmtk reset sequence sent through
  the PCIe register window, followed by a reprobe of the BT USB port,
  brought it back once. A USB adapter has no such second way in.

In Sep 2024, about a BT setup failure on an ALFA AWUS036AXML, Chris
Lu wrote: "We only ensure the modules on Notebook product can work
normally. MT7921AUN has never been used in the Notebook product
line."
https://lore.kernel.org/r/c01e6dfa730dd10a7d4dba60fe31e82b9c296b37.camel@me=
diatek.com
I still ask the questions below, because mt7921u binds to the ids
of these adapters. If the answer to one of them is "not on that
part", that helps too.

Questions
---------
1. What is the last resort on a board with no reset pin? A comment in
   gen4-mt79xx (wlan_lib.c, at fgChipResetRecover) describes one for
   "some legacy CE USB project like MT7668 and MT7663". The host sends
   a vendor request on EP0 and the firmware asserts. Then the watchdog
   timeout does the L0 reset, because "some customers might not have
   dedicated reset pin on the platform". Does MT7961 have that path
   on USB? Is there a variant of it that does not need EP0?
2. Should mt76 read endpoint 0x86 and treat the 0xFF byte as the
   vendor driver does? Would you take a patch for that?
3. With hci0 down, who restarts the BT CPU after a fatal error?
4. Does bit 3 of MODE select an interrupt instead of a reset on this
   chip? Who sends the 0xFF byte, the firmware or the USB block? IOW,
   does the host still get it when the CPU is stopped?

Thanks,
Bryam

