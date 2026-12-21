Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.228.184.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870558;
	b=j/MZnYcXNYdDHKRv1+mqNMbiGHUc6FrkIJOHwEDNS3FaCzofSCcTwYCWszABF60RZ3WP
	 9biv5ZUnpipyK8E8Gf4hox1s5Glk0Q9urCLyvj+mRjUuD9kB8VjDfrQPG4U2zWJxZ9xPg
	 oyLf8OtV8veMfyX1TnyD7Kd0svO1relfcxTbLps56qg7n9QsJYAcBs4Z5NBwrJ3+Eyaza
	 d/roNQJzDRh4yw0aHCzJD3NoZtrXrSSHemtV44teqNwFxg0g5Kl6pFP+I/Z1zrCbxcqXU
	 lgxMQa3wpavDK+G9TZ6tEF38rI4h4ata2ww8kMIMD+rhEgWnl4PmBL4nNK8QqfS2ZyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870558;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Received:Received:
	 Received:X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Smtpcorp-Track:Feedback-ID:X-Report-Abuse;
	bh=QFZpdAKfxlzunYD+yVAJbhOhbZekNsD9OTvK7F+K22I=;
	b=Eg4erA/G/Rttsu3Ge+DmWRIr+B+ZY00PtA7PQCHdl0a96/S9Vbtr1QkWezIa0Xc/IC8G
	 HEE/a7yhZu8CuN12/utdOWB3qviH0i6BxMUmtxZT4mTs+7gVo62bFBuDgH8dEpe8l7rTr
	 wrMhob+0SkvlLnlktg6tMELiZYWbvFX9YMDW53pXdAkRi/RQIYIDuLmDoMQAuyXYvEA0C
	 CXIDJa8Ktr5V3BAn7FSkptILgm0fqc12o3ExvxfUmwMRu8IHbIhpRMtczgc0WkfN296vC
	 3FadbofBrsKKzVV3ySQtpGT7pcm6C1wD1ndHVc0Sp0i3aqXk+GDjqMa/sZGtoPwmiIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bruno-aguirre.com;
	spf=pass smtp.mailfrom=em1117811.bruno-aguirre.com;
	dkim=pass header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mnyib0.a1-4.dyn header.b=MVyWdoS6;
	dkim=pass header.d=bruno-aguirre.com header.i=@bruno-aguirre.com header.a=rsa-sha256 header.s=s1117811 header.b=IUUpqs9k;
	arc=none smtp.remote-ip=43.228.184.99
Received: from a1i99.smtp2go.com (a1i99.smtp2go.com [43.228.184.99])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D18606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 16:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bruno-aguirre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1117811.bruno-aguirre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=smtpservice.net header.i=@smtpservice.net header.a=rsa-sha256 header.s=mnyib0.a1-4.dyn header.b=MVyWdoS6;
	dkim=pass (2048-bit key, unprotected) header.d=bruno-aguirre.com header.i=@bruno-aguirre.com header.a=rsa-sha256 header.s=s1117811 header.b=IUUpqs9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=smtpservice.net; s=mnyib0.a1-4.dyn; x=1797871457; h=Feedback-ID:
	X-Smtpcorp-Track:To:Subject:Message-ID:Date:From:Reply-To:Sender:
	List-Unsubscribe:List-Unsubscribe-Post;
	bh=QFZpdAKfxlzunYD+yVAJbhOhbZekNsD9OTvK7F+K22I=; b=MVyWdoS6zONI73JrBNwNIjh1No
	Us5DTjRQP/7MGU/jXgNR+kESLA2bTdHZjP2s1n7/QOc/CWI+GxmAJGYlBHffI0HEqD9R/+fq0XNdK
	A05QC25PksBizF1413kVR4rkl2pVzPj/vKWDW5XYgoYdpVR4he7yEW6qGOt2LnIXKUavmpoo6YK7P
	U6C8Ec8SXuO7gKaAhoix7aI0MXII0qCNytNLb5GpeiFsJ+WQqnud0p+i/3FsnH3ykGFHmCx/EHtOw
	CXy1jyNly7dQo+m75AadAnKTjrcih+62KMp++AF8wci8AJg8yz1mykIHHfYrmo+/26KW7unTZy42g
	VW3WhqPw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bruno-aguirre.com; 
 i=@bruno-aguirre.com; q=dns/txt; s=s1117811; t=1797870557; h=from : 
 subject : to : message-id : date; 
 bh=QFZpdAKfxlzunYD+yVAJbhOhbZekNsD9OTvK7F+K22I=; 
 b=IUUpqs9k/lYAnpK6Y0zDTq9+mj5eEZkd3VJ0sncGbwG3uwT7OyWiSsteJPrXt2xxCwomBQ
 lEZab5nvDVk1OeMdKa+CbbSkt7Rodu7LxYtVECvpVfaruaYSdO44H2Yh5EP7DzRTgGQX6BiI
 7ifMD9l7cMhtCNF98/zt1HZ2I+UARv/21MTdmtBCuKLsjuCiqJaguEz8Rpw2aSXCcpUnkjKr
 k+kGsSpsDNr2hY51WYKYXicqrjQtud/dMY6LvTNny0J38eJ/LwrVnX398xKWrObS1DpdTkii
 xUtpAldVCV4WxwNBJcVvyKwSFW62rdLULNvL3r3iCpI2PW0k3aEnmafA==
