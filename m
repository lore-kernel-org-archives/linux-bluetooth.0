Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798778839;
	b=Ppnoh4hs6o9qTLZzYdjgXeHfvI28VG1LSVgjwcj8y7e0zYHVRsEECavrt32Q9DJY4qrN
	 1rwGdAVc9eYQF+0/KS5E0+xBHAANtqLipI9BitSVBTAYPVxU0SxYYj61+L+lWEP74zgpb
	 owZ9FbXKMpMzhIQG0C0c/H3pFLHtz8ln6hRQUMcoz44kzJlkHnKveYBacDLnCw4UAY8Ho
	 yZ6ZbaYD6tGYMTr9U8a38K6d5wOfbScvlCvMDqb56E471jNGIdxZ/5XQPM3eyDzNvuYAK
	 +duAh9mD+J9PUg0pOILu5nnPUZa0TIGCkEOAtIlG98+qjVBFXVFvrAiP0Pkyyy6U3HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798778839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=+hOdYrCwQwlS8eYQQisjf4gXkEJQkVzCLQY9VX8Rm+g=;
	b=rXq6IiOXi/v4vRDEwWKM6MR27GKRgGeLaQpqSQdFXo1SM/zk3hwu/+8fcy36tAGStK1g
	 JE2nExmyS+y6eVMyn+RYeyDyD48IDD5nSC+Upczw9UXq7CiIji9/+TLCaCm2aTPPSE1k1
	 fOoXsoORgyxzvTMjtXtsxAyLwBzCGpM5ZCdGvNcTpwfcDBIYqxoqvsmsizsgpzXzPZMjT
	 5CQ5eh3EsrRwuVahzwW2fbXH3iP8dfNkXZsu1heuYzlrr4g9hSBas+Ol6eCTNzTxFzEQu
	 rZj+ceRWJP1Ne/E1pybUQJrWFAKxpvDmwgWLnXDhq5cKVUYYOG1JVf4rm8wAmNCPcjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZuvSQLW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09363606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri,  1 Jan 2027 04:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09363606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZuvSQLW
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b90daf44d5so79596127b3.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 20:47:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798778838; cv=none;
        d=google.com; s=arc-20260327;
        b=GAZkV+SVkOYW6XTzF+HPIl6GnPCtMKsos5bEtNlRn4XiWsYObrf96tf+FD9a2sAN9X
         ZFSwV4tmMLyOnRlY7lyW2nVhQcsYy7u0sot+ppyvWNqfQTE6YjLnbkiq54fjyx1UYVxN
         BiwF27MSagDtFhEBPNL0oragBZDt8e9zgCuuPVAi5MRj48r0LNUKXURLBPWg0o6elGUk
         WUJfUkgQcuVMsBuvgEkPOn7ANw4WF1TsfkSgVYmjgd92uEqgReWmynPKg0FfJZXUzZm3
         F/fsiNCi4bdLsIAZHM3Pi9uVCS7l6Zd85HM4V4r1up64yIWeuMk54sva6EzpVLRvEQnV
         2X4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=+hOdYrCwQwlS8eYQQisjf4gXkEJQkVzCLQY9VX8Rm+g=;
        fh=w7htgp8l3eIJoSipJuUpELca7JGYXhq1d8YtUwfBf/k=;
        b=tCo73d9SK631Ydo2UgC6OlsZpf0jn8w37dPY0AJEA7O2V0GO+KtyHGwGGEa9cbgGrE
         f4FJD03YxoI8I73F36llT4ZbmNgiySRJurBFBfFMD8zYtJsgpRc2yxqFsC2qAUwu5uMl
         1gwLcpZqeqKDHek+Ve9yjgj0sWj/0qUDwwIbbkfuJLpsUMrsjFVf4bs/YfJagWkpl8MJ
         BWR7GeaKV0uv51t0UrwLGExZCrHXsiD+/jrH1RG058YhRqsvoO8HvNKgoOBflIawuXzQ
         46QEPPmwB90HKBSEkbZlut133NeOkJ5iDp8/t7k/ppwoATMmWmMxGDMFZeTlukMlCgqj
         ufQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798778838; x=1799383638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hOdYrCwQwlS8eYQQisjf4gXkEJQkVzCLQY9VX8Rm+g=;
        b=aZuvSQLWybKqZYFbSKzy08q2Fmymp7Fj5PhEF0VUXSzDnZCIbroe9WNC2Uqr8TGt+p
         jg3LDWRW6z5/CSLFfRGDnkaQwx1ZxczFkfG9raARxbT0gDUwQVigv2F25y2Y+vzhl70z
         pc6yne4FsNMWgxHFJxnSrVRRprtgo4/cyX250T1HZlN842ozzYtE4I3odXDfppOacVyQ
         aG61eKOk6YBkdaotzwiXIj0rmgqFYoumgs9wJwq0K2rLYMk81J2ZUyx8QdIlM2VthPyV
         Ejegb0B+ptzgZWVLDASxgUq/7PMGYhstGYVpalbk6F1p7RB4hmrjrH6LBLu+pnDKO23Y
         AbYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798778838; x=1799383638;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+hOdYrCwQwlS8eYQQisjf4gXkEJQkVzCLQY9VX8Rm+g=;
        b=06/1Hag6VLiYJ2LyoMlQ1hRogG0+AX8HrEua8r1bo0muFB/A8LUCCFPdT+PPVRDLeM
         PR2iK0SJ+MO1cgS7iH+gvWmIQnmNW/qxxVTkkAjDEvtKvbJ/BJOlSmwiKltoIZ01SOEJ
         5pY+IYR/pu6adpFJiT/8VrlX1K9r8Zvf5U8aIbPwBH5uFXjtxZHDwl+/wa5gQZ8C91Lo
         v7WysCLBamttoZRzCAvx3msap6Gg38/R/y2rx+u1wOhwW5Pirxt2BGJ6NAD8B9C1JUlD
         Aw7unCZO7AJcZcBNa5YEnCZARCqhv9zBal1hQ0zmWxaf5DR9pW3J8KOYSA1K81+uzqfJ
         T9Zg==
