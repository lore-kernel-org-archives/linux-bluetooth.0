Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797137180;
	b=rrQ8iU4+oG+QevGzbkXsEBf3PX6iHlG8O6yoDUblJTAubB38vq6NM9W3Os/EXdAEsOXp
	 pb7DonFWxleNQ9QliR+lwMFZ6sHg460blhlcrVlCpk1pWJCO48drr91rNNEv7VeB1ViuV
	 jtgqdr8gpO92BEBn9jM0eKe8JdhHIidDmqpDVIxK2bVk23Fisg6cQe0JPlNe+S5/apoCJ
	 1yibTt+C/8ks/QT4ZrQdj+oCDhsfxIBFdGrIFhwTFvyYm1I6pNdjB25lSv89S3QqyYyME
	 Bq3f9fbCp2Uc1nJ4bc5ZlpineMNPic3oldKs9cEcXKWr7suVSgXXipssM6tHKGGsFkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797137180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=N7vZEkv244VYK3zqH4EMBVosgIOtW2sr7NUUFW/I8jk=;
	b=ZfB2Aouz8DUoNoFhadqPUCW6bPWsGYCSdxWmRRXrm5QvJKbIJ858pDNoyKnupIXV9efE
	 Wc3dUD7O5cXiZDlN82LCODMHVZCtutX+nr8uYqbbaFh0DnIQS+mb8ZuW/Ty6c029JbMkS
	 KXtL2013Zn93Ka4b2UJnJfnm6TbsU8T8CJ8D41suLY/LE6X6P7uc0elqeL64kDb4cnjE8
	 lTPpM6BIRvCneXemZmSEsfNhpWZWy3gjd/yoYcpwrd6x+EjDXIdFHEG3+gY/3TfKFwSwu
	 aiyJzp9fXHVCHzn+R+88l9WpUOoonP3tgJrTrPvVi1Aq4EK50B38crG9/nXBPOLx7sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4jDB8SH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB613606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 04:46:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4jDB8SH
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c2fa8129ccso1615110a12.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 20:46:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797137178; cv=none;
        d=google.com; s=arc-20260327;
        b=Vw9hFbnC7LUaMqdWeNxcHk6UQD3MInzJGua2Cq7YmprGpQKzrq01Q852j7pPghbx4B
         TFJtSFBPjTSBwul662eOGdKICekQIWKWn7tL2+r+7W+x11tvjyfVvR1gct2asRIMt4y2
         WjubbBIkAmnww5naD6UK9LonTTajLCMN206gtGexWtnpgT1kzewUzmCjWL9MguixPJYh
         QFaXPyMipuJyVjmK6sH7nda11ZpxTetGi9d/IAfQ41GJgq+plChaPlSGdUUaU8WqgXKx
         f/IVBDK/KiwrKQREkHcnGotd3YDD/FBTAOLtOHNNsMez8/+QncL4k464Hm2qlpzFbx+D
         NlLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=N7vZEkv244VYK3zqH4EMBVosgIOtW2sr7NUUFW/I8jk=;
        fh=NYP3Cn+fI06ndaiEoVdXF/QuQNLp8DSDd38wYL8YfkQ=;
        b=iTWyo6GjH4OyU8O6wfkt6xQkqm/hqerVljWdy4udkREyMEcZi+1aR8OLtd/zc3pvEn
         n0tArWD5/z6pdhZZLU2KoKFHs0GifsmIg5UVyPrXg20kyeRLqoz2HxckdVAaBtYfvINq
         1ruBtsHRLVRcdJtAJbT3Wp6QiLDML3kAC0le4HHlxndIM3gVwCbf6jRjfhnODj3q4Mda
         YsnJjNks1L68kP0ybcfc9bqK/5gj3MdWpzk5eeJsN5CaqJVG0S3q+9bcJZto8c6ySuMh
         favjgzM0+AzjetdZAr41daRkDWM+Hv37DYIgBCTTRANzPKrGR3rF2pcBzIHNFlJzj2xO
         6q1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797137178; x=1797741978; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=N7vZEkv244VYK3zqH4EMBVosgIOtW2sr7NUUFW/I8jk=;
        b=C4jDB8SH2vTpxfE44fu3x/tK2fwrVztWMMpk6Pb93WGRkEOLq9rL1KCCnMtCAP+PZQ
         DoavP8gI1nnyg3TFrY7Bs4DcOdeeVMGneZNQ19nRV5cU7lCroHawT8FIv4RiTDHf6ob+
         GYL+4mr/nr+aC5fLwXR4CjL4yAOxDUiRG5omQqLoqDYtE1QO41a+hZ55XWe4AKBOPi3h
         BU0mhjXIZFCsWyJdxDsCNee3eTY1ap608HA0eI+qsuwhyfQsL5c23vZjk5CeNJY73CuZ
         URajmiJ1kAN70MP83ETxVLFSPEGbZmeFni2yCjfES3kynsRdk340nJaed7b7npPzGZ7X
         QWcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797137178; x=1797741978;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N7vZEkv244VYK3zqH4EMBVosgIOtW2sr7NUUFW/I8jk=;
        b=DeV5D8F59erAB1/Ay3aRoJfx0EbEvLIjQK+Ixd7BjnBOepMYAphDnnCTEg2iRc9um6
         lxZXCQ0KzVxP/Cv6KdEq9il4U8WYHao+MQSyTiFjR6WgLrmT5fct9u0wvCjZQiSrOE5P
         PaBoprVvhXWKe6P72IuTtGreTe7fWQcDhEP8BrDRAQQ8ctMjr/N3vdSvvvvKC404E6GF
         2K7K7YwfGkvS3phQxSgDI8hI3hDP3bzDXrR4pAqn6L79V3IQ01iVEU0vuLGynSuNY/UH
         ggXqYRE7RRUjT1htwsJztjkbMmvxmx7wOnTSB5qYICwQ4wSAmewOytwqsLB7rZYdqYnw
         IJuQ==
