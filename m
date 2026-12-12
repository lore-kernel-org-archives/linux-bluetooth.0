Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.69.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081207;
	b=y0AmqmTSSZB0AQ88Y9vmghmImILQiarYorkUjxaEcXxR+lb1hHgEbHqS330V+yNKM9vf
	 fxKDXIhoskA2frKa7FgeMrk5ubjyWYurr6SFu21LrvofQTlySxci2L6WpYgM6LQwdp7EJ
	 8VCTDBWgo4xCX+E+r2a/zeAXDwf8u8/IZ2BgDI+fHddS9+YmmL1zq2ECCNQFXcOG0qWi4
	 orsdXl37R4LZwVvuxUznzTlQ8j6fZc0yMTgeThkoUFcHUiHGNxFmpLVv/ApUqDuHJlI9E
	 OT5PhXF/p5WCMq3hsyP1QUtiF5YdAy5qky9VEWDqliP+cq9UF4sg11Ex2tw5p9tiH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081207;
	h=DMARC-Filter:Received:Received-SPF:Message-ID:Date:MIME-Version:
	 User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status;
	bh=AlOjrlzdb9FK4P4wpLQ6JnYngWknneOGOuXHkpExInQ=;
	b=j3S9phdMFsfiu5sRE4CZ4JALOKx4XD+T+F2Pp4aD3a7fYX3Rnd4pR+rAW7dF7byqNDGw
	 skSUy3EA4qAOr7QLgNNJsXjiUdHHKE5+GP9br7GIkd514GTggl5hGlz6nbwsp1MSyU92f
	 CsG6NpUOD0TLor3s3KqH01/ABZBce6Fukq8qGq4lEMUyevHrgrYHreg74Gkv11QkZDgtA
	 /+/VGONBBCcpMYJYPsMwDTOzPsfYHx25ZsQRQ/qKSnE4qkV+//zEglxNdWikpGxu2RQsK
	 blmDuGCXAOOIMpRkhKjgg0MZBlEAjCpoiLy7vDN7EVyRCwpJ5MgxowDfyCrChtSkgfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=noblesound.at;
	spf=pass smtp.mailfrom=noblesound.at;
	arc=none smtp.remote-ip=23.88.69.182
Received: from server1021.dmsolutionsonline.de (server1021.dmsolutionsonline.de [23.88.69.182])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B64606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 13:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=noblesound.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=noblesound.at
Received: from [192.168.178.65] (91.141.77.22.wireless.dyn.drei.com [91.141.77.22])
	by server1021.dmsolutionsonline.de (Mailservice) with ESMTPSA id 502E14DC2164
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 14:13:17 +0100 (CET)
Authentication-Results: server1021;
        spf=pass (sender IP is 91.141.77.22) smtp.mailfrom=peter.lemken@noblesound.at smtp.helo=[192.168.178.65]
Received-SPF: pass (server1021: connection is authenticated)
Message-ID: <5de6eb01-c234-4d26-bbe2-fe2b4b50ed8b@noblesound.at>
Date: Sat, 12 Dec 2026 14:13:16 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-bluetooth@vger.kernel.org
From: Peter Lemken <peter.lemken@noblesound.at>
Subject: LE-only discovery blocks reconnection of bonded LE HID device using
 directed advertising
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.9 at server1021
X-Virus-Status: Clean

Hi,

While any client holds an LE-only discovery session, a bonded LE mouse
cannot reconnect. Its directed advertising (ADV_DIRECT_IND) is never
reported to the host. As soon as discovery stops and the kernel returns
to passive scanning, the first ADV_DIRECT_IND arrives within milliseconds
and the connection is created.

Setup
-----
Kernel:      7.3.6-200.fc44.x86_64 (Fedora 44)
BlueZ:       5.88
Controller:  Intel, hci0 90:09:DF:53:BA:96 (public),
              firmware intel/ibt-0040-0041.sfi, build 82122