Received: from [10.172.235.57] (helo=SmtpCorp)
 by smtpcorp.com with esmtpsa (TLS1.2:ECDHE_RSA_SECP256R1__AES_256_GCM:256)
 (Exim 4.94.2-S2G) (envelope-from <contact@bruno-aguirre.com>)
 id 1xfgG5-NaPUNc-4O
 for linux-bluetooth@vger.kernel.org; Mon, 21 Dec 2026 16:29:09 +0000
Received: from [10.117.248.77] (helo=mail-qt1-f178.google.com)
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
 (Exim 4.100.3) (envelope-from <contact@bruno-aguirre.com>)
 id 1xfgG4-FnQW0hPmbVI-u1rU for linux-bluetooth@vger.kernel.org;
 Mon, 21 Dec 2026 16:29:08 +0000
Received: by mail-qt1-f178.google.com with SMTP id
 d75a77b69052e-560203069c7so54550741cf.1
 for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 08:29:08 -0800 (PST)
X-Gm-Message-State: AB4q+uHEWBDJdsLAlgQ3Hf2vpnrU+oJgOoMXoSo31G7cFfCD4Tu/nWJQ
 uJkZ5UXixwtYWSQYsYypjI48sa24q1JYzDlGmhs3UfRs7V6Gc6EJ/e+KtYvTZrL48wANTXHm45W
 uh/x3qkPlDEYRSxh1V96eFb8Aa+mmY8Q=
X-Received: by 2002:a05:622b:205:20b0:560:56cf:4922 with SMTP id
 d75a77b69052e-5606a64c52bmr100819491cf.24.1797870547385; Mon, 21 Dec 2026
 08:29:07 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Bruno Aguirre <contact@bruno-aguirre.com>
Date: Mon, 21 Dec 2026 13:28:56 -0300
X-Gmail-Original-Message-ID: <CALv_oUC70p3yFtZx6SWtwPuC0bUMi=U8ZHXcfzhcOXR67ON-QQ@mail.gmail.com>
X-Gm-Features: Aa3M54pa8C5FWsP00S8ibGNUqZsDo10aYLjsSO6FK55ld8siOS2NvL2wq4M8L2Y
Message-ID: <CALv_oUC70p3yFtZx6SWtwPuC0bUMi=U8ZHXcfzhcOXR67ON-QQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Bluetooth: btusb: Fix broken HFP over HCI data
 path for Intel controllers
To: linux-bluetooth@vger.kernel.org
Cc: Zijun Hu <zijun_hu@icloud.com>, Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Smtpcorp-Track: 5uJhTHq4C2f_.bZEgTRy6lRv6._Sjx_QodAin
Feedback-ID: 1117811m:1117811a_HgWwn:1117811saP-xWyNRE
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>

On Sun, 13 Dec 2026, Zijun Hu wrote:
> This patch series fixes the regression that HFP over HCI data path is
> broken for the Intel btusb controllers with the VID:PID below:
>  8087:0aa7
>  8087:0a2b