X-Gm-Message-State: AB4q+uGSI8D8Varq91DxggYwcVSSz9XZ6VL3s87ZJ0VGlmmT8DGP9xZr
	/N4H1SIQFE24qPhcm3mA5437Yf0T8+aV8Tzg3fpvIK7gPAIh9E2FIEH9jDgNATzwQ2+qdVZxMJ+
	ZDY8ZB0cXQ/L5T/5Dz4wbODIByFMCT0dwpaCiNfQ=
X-Gm-Gg: AZFdTZecJqgyVljNmljMO6XZH32CjHYjVrNR5ey/Y3DupBG0dbC+0hXsbfDILTYAN/N
	209SawkopFb0sA1ICKPt36gHsDcDvxbtKcvBjCvOIWQECZx+daj9FzWDl7P5TN+AikFN1KBUGcL
	8Q6/E3k1p6FRPd7y1rRSJ8F2sBov+ktgbBQEbGCw1UEerxN7grXGJC37ejLHz4zoLryn51qR04Q
	0XiwtWjXcvc/68IyszUMu+ioy/N38hSDF8xDeCfmT+8RTzM8Dh9lzDUC9snRXZA4ddFRXfNBf+p
	4TFf1jmYko+WZ2Bn04kfWWq1pWRsMjptDzj4uPTAGZxLfDOjvYbDFlCXwj1/nq4cYWEMY//zFou
	r+4kEbEDV6/2hpRXkFv/n4jppeHuNIkqqS2Pt5us=
X-Received: by 2002:a05:6402:518d:b0:6ba:4be1:9698 with SMTP id
 4fb4d7f45d1cf-6c36bacfd9emr1538812a12.7.1797137178149; Sat, 12 Dec 2026
 20:46:18 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: varun bakshi <bakshi.varun91@gmail.com>
Date: Sun, 13 Dec 2026 12:46:06 +0800
X-Gm-Features: Aa3M54rIUjFiaO8ujZ_N9ie-FNunymtO1f4qmIFLiN5Aa84xk77LABKrPcbgRko
Message-ID: <CAKE0Y7Kui89JH1QVZO5H65xd6Tg3yKYhZgco42C5gitFiEBasg@mail.gmail.com>
Subject: [REGRESSION] rtw89: RTL8852BE-VT: Bluetooth A2DP link stalls/drops
 while Wi-Fi is on (v7.2 -> v7.3)
To: linux-bluetooth@vger.kernel.org, linux-wireless@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi all,

I'm seeing a similar issue to the one discussed in this thread
https://lore.kernel.org/linux-wireless/beb5ca62ddaf4c77866056ec8c344a36@realtek.com/