Peripheral:  Lenovo Bluetooth Mouse (0005:17EF:60EF), LE,
              static random address FC:DB:F1:C1:9F:39, paired/bonded/trusted

Steps to reproduce
------------------
1. Mouse connected and working.
2. bluetoothctl
      menu scan
      transport le
      back
      scan on
3. Power-cycle the mouse and move it.
4. Wait. The mouse does not reconnect while discovery is active.
5. scan off -> the mouse reconnects immediately.

Observed (btmon)
----------------
While discovery runs, bluetoothd restarts Start Service Discovery every
~10.7 s. Each time the kernel sets a new non-resolvable random address
and scans actively with filter policy 0x00:

   @ MGMT Command: Start Service Discovery (0x003a)  [hci0] 11.727910
         Address type: 0x06 (LE Public, LE Random)
   < HCI Command: LE Set Random Address              [hci0] 11.730883
         Address: 14:C2:CC:D8:D3:E1 (Non-Resolvable)
   < HCI Command: LE Set Extended Scan Parameters    [hci0] 11.732834
         Own address type: Random (0x01)
         Filter policy: Accept all advertisement (0x00)
         Type: Active (0x01)

The mouse disconnects at 13.445 (power-cycled). From then until discovery
stops at 61.395 (about 48 s), no ADV_DIRECT_IND from the mouse is
reported. Directly after Stop Discovery the kernel starts passive
scanning, and 5 ms later:

   @ MGMT Command: Stop Discovery (0x0024)           [hci0] 61.395195
   < HCI Command: LE Set Extended Scan Enable        [hci0] 61.399981
         Extended scan: Enabled, Filter duplicates: Enabled
   > LE Extended Advertising Report
         Legacy PDU Type: ADV_DIRECT_IND (0x0015)
         Address: FC:DB:F1:C1:9F:39 (Static)          [hci0] 61.402890
   < HCI Command: LE Extended Create Connection      [hci0] 61.405058
         Own address type: Public (0x00)
         Peer address: FC:DB:F1:C1:9F:39 (Static)
   > LE Enhanced Connection Complete: Success

Analysis
--------
The mouse reconnects with ADV_DIRECT_IND addressed to the controller's
public address. During active discovery the scanner's own address is a
fresh NRPA and the filter policy is 0x00, so the controller discards
directed advertising whose TargetA is the public address. The kernel
therefore never sees the reconnect attempt, even though the device is in
the auto-connect list.

The device stays unreachable for as long as any client holds an LE-only
discovery session. Restarting bluetoothd doesn't help because the client
starts discovery again. Re-pairing works only because pairing mode uses
undirected advertising.

For comparison, a plain "scan on" (interleaved BR/EDR + LE discovery) did
not block reconnection in my tests. Presumably the passive scan gets a
chance between discovery phases.

In practice this is triggered by Chrome's WebAuthn hybrid (phone-passkey
QR code) flow, which runs an LE-only discovery session.

Related downstream report
-------------------------
Fedora (Red Hat) Bugzilla 2494734, "Regression in bluez-5.86-5: Logitech
Bluetooth HID devices fail to reconnect after suspend":
https://bugzilla.redhat.com/show_bug.cgi?id=2494734

Reporters there see the same symptom. Bonded HID devices don't reconnect,
"bluetoothctl show" reports "Discovering: yes" although they started no
scan, and "scan off" fails. It was closed as fixed in bluez-5.87-1.fc44,
but it was reported again on 5.87-3 and 5.87-6 with the same stuck
discovery state. I suspect those cases are this issue, with another
client holding a discovery session.

Expected
--------
Bonded devices in the auto-connect list should still be able to
reconnect while another client runs discovery. For example, the kernel
could scan with the identity address, or briefly fall back to passive
scanning, while there are pending LE auto-connections. Directed
advertising to the host is then not filtered out.

A full btmon capture is available on request.

Thanks,
Peter

-- 
Peter Lemken
Wilhelminenstraße 76/38
1160 Vienna/Austria
+43 - 660 - 666 1763