Confirming the same regression on 8087:0a2b in a different setup: Intel 8265
(8087:0a2b), Jabra Evolve2 65, kernel 7.3.9-1-cachyos, BlueZ 5.88, PipeWire
1.6.12, WirePlumber 0.5.21.

The HFP service level connection completes normally (AT+BRSF=927, AT+BCS=2
for mSBC, AT+BCS=1 for CVSD), then every Enhanced Setup Synchronous Connection
(0x01|0x003d) issued for the voice profile is rejected by the controller:

  < HCI Command: Enhanced Setup Sy.. (0x01|0x003d) plen 59  #489
[hci0] 19.853762
        Handle: 256 (BR-ACL) Address: 50:C2:ED:34:38:50 (GN Audio A/S)
        ...
        Input Transport Unit Size: 0
        Output Transport Unit Size: 0
        ...
  > HCI Event: Command Status (0x0f) plen 4                 #491
[hci0] 19.854438
        Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
#489 (0.676 msec)
          Status: Invalid HCI Command Parameters (0x12)

PipeWire logs "spa.bluez5: Failure in Bluetooth audio transport", the
bluez_input node goes "suspended -> error", and the card falls back to
a2dp-sink. dmesg then shows "SCO packet for unknown connection handle NNN"
and "corrupted SCO packet".

With the Transport Unit Size no longer forced to 0 for this controller, SCO
setup succeeds and the microphone captures audio. Locally I verified this
with a btusb quirk (HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for 8087:0a2b,
which makes hci_enhanced_setup_sync keep the size at 1); I did not test the
v2 series itself. After that change, 8/8 A2DP -> HFP -> A2DP rounds capture
non-silent audio (bt-autoswitch-test.py, output below). Residual "SCO packet
for unknown connection handle" lines still show up in dmesg at stream
teardown, one or two per round; they do not affect capture.

Logs and test utility are inlined below (full btmon btsnoop capture available
on request).

Thanks,
Bruno

--
Bruno Aguirre
Senior Solution Architect | AI & LLM Solutions
GitHub: https://github.com/brunosaguirre
LinkedIn: https://www.linkedin.com/in/brunosaguirre/
Web: https://www.bruno-aguirre.com/
Direct: +55 31 97206-5635

btmon capture: Intel 8265 (8087:0a2b) rejects Enhanced Setup
Synchronous Connection
=====================================================================================

Host:      Linux 7.3.9-1-cachyos x86_64
Adapter:   Bus 001 Device 002: ID 8087:0a2b Intel Corp. Bluetooth
wireless interface
           firmware intel/ibt-12-16.sfi rev 0.1 build 19
Headset:   Jabra Evolve2 65 (GN Audio A/S), 50:C2:ED:34:38:50, HFP AG
Userspace: BlueZ 5.88, PipeWire 1.6.12, WirePlumber 0.5.21
Capture:   btmon, fresh reconnect of the headset, then manual profile switch
           a2dp-sink -> headset-head-unit-cvsd (same result with
headset-head-unit)
Result:    HFP negotiation completes, every Enhanced Setup Synchronous
Connection
           (0x01|0x003d) is answered with Status 0x12 Invalid HCI
Command Parameters.
           PipeWire logs "spa.bluez5: Failure in Bluetooth audio
transport" and the
           card falls back to a2dp-sink; the mic capture produces no data.


--- HFP service level connection (AT+BRSF) ---
      RFCOMM: Unnumbered Info with Header Check (UIH) (0xef)
         Address: 0x09 cr 0 dlci 0x02
         Control: 0xff poll/final 1
         Length: 12
         FCS: 0x5c
         Credits: 4
        41 54 2b 42 52 53 46 3d 39 32 37 0d 5c           AT+BRSF=927.\
> HCI Event: Number of Completed Packets (0x13) plen 5    #146 [hci0] 14.205431
        Num handles: 1
        Handle: 256 (BR-ACL) Address: 50:C2:ED:34:38:50 (GN Audio A/S)
        Count: 1
        #144: len 9 (14 Kb/s)
        Latency: 5 msec (3-75 msec ~7 msec +/- 16 msec)
        Channel: 4291 [PSM 3 mode Basic (0x00)] {chan 2}
        Channel Latency: 5 msec (5-11 msec ~7 msec +/- 1 msec)