I have measurements from an HP laptop with the same RTL8852BE-VT and
firmware. I sampled rtw89/btc_info alongside HCI events with a local
monitor. I've included a redacted excerpt below. I also saw failures
on 7.2.15, so I can't confirm the 7.2 to 7.3 regression.

With AirPods Pro playing a local file over A2DP AAC and Wi-Fi on 5 GHz
, all eight ACL transmit slots fill and HCI Number of Completed
Packets events stop for the headset. In one stall without discovery
the controller disconnected after 57 s (LMP Response Timeout, 0x22).
With Wi-Fi off, all 36,104 packets completed over 770 s,. I've also
seen drops on SBC.

I compared two discovery modes on successive stalls in one AAC run.
Discovery was off before the first stall. After 300 ms with eight
packets pending, I requested BlueZ discovery and checked the HCI
commands and status. Times are relative to each MGMT Start Discovery.

  Stall 1   BR/EDR only   First completion after 10 ms
  Stall 2   LE only       Scanned for 2 s, no completions for 3 s
  Same stall, combined    First completion after 25 ms (19 ms after
                           HCI Inquiry)

All 10,805 packets completed on the original link. This was one
ordered comparison. Spontaneous recovery remains possible.

In a separate AAC run I sampled the afh_update bit in btc_info 22,997
times over 1,174 s (median interval 51 ms). The AFH counter advanced
by 499. Of 75 observed sequences with the bit set, 73 were single
readings. The two longer sequences coincided with the two stalls.

  Timing                                         Stall 1    Stall 2
  Last clear vs first outstanding ACL send      -30.8 ms    -1.0 ms
  First set vs same send                        +20.3 ms   +50.1 ms
  Span from first to last set sample              463 ms     422 ms
  First completion after combined request          28 ms      25 ms

In both monitored runs the coex action stayed WL_5G, antenna path FDD,
and the Wi-Fi scan counter didn't change. USB stayed active with no
increase in runtime_suspended_time.

  HP OmniBook 5 16-ba1xxx, Omarchy 4.6.1, 7.3.6-17-omarchy
  Wi-Fi 10ec:b520, subsystem 103c:88e9, rtw89_8852bte, FW 0.29.122.3
  BT USB 0bda:b86a, btusb/btrtl, rtl8852btu_fw.bin 0x06ebc65f
  BlueZ 5.88, PipeWire 1.6.12, WirePlumber 0.5.19

Is there a controller counter that distinguishes a pending AFH map
transition from a stale status report? Which trace would help explain
why completions resumed just after Classic inquiry?

Selected events from the first AAC comparison (2026-12-12, UTC+8).
Times in ms from the eighth outstanding packet in each stall.
Discovery masks 1, 6 and 7 mean Classic, LE and combined.

Stall 1  /  queue full at 2026-12-12T14:22:44.449+08:00
       306.72  MGMT Start Discovery, mask=1
       307.09  HCI Inquiry
       316.84  First packet completion on original link
       753.78  Fresh media packets completed on original link

Stall 2  /  queue full at 2026-12-12T14:24:33.014+08:00
       304.67  MGMT Start Discovery, mask=6
       308.39  HCI LE extended scan enable=1
      2311.90  HCI LE extended scan enable=0
      3305.50  MGMT Start Discovery, mask=7
      3309.43  HCI LE extended scan enable=1
      3311.54  HCI Inquiry
      3330.30  First packet completion on original link
      3702.36  Fresh media packets completed on original link
      5318.41  HCI LE extended scan enable=0

Selected btc_info fields from the same discovery comparison.
The offsets use the same time origin as the HCI events above.

  Stall   Offset ms    afh      bt_info.raw_data
    1     -911.82     1385     49 00 c9 00 04 7f
    1     +220.32     1386     49 00 d0 00 06 7f
    1     +317.28     1386     4d 00 ce 00 04 7f
    2     -590.32     1422     49 00 c6 00 04 7f
    2     +220.31     1423     49 00 ce 00 06 7f
    2    +3225.57     1423     01 00 cd 00 06 3f
    2    +3330.83     1423     01 00 cd 00 06 3f
    2    +3702.80     1423     4d 00 cd 20 04 7f

I have additional time-aligned btc_info and HCI logs available and can
provide further redacted excerpts on request

Regards,
Varun
