Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798071273;
	b=ya0ZKdJzdltZDf41NghRftJT/Wcoecai+NFksPpallHdpon3U+liWRLX58VZWCb/C3AX
	 cEHoq2bkOJieS5afX8C8WMvzzFyeutFZAcY1MbWdFzsf/JGvgpaGVGhLrihaXgEZakB8s
	 wpH4pqz2ZRPtM6/uFnMj69VgqAXJyaYK+aG9JLOjLyVQqwiG181aWilAkGlhNch5q/0gz
	 K/faKk6IkZLpOwZk6trg9lvBLIvFnPbgbPb+1/AckFU7NK9IN9mdYmKpw2blA3ifNyrS0
	 yHe2gWP/lGd4LZKwTnEd7v/huO/jhFtQMo9o1g+Qfph9auLD5wyMC2DgjmXQklDHjzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=IDIxFCJ3Jsr35LoWdiIYMeWoCzUpp3W63Xo08fOh31g=;
	b=Ffs/nMjXvayJz7RsFq61LISzxSMEx78RkIGLYFYDoGuwFT2we3pLruCIMdaMumuOuW+K
	 px/D5qBRmH8C79xd465xw/zv7ugsW51LjFEDnYvW0Da03VtCYcasbAmhr9MeLCssNJvGG
	 5oDSLEZWIRddtf05u0WpYebdZ5OZ9zFkULzFVz3I60c1pDg2sHzmhHkOqSimJj8UyM7YX
	 36HLhbdvFqYG2C4SQfd8+hxsYB0eo8IUHzKc1Vn713FxukBqamtUZPxCLATtwEFkudN9F
	 EX1VQeeBxzFoIkTO9vZJKbp0jm6sXCndR3dhdrmoVeO6qEQXThM12DF9fCb3SxOsd3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWiCz38r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EFF606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 00:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21EFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IWiCz38r
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so2459790a12.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 16:14:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798071271; cv=none;
        d=google.com; s=arc-20260327;
        b=KtIijjpispM8eP3EnzxJ6iiHb8XPol23JEQ6iwZlGh2o7vNhI4w32R+7Dk7yBAdsKe
         FaUR1HMQ7/da2btFk/QhmSEqw4s80GF5W/M3x79iwkF6dbr4dIovjfGYbqSWHe5r246L
         eS6uyjdXDik+ZYXCzxNssDNjJfMgCqrr26ahChENZnAoVM7WEEzomT04IQmTge20mFO7
         MC7xKLugmfumRd0/ilUYTrOUgwiyfTLUXqHefHERYNPmPMPo9qNz0F4kF4CefBnCwyJY
         6ppqNeTkEvCs0Y+o1cjdqn46f0TGPHeeO2Y0Us/4F1WbCBuWnppW26a+cxc+y0QQ25JR
         IznQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=IDIxFCJ3Jsr35LoWdiIYMeWoCzUpp3W63Xo08fOh31g=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=O/C2qyhXsKU2AakD2t/l4ZtED9h6tQeqjSXFuxs7K+E7sL+wG3BUy29BwlCGWhWmTh
         tNrJkaFXm1gNKTdRErsidooHjV3RXNfUd/kHfwbw+WOPEg2vXtkmKnV+N8cPbCf+0bx0
         oTUDKZUqioH+wOz+ntfLmm7CDZppIiIN/pBkisEG8L2WP+i9W8Upsoq1Bpp8UeifRsF0
         o8eNKDoX++xKW/pm/Hj7Wkh6dBUXIjM486lzW6Ozbpp85OPCT9iIcHle+mi96Zq5oYNk
         XmUspE+NTxfYGZ4JWxrU8aIrvb3rAuqkQs3ZxZbNCfis0HhMq9sMk9S/gaiwBE3/3Qo+
         82TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798071271; x=1798676071; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IDIxFCJ3Jsr35LoWdiIYMeWoCzUpp3W63Xo08fOh31g=;
        b=IWiCz38rI3BdhS4K6+Ex5EWij+Si1/8poby4KpQi0Hopp+QZBL1cne7VodgH+F3c4T
         ZHVY3xbuzkxyjRjftO1YjbRzUzdMMdxy0b1nKqmF0Btu7IxEYcilQ5+sv9QP+4kRNyKq
         EBbM6t/r13x7/KinH0p6V6SGKNKAPWDPNpHl3kWdnuWItUoUFkVl+1DENMr7CYK2zjRV
         4reFoakeHvi33UuYQs7K5uUVWZVxrfdMID6PLlic72LiBS3SckWOe9N320X9BCYTZB0H
         7LIDNSq0j9x9lCiuKkaEtDbVAQBG2YobRlgsNuwaYE/gV2+OqlnCegEgmQP4gaOlUoHJ
         wBGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798071271; x=1798676071;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IDIxFCJ3Jsr35LoWdiIYMeWoCzUpp3W63Xo08fOh31g=;
        b=kkVj+JGksaBws58uMB1kgAttZY0+597yVIh4LFeh9TBdLirtmjb4LZOgUYW0WR2Ij+
         /nYL1e4aYjZYZIZY9uphuS9dFsOLudpiD1c2eOcgmRDKycJ6wNqdyefDEySib+EN752V
         Fp/RbZWhfSXwk5GF8MxNhVkv/Bh5HkKhZGBqaJVwyZMzkX69CF6d+Zy5BCWicfESF/3P
         EHaxz8VyKOa9sR+5kHelaUIEbTL0SlwDjLVl8SzPiKs6RVTaes0gcBmBa1cUclfq/CpF
         p9ZNgaVnJ+tmoctKoDUT9Bscz8ILdiiXCWR/bMRdVsNRxIA7v8epqInpm8D8HPB3PZ/M
         fmcg==