X-Gm-Message-State: AB4q+uEsAA6R4BuFk2ZG+Nz6O2cjjDZi1K9FYynv4HMeJEChHKff1eC+
	Nq5TCx2K0azFn8Kh8zmQr/goplfpX1o5LMmLc3zE22j7XwyZajfh+vJUTy+y8Uc+/xBWHKPZzlO
	GccpoRG2fUfo7Z92KrQ+pA0bVbv3oxDPfRp9Poo8FOg==
X-Gm-Gg: AZFdTZfS0rLgxHxqXYqCKQuVCgGnqby5wuP0KT/dHM5UnE0pxF5Xu4AGgNqq0Is+y9a
	DFWcQaoxPyM23BpTqBehGf6ozAzCJNKu11H1e+noWaP7xxjERwUHkf2LdPEyBIrzdsJ7xKRZMNA
	NHzWhG2Nw5ng1gxIukzmziLP7Zjugb7Wn0hRs1g0x9Jm5svK0YMBMASui2qHsH2iekN+aBFTUA+
	0mTyBsGh1DcdOsAV+M6iggThQs3gOdZ3Nv1hF59k+Ph0bQUKZR326EGI3eoK+uuDl1cw6GLmtkK
	kXjm52FOYlrooSjHA5wG4+D6tgXLrxAquq1AjMSBgT1DFSJHau0gKS20t6SwkL2eWX0plXj3Z3w
	r8QVe54YCAEjI+CdquKvvRRLKyd+C/D/9cpAnenC6BfQmI5TZGgAGvKwffg69afC2INqvxi/6
X-Received: by 2002:a05:690e:1c1a:b0:682:2d66:4f1e with SMTP id
 956f58d0204a3-6822d6657a7mr6687572d50.35.1798778837788; Thu, 31 Dec 2026
 20:47:17 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 31 Dec 2026 22:47:17 -0600
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Cristian Velasquez <cvelas1000@gmail.com>
Date: Thu, 31 Dec 2026 22:47:17 -0600
X-Gm-Features: Aa3M54r1l9tg2t030oZl8Zx2mtZBmmnUw1AXb-xQmUzTO68hBjjDxJp-lfEkQ4Q
Message-ID: <CANqZBDkn1SwBNOOCnTSz3AOgdC_g3ZfyYu+PdFXdn1BSHefbZQ@mail.gmail.com>
Subject: [BUG] Bluetooth: btusb: RTL8761CU (0b05:1d70) permanently leaks 1 ACL
 TX credit on every dlen==252 (usb_len==256) packet, causing A2DP stall and
 link tx timeout
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, max.chou@realtek.com, 
	hildawu@realtek.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Summary