< BR-ACL: Handle 256 [50:C2:ED:34:3.. flags 0x00 dlen 23  #147 [hci0] 14.206998
      Channel: 4291 len 19 [PSM 3 mode Basic (0x00)] {chan 2}
      RFCOMM: Unnumbered Info with Header Check (UIH) (0xef)

--- Codec selection mSBC (AT+BCS=2) ---
          Maximum PDU size: 0
> BR-ACL: Handle 256 [50:C2:ED:34:3.. flags 0x02 dlen 17  #214 [hci0] 14.324542
      Channel: 66 len 13 [PSM 3 mode Basic (0x00)] {chan 2}
      RFCOMM: Unnumbered Info with Header Check (UIH) (0xef)
         Address: 0x09 cr 0 dlci 0x02
         Control: 0xef poll/final 0
         Length: 9
         FCS: 0x40
        41 54 2b 42 43 53 3d 32 0d 40                    AT+BCS=2.@
> HCI Event: Number of Completed Packets (0x13) plen 5    #215 [hci0] 14.328413
        Num handles: 1
        Handle: 256 (BR-ACL) Address: 50:C2:ED:34:38:50 (GN Audio A/S)
        Count: 1
        #212: len 16 (25 Kb/s)
        Latency: 5 msec (3-75 msec ~6 msec +/- 14 msec)
< BR-ACL: Handle 256 [50:C2:ED:34:3.. flags 0x00 dlen 14  #216 [hci0] 14.328503
      Channel: 4291 len 10 [PSM 3 mode Basic (0x00)] {chan 2}
      RFCOMM: Unnumbered Info with Header Check (UIH) (0xef)
         Address: 0x0b cr 1 dlci 0x02
         Control: 0xef poll/final 0

--- Codec selection CVSD (AT+BCS=1) ---
        aa 3e 29 6b 20 00 00 00                          .>)k ...
> BR-ACL: Handle 256 [50:C2:ED:34:3.. flags 0x02 dlen 17  #271 [hci0] 14.691522
      Channel: 66 len 13 [PSM 3 mode Basic (0x00)] {chan 2}
      RFCOMM: Unnumbered Info with Header Check (UIH) (0xef)
         Address: 0x09 cr 0 dlci 0x02
         Control: 0xef poll/final 0
         Length: 9
         FCS: 0x40
        41 54 2b 42 43 53 3d 31 0d 40                    AT+BCS=1.@
< BR-ACL: Handle 256 [50:C2:ED:34:3.. flags 0x00 dlen 19  #272 [hci0] 14.691712
      Channel: 4548 len 15 [PSM 1 mode Basic (0x00)] {chan 3}
      SDP: Service Search Attribute Response (0x07) tid 2 len 10 #270
(0.195 msec)
        Attribute bytes: 7
        Continuation state: 0
        Combined attribute bytes: 39
          Attribute list: [len 35] {position 0}
            Attribute: Unknown (0x0200) [len 2]
              0x0103

--- eSCO setup rejected by controller ---
      Channel: 65 len 2 [PSM 25 mode Basic (0x00)] {chan 0}
      AVDTP: Suspend (0x09) Response Accept (0x02) type 0x00 label 13
nosp 0 #485 (11.260 msec)
< HCI Command: Enhanced Setup Sy.. (0x01|0x003d) plen 59  #489 [hci0] 19.853762
        Handle: 256 (BR-ACL) Address: 50:C2:ED:34:38:50 (GN Audio A/S)
        Transmit bandwidth: 8000
        Receive bandwidth: 8000
        Transmit Coding Format:
          Codec: CVSD (0x02)
        Receive Coding Format:
          Codec: CVSD (0x02)
        Transmit Codec Frame Size: 60
        Receive Codec Frame Size: 60
        Input Coding Format:
          Codec: Linear PCM (0x04)
        Output Coding Format:
          Codec: Linear PCM (0x04)
        Input Coded Data Size: 16
        Output Coded Data Size: 16
        Input PCM Data Format: 2's complement
        Output PCM Data Format: 2's complement
        Input PCM Sample Payload MSB Position: 0
        Output PCM Sample Payload MSB Position: 0
        Input Data Path: HCI
        Output Data Path: HCI
        Input Transport Unit Size: 0
        Output Transport Unit Size: 0
        Max latency: 10
        Packet type: 0x0380
          3-EV3 may not be used
          2-EV5 may not be used
          3-EV5 may not be used
        Retransmission effort: Optimize for power consumption (0x01)
< BR-ACL: Handle 256 [50:C2:ED:34:3.. flags 0x00 dlen 22  #490 [hci0] 19.853809
      Channel: 4291 len 18 [PSM 3 mode Basic (0x00)] {chan 2}
      RFCOMM: Unnumbered Info with Header Check (UIH) (0xef)
         Address: 0x0b cr 1 dlci 0x02
         Control: 0xef poll/final 0
         Length: 14
         FCS: 0x9a
        0d 0a 2b 43 49 45 56 3a 20 32 2c 31 0d 0a 9a     ..+CIEV: 2,1...
> HCI Event: Command Status (0x0f) plen 4                 #491 [hci0] 19.854438
      Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1 #489
(0.676 msec)
        Status: Invalid HCI Command Parameters (0x12)
> HCI Event: Number of Completed Packets (0x13) plen 5    #492 [hci0] 19.870451
        Num handles: 1
        Handle: 256 (BR-ACL) Address: 50:C2:ED:34:38:50 (GN Audio A/S)
        Count: 1
        #490: len 22 (11 Kb/s)
        Latency: 16 msec (3-75 msec ~12 msec +/- 9 msec)
        Channel: 4291 [PSM 3 mode Basic (0x00)] {chan 2}

--- Command Status for the eSCO setup ---
        0d 0a 2b 43 49 45 56 3a 20 32 2c 31 0d 0a 9a     ..+CIEV: 2,1...
> HCI Event: Command Status (0x0f) plen 4                 #491 [hci0] 19.854438
      Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1 #489
(0.676 msec)
        Status: Invalid HCI Command Parameters (0x12)
> HCI Event: Number of Completed Packets (0x13) plen 5    #492 [hci0] 19.870451
        Num handles: 1

--- hfp-capture-rounds.log ---
round 1: OK | recording: headset-head-unit, last second 97% non-zero,
first sound after 1.9 s | 5 s later: a2dp-sink | OSD:
NameAcquired,NameLost
round 2: OK | recording: headset-head-unit, last second 97% non-zero,
first sound after 1.4 s | 5 s later: a2dp-sink | OSD: none
round 3: OK | recording: headset-head-unit, last second 97% non-zero,
first sound after 1.4 s | 5 s later: a2dp-sink | OSD: none
round 4: OK | recording: headset-head-unit, last second 97% non-zero,
first sound after 1.4 s | 5 s later: a2dp-sink | OSD: none
round 5: OK | recording: headset-head-unit, last second 97% non-zero,
first sound after 1.4 s | 5 s later: a2dp-sink | OSD: none
round 6: OK | recording: headset-head-unit, last second 97% non-zero,
first sound after 1.4 s | 5 s later: a2dp-sink | OSD: none
round 7: OK | recording: headset-head-unit, last second 97% non-zero,
first sound after 1.4 s | 5 s later: a2dp-sink | OSD: none
round 8: OK | recording: headset-head-unit, last second 97% non-zero,
first sound after 1.4 s | 5 s later: a2dp-sink | OSD: none
8/8

--- bt-autoswitch-test.py ---
#!/usr/bin/env python3
"""Checks the stock WirePlumber automatic headset profile switching:
records from the default microphone
(like any application), checks that the card went to the voice profile
and the microphone delivers non-silent
audio, then checks that it returns to the music profile. Also counts
KDE volume OSD calls.
usage: bt-autoswitch-test.py [rounds] [pause between rounds, s]"""
import subprocess, sys, time, os, select, struct, threading
ROUNDS = int(sys.argv[1]) if len(sys.argv) > 1 else 5
GAP = float(sys.argv[2]) if len(sys.argv) > 2 else 5
def sh(*a): return subprocess.run(a, capture_output=True, text=True).stdout
def profile():
    cur = False
    for l in sh('pactl', 'list', 'cards').splitlines():
        if l.strip().startswith('Name:'): cur = 'bluez_card' in l
        elif cur and 'Active Profile:' in l: return l.split(':', 1)[1].strip()
osd = []
try: mon = subprocess.Popen(['dbus-monitor', '--session',
"path='/org/kde/osdService',type='method_call'"],
stdout=subprocess.PIPE, text=True)
except OSError: mon = subprocess.Popen(['sleep', 'infinity'],
stdout=subprocess.PIPE, text=True)
def watch():
    for l in mon.stdout:
        if 'member=' in l: osd.append(l.split('member=')[1].strip())
threading.Thread(target=watch, daemon=True).start()
good = 0
for r in range(1, ROUNDS + 1):
    n0 = len(osd); t0 = time.time()
    p = subprocess.Popen(['parecord', '--client-name=autoswitch-test',
'--raw', '--format=s16le', '--rate=16000', '--channels=1',
'--latency-msec=20'], stdout=subprocess.PIPE,
stderr=subprocess.DEVNULL)
    buf = b''; first = None; end = t0 + 4
    while time.time() < end:
        if select.select([p.stdout], [], [], 0.1)[0]:
            d = os.read(p.stdout.fileno(), 4096)
            if not d: break
            if first is None and any(d): first = time.time() - t0
            buf += d
    prof_rec = profile(); p.kill()
    s = struct.unpack('<%dh' % (len(buf) // 2), buf[:len(buf) // 2 *
2]); tail = s[-16000:]
    nz = sum(1 for x in tail if x) / len(tail) if tail else 0
    time.sleep(GAP); prof_after = profile()
    ok = nz > 0.4 and str(prof_rec).startswith('headset') and
str(prof_after).startswith('a2dp')
    good += ok
    print('round %d: %s | recording: %s, last second %d%% non-zero,
first sound after %s s | %.0f s later: %s | OSD: %s' % (
        r, 'OK' if ok else 'FAILED', prof_rec, nz * 100, '%.1f' %
first if first else '-', GAP, prof_after, ','.join(osd[n0:]) or
'none'), flush=True)
print('%d/%d' % (good, ROUNDS)); mon.kill()

--- environment.txt ---
System / versions
-----------------
uname -r:                 7.3.9-1-cachyos
adapter:                  Bus 001 Device 002: ID 8087:0a2b Intel Corp.
Bluetooth wireless interface
firmware:                 intel/ibt-12-16.sfi rev 0.1 build 19
headset:                  Jabra Evolve2 65 (GN Audio A/S) 50:C2:ED:34:38:50
bluez:                    5.88-1.1
pipewire:                 1.6.12-1
wireplumber:              0.5.21-1.1

Pre-workaround kernel messages (7.3.9-1-cachyos, stock btusb)
-------------------------------------------------------------
Bluetooth: hci0: SCO packet for unknown connection handle 259/260/261/262 ...
Bluetooth: hci0: corrupted SCO packet
dmesg count for 2026-12-21 (stock): 37 such lines
PipeWire: spa.bluez5: Failure in Bluetooth audio transport
          /org/bluez/hci0/dev_50_C2_ED_34_38_50/fdNN
          pw.node: (bluez_input.50:C2:ED:34:38:50.0) suspended -> error

Workaround applied locally for testing
--------------------------------------
DKMS btusb patch for 8087:0a2b sets HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN
(plus SCO alt-setting / ESCO link-type / TX-credit fixes); after reload,
kernel log:
  btusb-intel-8265: enabling 16 kHz mSBC Wideband Speech support
  HCI Enhanced Setup Synchronous Connection command is advertised, but
not supported.

Post-workaround capture rounds (8 rounds, A2DP <-> HFP autoswitch):
see hfp-capture-rounds.log: 8/8 OK, ~97% non-zero audio in last second.
Residual kernel log noise remains at teardown (a few "SCO packet for unknown
connection handle" / "corrupted SCO packet" lines per round); audio unaffected.