X-Gm-Message-State: AB4q+uH9qp8XmPabargbqMCiuQMP/vyrnAeXi8rGnNz4eFMkygqmcJKc
	aPwip8UN0TLxk9na0LwdNocbAFK8Wd1ORhmBfGiuI6fUJzwPrbKk2KgHwYIrHtgzxu/zXltzaR1
	+83qx4cS3LBah9zzd7rJpUC0M5/f3817fC+hS
X-Gm-Gg: AZFdTZfbqPbl8nGHQ4YXTG2/2eCEbK515rnDbN89rbNaSR5B29kl98ISgSuiVYk7AMl
	+HN/WthhmMaAoPaB54FODXBcjjIzvMLEIyvNhk2Nk4lud9XZQXxvdS14zt7xZYysosmsUZrbjYJ
	H3c9ppumU9XMJ6JeNIMoDkP4VRit/OzJCw9JbwEv8i+xAeu9hgooX2NC9z0F57iChN6RsW4DjRa
	+hZpgqa39q2iNw4cx0Oomu68znwZTHr+Pi7JLc5tYFy4sxYcqZc1hnclZ8uvkLdVwKCtxPbXzZA
	RKC//1Xq41VNZppTXyOLH9l/HeRiNBV9uDApBKSizIOIzXOyUT9h4J/8wWyPgzX1q5RG5pldjH/
	+7HouflJLCUSB6XCTSqjKMSSLLT5GVINnL16NizROi/84MHYdPvoWcx3HH83pYlBRUppKDnkh/q
	+4Ruzqd/PY8wuJ1jgJCGiYC8isO2rCju38/IBAlBhkNUDrsX++cz86aV2e9/6sJH1Hxp+z8dQDr
	X8ZUII4qYvZTvev
X-Received: by 2002:a05:6402:4492:b0:6d5:fd9e:bf1e with SMTP id
 4fb4d7f45d1cf-6d5fd9ec030mr354250a12.14.1798071271041; Wed, 23 Dec 2026
 16:14:31 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Shubh Panchal <shubhkp28@gmail.com>
Date: Thu, 24 Dec 2026 11:14:19 +1100
X-Gm-Features: Aa3M54raHMFqmZ46EvtHwctwbbi1Unz638qmlucqgqabJNbH0RINoS7-qKmcjCY
Message-ID: <CAL5LVLX+oKJssTbtHCrWOywGWX7EKm+OvbjqQh3w=2GY-LKirw@mail.gmail.com>
Subject: [BUG] Bluetooth: Realtek RTL8852BE-VT (0bda:b86a) serializes
 equal-interval dual-LE links to 40 ms events
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

I am reporting an equal-interval multi-link LE scheduling issue on a Realtek
RTL8852BE-VT (USB 0bda:b86a) controller with firmware 0x06ebc65f.