=3D=3D=3D=3D=3D=3D=3D
On a Realtek RTL8761CU USB Bluetooth 5.4 adapter (ASUS USB-BT540 / USB-BT60=
0,
USB ID 0b05:1d70, onboard flash firmware 0x719ceee3), every HCI ACL TX pack=
et
with exact payload length dlen =3D=3D 252 bytes (total USB Bulk OUT transfe=
r length
usb_len =3D=3D 256 bytes, L2CAP payload length =3D=3D 248 bytes) is silentl=
y swallowed
by the controller without returning HCI_EV_NUM_COMP_PKTS (0x13).

Each occurrence permanently leaks 1 host ACL TX credit (hdev->acl_cnt). Dur=
ing
variable-bitrate A2DP AAC 48 kHz streaming, exact dlen =3D=3D 252 occurs ro=
ughly
once every ~2 minutes. After 8 occurrences (hdev->acl_pkts =3D=3D 8), hdev-=
>acl_cnt
reaches 0, hci_sched_acl stops dequeuing frames, audio goes completely sile=
nt
while the connection remains alive (/proc/net/l2cap frozen at RefCnt=3D8,
Wmem=3D8640), and AVDTP Suspend/Close wakes hci_tx_work past the 45 s
HCI_ACL_TX_TIMEOUT, logging:

  Bluetooth: hci0: link tx timeout
  Bluetooth: hci0: killing stalled connection xx:xx:xx:xx:xx:xx

and PipeWire / WirePlumber logs 8x:

  spa.bluez5.sink.media: Missing completion reports for packet (0 suppresse=
d):
  Bluetooth adapter firmware bug?

Clamping hdev->acl_mtu from 1021 to 251 in hdev->post_init for 0b05:1d70
mathematically eliminates dlen =3D=3D 252 (usb_len <=3D 255) across all pro=
files and
codecs.

Hardware & Software Environment
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
- Adapter: ASUS USB-BT540 / USB-BT600 (Realtek RTL8761CU), USB ID 0b05:1d70=
,
  bcdDevice 2.00, USB 1.10 Full-Speed (12 Mbps), EP 0x02 Bulk OUT
wMaxPacketSize=3D64
- ROM version: hci_ver=3D0e hci_rev=3D000e lmp_ver=3D0e lmp_subver=3D8761,
rom_version=3D0,
  key id=3D0
- Flash firmware: 0x719ceee3 (verified identical to ASUS official Windows d=
river
  v1.0.13 / Mar 28 2025 SPI-flash image rtl8761c_mp_chip_upgrade.dat,
  SHA-256 9d09df88a786eaf37257e4167dbec16a8fe36b4ee8c6a1cd9ed26fe37e4adad4)
- Linux firmware: linux-firmware-realtek 1:20261224-3
  (Note: rtl_bt/rtl8761cu_fw.bin is truncated at 252 bytes upstream; filed =
as a
  separate linux-firmware bug report)
- Kernel: Linux 7.4.0-6-cachyos x86_64 (CONFIG_HZ=3D1000)
- Userspace: bluez 5.88, pipewire 1.6.12, wireplumber 0.5.21
- Remote peer: Apple AirPods Pro 3 (bluetooth:v004Cp2027d242F), A2DP Sink A=
AC
  48 kHz VBR
- Power management & BLE ruled out during capture:
  - btusb.enable_autosuspend=3DN, /sys/bus/usb/devices/1-10/power/control=
=3Don,
    power/autosuspend=3D-1
  - WirePlumber session.suspend-timeout-seconds=3D0
  - Zero BLE scanning (Discovering: no, all BLE monitor apps closed)