Product:  Realtek RTL8852BE-VT combo (BT USB 0bda:b86a, Wi-Fi 10ec:b520)
Firmware: 0x06ebc65f (rtl_bt/rtl8852btu_fw.bin; version bytes 5f c6 eb 06
          at offset 0x1f475 of the decompressed linux-firmware payload)
Host:     CachyOS Linux 7.3.3-1-cachyos (x86_64), HCI 5.3, BlueZ 5.88,
          PipeWire 1.6.11
Note:     bluetooth.ko is locally rebuilt for 7.3.3-1-cachyos with the
          L2CAP LE Flow Control Credit ident-0 fix (upstream
          215f422f72f0) so single-link ASHA does not hit that separate
          stall. CE length 3.75 ms / DLE 251 below were applied through
          raw HCI commands.
Date:     23 December 2026
Status:   Reproduced. None of the settings tested below altered the cadence.
          Workarounds are a second controller (one link per adapter) or a
          different controller (Intel AX210 is reported working for dual
          ASHA in artu72/asha-binaural-linux).

Summary
When acting as central for two Bluetooth LE connections that both use a
20 ms connection interval, the controller serializes them into alternating
20 ms event slots. The two link anchors remain ~1 ms apart, but each handle
receives an event only on alternating 20 ms ticks, giving a 40 ms per-link
event period.

With LE Data Length Extension (DLE) 251 active, the controller completes
two ACL packets in each event (reported as two Number-Of-Completed-Packets
events ~1 ms apart, each with num_completed=1). Average throughput is
therefore full (~50 pkt/s per link), but delivery is in two-packet bursts
every 40 ms instead of one packet every 20 ms.

This causes continuous audio on a cochlear-implant ASHA processor to stutter
while a hearing aid remains clean. In a 10 s 440 Hz dual-tone test, both
senders reported 500/500 host-side writes and dropped=0; one listener heard
the CI as audibly non-continuous and the HA as clean.

The controller is otherwise healthy. This appears to be an equal-interval
multi-link scheduler limitation or bug in the controller firmware.

Environment and peripherals
- Controller caps: 251-byte LE ACL buffers x 8, LE 2M PHY,
  DLE 251 / 17040 us, LE central
- Captures: raw HCI + btmon -I -w
- CI: Cochlear Nucleus 8 (CP1110), ASHA (0xFDF0), Side=right,
  Delay=100 ms
- HA: GN/ReSound XF788-DWC, ASHA (0xFDF0), Side=left, Delay=206 ms
- Relationship: different HiSyncIds (two independent ASHA transports,
  not a binaural pair)
- Link config: 20 ms interval, peripheral latency 10, supervision
  timeout 1 s, CE 3.75 ms, 2M PHY, DLE 251
- Packet sizes: 161 B ASHA frame (1 B seq + 160 B G.722) ->
  163 B L2CAP CoC SDU (+2 B SDU length) -> 167 B ACL payload
  (+4 B L2CAP header) -> 171 B HCI ACL packet (+4 B HCI header),
  sent at 50 pkt/s per device.

Expected behavior
Two central LE links configured for a 20 ms interval should both be served
within every 20 ms interval (for example by staggering their anchors so both
receive a 20 ms cadence rather than alternating every 40 ms). A 171 B ACL
packet at 2M PHY is ~0.7 ms on air, well within the configured 3.75 ms CE;
the observed serialization is therefore not an airtime limit.

Actual behavior
- On two equal 20 ms links, the controller alternates a single 20 ms event
  slot between handles. Each handle receives an event only every 40 ms.
- With DLE 251 active, each event completes two ACL packets. NOCP events
  arrive in pairs ~1 ms apart per handle, each with num_completed=1.
  Average rate is ~50 pkt/s per link, delivered in two-packet bursts every
  40 ms.
- Each ASHA peripheral returns +2 L2CAP credits every 40 ms (once per
  40 ms event) rather than every 20 ms.
- With DLE 27 explicitly confirmed on both links, only one ACL packet fits
  per event; rates drop to 14.3/24.6 pkt/s, credits fall to 100/80 ms, and
  25-frame sends take 2.98/1.35 s. This DLE-dependent drop is an expected
  fragmentation effect, included only to distinguish it from the DLE 251
  scheduler behavior.