btmon Capture Evidence (100% Deterministic, p < 10^-13)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
A continuous 946.813 s btmon capture (88,782 records, drops=3D0) was record=
ed
leading directly into a stall (frozen /proc/net/l2cap at RefCnt=3D8, Wmem=
=3D8640,
verified unchanged 1 s apart):

- Zero confounding HCI activity across the entire 15m47s capture:
  - 0 HCI Commands
  - 0 ACL RX packets
  - 0 Mode Change / SNIFF / Role Switch / LE Scan / Hardware Error events
- Only ACL_TX (handle 0x0003, CID 0x0e07; 44,382 pbf=3D2 + 7 pbf=3D1) and
  HCI_EV_NUM_COMP_PKTS (0x13, all n=3D1):
  - 44,389 ACL_TX packets captured
  - 44,387 HCI_EV_NUM_COMP_PKTS captured (#7 completed the last pre-capture
    packet -> 44,386 completions for 44,389 captured TX =3D exactly 3 misse=
d)
  - Normal TX -> NUM_COMP RTT: min 1.98 ms, median 5.88 ms, p99 17.29 ms,
    max 39.73 ms

ALL 3 missed completions were the ONLY 3 packets in the entire 44,389-packe=
t
stream with dlen =3D=3D 252 (usb_len =3D=3D 256):

  1) #274   (+2.856 s,   20:01:06.946291) ACL_TX h=3D3 pbf=3D2 dlen=3D252 l=
2len=3D248
     head=3D0320fc00f800070e80e00c8000320000... -> NO NUM_COMP
     (Next TX #275, dlen=3D259, +21.20 ms later -> NUM_COMP in 3.92 ms)
  2) #2209  (+23.506 s,  20:01:27.596732) ACL_TX h=3D3 pbf=3D2 dlen=3D252 l=
2len=3D248
     head=3D0320fc00f800070e80e0104800412000... -> NO NUM_COMP
     (Next TX #2210, dlen=3D274, +21.36 ms later -> NUM_COMP in 3.88 ms)
  3) #88782 (+946.813 s, 20:16:50.903415) ACL_TX h=3D3 pbf=3D2 dlen=3D252 l=
2len=3D248
     head=3D0320fc00f800070e80e0b95802e56000... -> NO NUM_COMP -> EOF / STA=
LL
     (5 credits leaked before capture start + 3 during capture =3D 8 =3D ac=
l_pkts)

Every single other length succeeded 100.00% (44,386 / 44,386):
- Immediate neighbors:
    dlen=3D248..251 (usb_len=3D252..255):  16 /  16 completed (0 missed)
    dlen=3D252      (usb_len=3D256):        0 /   3 completed (3 missed =E2=
=80=94 100% fail)
    dlen=3D253..257 (usb_len=3D257..261):  16 /  16 completed (0 missed)
- Every OTHER multiple of wMaxPacketSize=3D64 succeeded 100%:
    dlen=3D  60 (usb_len=3D  64):   2 /   2 completed
    dlen=3D 124 (usb_len=3D 128):   2 /   2 completed
    dlen=3D 188 (usb_len=3D 192):   1 /   1 completed
    dlen=3D 252 (usb_len=3D 256):   0 /   3 completed  <-- ONLY failing len=
gth
    dlen=3D 316 (usb_len=3D 320):  25 /  25 completed
    dlen=3D 380 (usb_len=3D 384):  30 /  30 completed
    dlen=3D 444 (usb_len=3D 448):  81 /  81 completed
    dlen=3D 508 (usb_len=3D 512): 160 / 160 completed
    dlen=3D 572 (usb_len=3D 576): 169 / 169 completed
    dlen=3D 636 (usb_len=3D 640): 110 / 110 completed
    dlen=3D 700..1020 (704..1024): 112 / 112 completed
- L2CAP continuation fragments (pbf=3D1): 7 / 7 completed (100%)

Because #275 and #2210 immediately after #274 and #2209 completed normally =
over
the air in <4 ms, the RF link did not stall on individual dlen=3D=3D252 pac=
kets --
the RTL8761CU controller specifically drops/ignores usb_len=3D=3D256 (dlen=
=3D=3D252) on
its USB Bulk OUT / ACL RX path without generating HCI_EV_NUM_COMP_PKTS.

Reproducer
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
1. Observed directly via A2DP AAC 48 kHz VBR streaming under `sudo btmon`:
   every dlen =3D=3D 252 packet leaks 1 ACL credit, stalling on the 8th occ=
urrence
   (~15-20 minutes).
2. Derived fast synthetic reproducer (not yet run locally, based on the exa=
ct
   dlen =3D=3D 252 / usb_len =3D=3D 256 wire layout): connect any BR/EDR pe=
er to
   0b05:1d70 under `sudo btmon` and send 244-byte L2CAP Echo Requests
   (4B L2CAP hdr + 4B Echo hdr + 244B data =3D> HCI ACL dlen =3D=3D 252,
usb_len =3D=3D 256):
     sudo l2ping -s 244 -c 10 -t 1 <PEER_BDADDR>
   Compare against `-s 243` (dlen=3D251) and `-s 245` (dlen=3D253).

Workaround Patch (Linux v7.4 drivers/bluetooth/btusb_main.c)
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
The following minimal patch clamps hdev->acl_mtu from 1021 to 251 in
hdev->post_init (which runs after HCI_OP_READ_BUFFER_SIZE) strictly for
0b05:1d70. Because continuation fragments (pbf=3D1) complete 100%, all larg=
er
L2CAP PDUs fragment cleanly at <=3D 251 bytes so dlen =3D=3D 252 (usb_len =
=3D=3D 256)
can never be emitted. Verified to build, load via DKMS on 7.4.0-6-cachyos, =
and
clamp acl_mtu in dmesg (long-duration audio soak test in progress):

--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2961,6 +2961,17 @@
 	return -EILSEQ;
 }

+static int btusb_post_init_rtl8761cu_0b05_1d70(struct hci_dev *hdev)
+{
+	if (hdev->acl_mtu > 251) {
+		bt_dev_info(hdev,
+			    "RTL8761CU (0b05:1d70) fix: clamping acl_mtu %u -> 251 (avoid
252B ACL credit leak)",
+			    hdev->acl_mtu);
+		hdev->acl_mtu =3D 251;
+	}
+	return 0;
+}
+
 static int btusb_setup_realtek(struct hci_dev *hdev)
 {
 	struct btusb_data *data =3D hci_get_drvdata(hdev);
@@ -4724,6 +4735,11 @@
 		/* Realtek devices need to set remote wakeup on auto-suspend */
 		set_bit(BTUSB_WAKEUP_AUTOSUSPEND, &data->flags);
 		set_bit(BTUSB_USE_ALT3_FOR_WBS, &data->flags);
+
+		if (data->udev->descriptor.idVendor =3D=3D cpu_to_le16(0x0b05) &&
+		    data->udev->descriptor.idProduct =3D=3D cpu_to_le16(0x1d70) &&
+		    !hdev->post_init)
+			hdev->post_init =3D btusb_post_init_rtl8761cu_0b05_1d70;
 	}

 	if (id->driver_info & BTUSB_ACTIONS_SEMI) {

Verified in dmesg on 7.4.0-6-cachyos:
  Bluetooth: hci0: RTL: fw version 0x719ceee3
  Bluetooth: hci0: RTL8761CU (0b05:1d70) fix: clamping acl_mtu 1021 ->
251 (avoid 252B ACL credit leak)

Questions for Maintainers / Realtek
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
1. Does RTL8761CU simply require `URB_ZERO_PACKET` on Bulk OUT when
   `skb->len =3D=3D 256` (256-byte USB DMA boundary), or is there an intern=
al
   firmware bug on `dlen =3D=3D 252` (`usb_len =3D=3D 256`) even with a ZLP=
?
2. Does this affect all RTL8761CU / RTL8761CUV PIDs (e.g., 0b05:1bef ASUS
   USB-BT540 and other `CHIP_ID_8761C` / `project_id=3D0x33` devices) runni=
ng
   flash firmware `0x719ceee3`?
3. If a firmware fix exists (note our companion `linux-firmware` report on
   truncated `rtl_bt/rtl8761cu_fw.bin`), does a complete RAM patch resolve
   this, or should `btusb` / `btrtl` carry a permanent quirk?