Measured evidence
1. Equal 20 ms links, DLE 251 (full average rate, 40 ms paired bursts)
   - Short 25-frame run: both links 25/25 in 0.48 s, gaps=[].
   - Long 11.3 s saturated run: 560/554 packets; 49.6/48.9 pkt/s;
     credits median 40 ms (+2 per event).
   - NOCP pairs ~1 ms apart per handle every ~40 ms (num_completed=1).
   - Phase separation between handles: ~1 ms (0.72-1.48 ms observed).

2. 10 s 440 Hz dual-tone listening test (CI stutters, HA clean)
   - Config: 20 ms / latency 10 / CE 3.75 ms / 2M / DLE 251;
     CI volume 80, HA volume 51.
   - Both senders reported 500/500 host-side writes, dropped=0,
     elapsed=9.98 s.
   - NOCP rates: 49.8/49.4 pkt/s; credits every 40 ms.
   - CI sender: retries=61, max_gap=80 ms, early cluster of ~40 ms
     gaps; max NOCP gap on CI handle 118 ms.
   - HA sender: retries=1, max_gap=28 ms.
   - Listening result (one listener): CI audibly non-continuous; HA clean.

3. Equal 20 ms links, DLE 27 (one packet per event)
   - LE Data Length Change confirmed on both links.
   - Rates: 14.3/24.6 pkt/s; credits 100/80 ms.
   - 25-frame sends: 2.98 s (CI) / 1.35 s (HA).
   - Max NOCP gap: 199/79 ms.

4. Unequal interval control test (20 ms + 25 ms, DLE 251)
   - One handle updated to 25 ms (confirmed via LE Connection Update
     Complete); the other stayed at 20 ms.
   - Over 13 s, both links sustained 50.1/50.0 pkt/s (650 packets each).
   - 20 ms handle: median NOCP gap 19.9 ms.
   - 25 ms handle: median NOCP gap 24.9 ms (plus extra NOCPs compensating
     for the longer interval).
   - A 25 ms interval is not usable for ASHA, and a later attempt with the
     HA link at 25 ms stalled that sender after 54/500 frames while CI
     still logged ~40 ms gaps.

Ruled out
- Radio bandwidth/airtime: a 171 B packet at 2M PHY is ~0.7 ms.
- DLE as the sole cause: DLE 251 reaches ~50 pkt/s but retains the 40 ms
  event cadence and CI stutter.
- Host scheduling / BlueZ / kernel L2CAP: single-link streaming runs clean
  at 50 pkt/s for a full 449 s song (22,450/22,450 frames, zero drops)
  with the same sender and kernel. An earlier L2CAP ident-0 credit issue
  was fixed and verified separately.
- CE length, latency, PHY, handle order, interval nudges, prefill/catch-up,
  scan, and Wi-Fi state: none of the settings tested removed the
  equal-interval event serialization or CI stutter.

Additional DLE observation
LE Set Data Length (TX octets 251, time 17040 us) sometimes returns Command
Complete with no LE Data Length Change event. While Core Spec Vol 4, Part E,
7.8.33 allows omitting the event when effective values are unchanged, in
some affected runs captures continued to show the one-packet-per-event
low-rate pattern reproduced by explicit DLE 27. Retrying/verifying DLE in
our tuning helper avoids this, but please confirm whether this behavior is
expected or a separate firmware issue.

Additional recovery note
After some failed Acquire()/controller-wedge events, power-cycling the BlueZ
adapter or restarting the host stack was insufficient; a btusb unbind/rebind
reset was required to recover.

Requested information
1. Is equal-interval central LE link serialization (alternating 20 ms slots /
   40 ms per-link events) expected on RTL8852BE-VT firmware 0x06ebc65f?
2. Can a firmware update, vendor driver/HCI parameter, or priority control
   schedule independent 20 ms events on this hardware?
3. Is the DLE application/change-event behavior above expected?
4. If a fix exists or is planned, which firmware version and host
   configuration are required?

Redacted captures are available on request:
- equal_control.btsnoop (20/20 ms, DLE 251, 11.3 s)
- unequal_25_20.btsnoop (20/25 ms, DLE 251, 13 s)
- dle27_short.btsnoop (explicit DLE 27 on both links)
- dle251_short2.btsnoop (DLE 251 short run)
- audio_test2.btsnoop / audio_test2.log / audio_test2_btmon.log
  (10 s dual-tone test)

Thanks,
Shubh Panchal
