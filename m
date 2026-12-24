Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798071950;
	b=LIgLAteih3fmfSbL34nEu1EYTP40h2Jm9bKwICm+H5CBtp/BDHuK/+PI74hp/CoHtaXj
	 VHSnT8DILsDpIYOpXa7+8r7o+gf3Cn7HcDY/BMRKLieAe2P+ZqahijJPMScsf36AxD6u5
	 7uMitg8I5pVj9KU+TSv/OiTaIkk1Q0Ll4O9Bi0fzjuqP2bbOkm8KNpFYwKSqBXbjwazNF
	 dgDXjhdHdAxNN9/dKmj7OkP+of/Aws4LJpAxRWgz1UmsvlxH/6XU3SXiGio3PQvRjrvwy
	 6VxNZ3fAuKRW3fqlMW/gq/02IIXnp5K3fsMAYyxKXbTZF1N+7XJV0iyMCOf3PzIhZQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=k35hqhX9scrB4nC+wALd/vZ/FDTudBEPApYsvmXpDoA=;
	b=1W6WqCRzXMf475c/dJaOQ8zqb3UqLBdx87ttWeZJQD1j23FepEtovPpTR57YK0ooZTVh
	 ZO3JCN4ZzPySFitzkGTTrB79LK7SJJxxaA1bg7NckXUxgaBItM+aQHC07NyHLzvFRRCKr
	 qzrbRlg4DYd6j3j5k4J5+pdp+Hyld7QGpSJ9r1J5FHicuJn+3BOcOmw/DATXfYF6Gn0h/
	 CoJWURaXMrf2tfW2LE5MyfRm26Deh546Ivv9SZjIABDtiGzINqhMIigo6D0wtx5Da4mx2
	 yyCr2XYRECHgXJAX3OmNhmlwVqPOtZ5WjCkfW3xom3sgwe3OVzXGoPZF1ItIEf52WiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2xzF7VR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84B9606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 00:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A84B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K2xzF7VR
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcc8so3232218a12.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 16:25:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798071948; cv=none;
        d=google.com; s=arc-20260327;
        b=UbBiQ0SPn7qS7aAsCugY0hPhb9IkqWyrauKMoIdP59gngLXD+Cez2RysI2dUqFAV+p
         QCbk25xImC5Ww20eVNu+IeSdzf7EEPwFI9SVHQ9NmzabGlNPgct5Pn4ZpnIMsCjPmmrx
         f+yPc/xW0MmBhYBc3LAudSaDqeycuB05NpGr13w4NxzO0J2gt10dhNVYp8TmE2QVx9y/
         YRqcNMNVx0Bofwjg/GinqVjXhD43Y8T4bnZ+ksDXReV5sKswhhOcEtMa+JbEGROzoclX
         A9IAlWGYlXgW0+1Vir0QhopCcMszhwgJikrWRfQHpgNO/Pes1J82e3/WCcGctQWfXIN8
         l8tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k35hqhX9scrB4nC+wALd/vZ/FDTudBEPApYsvmXpDoA=;
        fh=foInhAtySMJUvCPfpK+VDr24I9JiAPDnyMyKE3p0hW4=;
        b=pT2fz7rdPOhUA0KeHdShkmfX00d7KUceww3aSkii1w2BjY04QRLHc6aZXfPPhryRwk
         E3j6FxE0fqHjE170Q7eveOs+AGvw85T8r+Du/as0vQLvjPgyxf7dEOWlvDi64IjhSD7A
         Jjn2+MCgcPrOx87LLWKbrNegfNBTblwW8TSAtuVubwGRwyEWydgPIIAnOMMhpiKgYSsp
         hfyWVJRzcGpA/xefASzDcW0nNiL2CvamxZ6QE4//PC3yOxenFQawFUaa7R6x3I239tA6
         XbsHB2eo7oV493ClDujF8TvFExEKG8R2csmXu7M1n2L+1U9nFduGG1o6fbzkdZEZ+Rj0
         xEgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798071948; x=1798676748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k35hqhX9scrB4nC+wALd/vZ/FDTudBEPApYsvmXpDoA=;
        b=K2xzF7VR3CLvkVzy2BDHwGlhDnnGAUQRfK7NqIxpJI03M/PHL5wvLsmMzINZTZq7bZ
         g8BUyxN0S+82cScU6+mDQFW4wyJjnF4x4elJcZcPGmVICJAzJbH2slptsqjuUgrQWZZA
         OHgPkXHfB+RdPbucbhyvGWwnLOmYa9R/vCcuyZpG0XnWjXIQsHJBRylzNSWtgxF4kikK
         1piqJsy/9as39ZxYyM2snjPfFBPokilixjOZ+tSptpvpgAKWy2m+K6s4Ae2dQVa/fpGf
         sPzgfUyJq571XC1DWL4rWQmq1hczpW0V9U5l1S6TLXkqoJ4N3Em6mS470y2doeQXY/lw
         01KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798071948; x=1798676748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k35hqhX9scrB4nC+wALd/vZ/FDTudBEPApYsvmXpDoA=;
        b=dN/kb838/jRJMRNfyMK1UD0syTDzLU8BGfI74p6JKOk7Ld1j9ZUjeupbHpFBVkeFnJ
         J6prHXdAPLWOJwWOTfRNcLm/1nVKQs6c66zzNAiWWn8HMwkWB4zLDpWduHse2nMmS1UY
         Q8o1zRlRtUlkr0NwTiL6QwLucRoxQt+ahLwm30BAlo8f9zx2IDgFNPkUerknJ1pEEQ1y
         r1E3zbxEmsShyXfp3+05LCI7N8IfcM+b9wrUFf72n3RfvBijaqhy33xaUm7Dz+bxtmjU
         q62rEH6BE5pg8hpng/WH0jAVDgElh16vU5ZpQvijCo67LOCuLysf7FewxOOyBfr4nYdb
         17pA==
X-Gm-Message-State: AB4q+uGnp7I38OGxMN++M+D/811QtJxXgvcVXtWyyOI2yzLjoUT06eJq
	48gn8R0WSBN201U1+9NyDj5Nffk3D0wiZ4ru1Hv3xT9XFZywlZIiTaVVJaTVxs7TFjy7sdxbMgG
	/tW/EuRk6eWN/0/X9ily9Uz9cPyHU69hcp3QuR/g=
X-Gm-Gg: AZFdTZfD0B/204q0T76guqcZ0vNR4BuYD+eKjORC/3n8/B2RNPm8hWwzxZ4etRhncRa
	kytkY/qr/xVlIO4y2avXkJF0dy+dtfe2qTiLqat63UvK3lLZxe6/Lsb48IAhKY6vVxnEA/1+Gei
	GVpFxpVnEitvK3oL8se+mkrvNYQ5pSGAQQcfTClelHd1J6JovOXzAF2jofkJgl7wypZf+drU01+
	kYXi2v5CV6HiSBo74zRNR5eTD9Z/nA3PukUPc3kb1RNB6ZBMLxBn+bI5KlchvogPULMZ6E8Legj
	ub43W89gBYvMr/PM1Ov0Tr8Pu6mFJUTSaYWn7VRCtV1To38Vljti0Txke4I2CpqbRka58T3yvru
	eSVKNC3egPKgiuLphmcpTr77kWI7vhI/CJUwQfEwyCI6dy41YSpFBuaWG3IrnGns5AwQPVpxxPo
	7kDIi2oF3HBUy+5dlPhg8zVKHNv3NoPZmr1gPAnajOrWc0IFjzqmmylagDWFzyjipfzNIJw6btB
	WZzgHg6AnW79Zvs
X-Received: by 2002:a05:6402:2422:b0:6c5:a534:9ed3 with SMTP id
 4fb4d7f45d1cf-6d2ff301f01mr4652491a12.20.1798071947545; Wed, 23 Dec 2026
 16:25:47 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL5LVLX+oKJssTbtHCrWOywGWX7EKm+OvbjqQh3w=2GY-LKirw@mail.gmail.com>
In-Reply-To: <CAL5LVLX+oKJssTbtHCrWOywGWX7EKm+OvbjqQh3w=2GY-LKirw@mail.gmail.com>
From: Shubh Panchal <shubhkp28@gmail.com>
Date: Thu, 24 Dec 2026 11:25:36 +1100
X-Gm-Features: Aa3M54rQDNR3PXCxE2uvnMlss52uNDzeiRrUBK2R4iEXI5RwVF_hg6YWi-DQrtc
Message-ID: <CAL5LVLWm-vr-zd-tfOEaTrOaQhtjiF46n-MaZVTefkE5_4StCA@mail.gmail.com>
Subject: Re: [BUG] Bluetooth: Realtek RTL8852BE-VT (0bda:b86a) serializes
 equal-interval dual-LE links to 40 ms events
To: linux-bluetooth@vger.kernel.org
Cc: max.chou@realtek.com, hildawu@realtek.com, alex_lu@realsil.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

CC'ing Realtek Bluetooth maintainers for visibility on RTL8852BE-VT
(0bda:b86a) firmware 0x06ebc65f.
https://lore.kernel.org/linux-bluetooth/CAL5LVLX+oKJssTbtHCrWOywGWX7EKm+Ovb=
jqQh3w=3D2GY-LKirw@mail.gmail.com/T/#u

On Thu, Dec 24, 2026 at 11:14=E2=80=AFAM Shubh Panchal <shubhkp28@gmail.com=
> wrote:
>
> Hi all,
>
> I am reporting an equal-interval multi-link LE scheduling issue on a Real=
tek
> RTL8852BE-VT (USB 0bda:b86a) controller with firmware 0x06ebc65f.
>
> Product:  Realtek RTL8852BE-VT combo (BT USB 0bda:b86a, Wi-Fi 10ec:b520)
> Firmware: 0x06ebc65f (rtl_bt/rtl8852btu_fw.bin; version bytes 5f c6 eb 06
>           at offset 0x1f475 of the decompressed linux-firmware payload)
> Host:     CachyOS Linux 7.3.3-1-cachyos (x86_64), HCI 5.3, BlueZ 5.88,
>           PipeWire 1.6.11
> Note:     bluetooth.ko is locally rebuilt for 7.3.3-1-cachyos with the
>           L2CAP LE Flow Control Credit ident-0 fix (upstream
>           215f422f72f0) so single-link ASHA does not hit that separate
>           stall. CE length 3.75 ms / DLE 251 below were applied through
>           raw HCI commands.
> Date:     23 December 2026
> Status:   Reproduced. None of the settings tested below altered the caden=
ce.
>           Workarounds are a second controller (one link per adapter) or a
>           different controller (Intel AX210 is reported working for dual
>           ASHA in artu72/asha-binaural-linux).
>
> Summary
> When acting as central for two Bluetooth LE connections that both use a
> 20 ms connection interval, the controller serializes them into alternatin=
g
> 20 ms event slots. The two link anchors remain ~1 ms apart, but each hand=
le
> receives an event only on alternating 20 ms ticks, giving a 40 ms per-lin=
k
> event period.
>
> With LE Data Length Extension (DLE) 251 active, the controller completes
> two ACL packets in each event (reported as two Number-Of-Completed-Packet=
s
> events ~1 ms apart, each with num_completed=3D1). Average throughput is
> therefore full (~50 pkt/s per link), but delivery is in two-packet bursts
> every 40 ms instead of one packet every 20 ms.
>
> This causes continuous audio on a cochlear-implant ASHA processor to stut=
ter
> while a hearing aid remains clean. In a 10 s 440 Hz dual-tone test, both
> senders reported 500/500 host-side writes and dropped=3D0; one listener h=
eard
> the CI as audibly non-continuous and the HA as clean.
>
> The controller is otherwise healthy. This appears to be an equal-interval
> multi-link scheduler limitation or bug in the controller firmware.
>
> Environment and peripherals
> - Controller caps: 251-byte LE ACL buffers x 8, LE 2M PHY,
>   DLE 251 / 17040 us, LE central
> - Captures: raw HCI + btmon -I -w
> - CI: Cochlear Nucleus 8 (CP1110), ASHA (0xFDF0), Side=3Dright,
>   Delay=3D100 ms
> - HA: GN/ReSound XF788-DWC, ASHA (0xFDF0), Side=3Dleft, Delay=3D206 ms
> - Relationship: different HiSyncIds (two independent ASHA transports,
>   not a binaural pair)
> - Link config: 20 ms interval, peripheral latency 10, supervision
>   timeout 1 s, CE 3.75 ms, 2M PHY, DLE 251
> - Packet sizes: 161 B ASHA frame (1 B seq + 160 B G.722) ->
>   163 B L2CAP CoC SDU (+2 B SDU length) -> 167 B ACL payload
>   (+4 B L2CAP header) -> 171 B HCI ACL packet (+4 B HCI header),
>   sent at 50 pkt/s per device.
>
> Expected behavior
> Two central LE links configured for a 20 ms interval should both be serve=
d
> within every 20 ms interval (for example by staggering their anchors so b=
oth
> receive a 20 ms cadence rather than alternating every 40 ms). A 171 B ACL
> packet at 2M PHY is ~0.7 ms on air, well within the configured 3.75 ms CE=
;
> the observed serialization is therefore not an airtime limit.
>
> Actual behavior
> - On two equal 20 ms links, the controller alternates a single 20 ms even=
t
>   slot between handles. Each handle receives an event only every 40 ms.
> - With DLE 251 active, each event completes two ACL packets. NOCP events
>   arrive in pairs ~1 ms apart per handle, each with num_completed=3D1.
>   Average rate is ~50 pkt/s per link, delivered in two-packet bursts ever=
y
>   40 ms.
> - Each ASHA peripheral returns +2 L2CAP credits every 40 ms (once per
>   40 ms event) rather than every 20 ms.
> - With DLE 27 explicitly confirmed on both links, only one ACL packet fit=
s
>   per event; rates drop to 14.3/24.6 pkt/s, credits fall to 100/80 ms, an=
d
>   25-frame sends take 2.98/1.35 s. This DLE-dependent drop is an expected
>   fragmentation effect, included only to distinguish it from the DLE 251
>   scheduler behavior.
>
> Measured evidence
> 1. Equal 20 ms links, DLE 251 (full average rate, 40 ms paired bursts)
>    - Short 25-frame run: both links 25/25 in 0.48 s, gaps=3D[].
>    - Long 11.3 s saturated run: 560/554 packets; 49.6/48.9 pkt/s;
>      credits median 40 ms (+2 per event).
>    - NOCP pairs ~1 ms apart per handle every ~40 ms (num_completed=3D1).
>    - Phase separation between handles: ~1 ms (0.72-1.48 ms observed).
>
> 2. 10 s 440 Hz dual-tone listening test (CI stutters, HA clean)
>    - Config: 20 ms / latency 10 / CE 3.75 ms / 2M / DLE 251;
>      CI volume 80, HA volume 51.
>    - Both senders reported 500/500 host-side writes, dropped=3D0,
>      elapsed=3D9.98 s.
>    - NOCP rates: 49.8/49.4 pkt/s; credits every 40 ms.
>    - CI sender: retries=3D61, max_gap=3D80 ms, early cluster of ~40 ms
>      gaps; max NOCP gap on CI handle 118 ms.
>    - HA sender: retries=3D1, max_gap=3D28 ms.
>    - Listening result (one listener): CI audibly non-continuous; HA clean=
.
>
> 3. Equal 20 ms links, DLE 27 (one packet per event)
>    - LE Data Length Change confirmed on both links.
>    - Rates: 14.3/24.6 pkt/s; credits 100/80 ms.
>    - 25-frame sends: 2.98 s (CI) / 1.35 s (HA).
>    - Max NOCP gap: 199/79 ms.
>
> 4. Unequal interval control test (20 ms + 25 ms, DLE 251)
>    - One handle updated to 25 ms (confirmed via LE Connection Update
>      Complete); the other stayed at 20 ms.
>    - Over 13 s, both links sustained 50.1/50.0 pkt/s (650 packets each).
>    - 20 ms handle: median NOCP gap 19.9 ms.
>    - 25 ms handle: median NOCP gap 24.9 ms (plus extra NOCPs compensating
>      for the longer interval).
>    - A 25 ms interval is not usable for ASHA, and a later attempt with th=
e
>      HA link at 25 ms stalled that sender after 54/500 frames while CI
>      still logged ~40 ms gaps.
>
> Ruled out
> - Radio bandwidth/airtime: a 171 B packet at 2M PHY is ~0.7 ms.
> - DLE as the sole cause: DLE 251 reaches ~50 pkt/s but retains the 40 ms
>   event cadence and CI stutter.
> - Host scheduling / BlueZ / kernel L2CAP: single-link streaming runs clea=
n
>   at 50 pkt/s for a full 449 s song (22,450/22,450 frames, zero drops)
>   with the same sender and kernel. An earlier L2CAP ident-0 credit issue
>   was fixed and verified separately.
> - CE length, latency, PHY, handle order, interval nudges, prefill/catch-u=
p,
>   scan, and Wi-Fi state: none of the settings tested removed the
>   equal-interval event serialization or CI stutter.
>
> Additional DLE observation
> LE Set Data Length (TX octets 251, time 17040 us) sometimes returns Comma=
nd
> Complete with no LE Data Length Change event. While Core Spec Vol 4, Part=
 E,
> 7.8.33 allows omitting the event when effective values are unchanged, in
> some affected runs captures continued to show the one-packet-per-event
> low-rate pattern reproduced by explicit DLE 27. Retrying/verifying DLE in
> our tuning helper avoids this, but please confirm whether this behavior i=
s
> expected or a separate firmware issue.
>
> Additional recovery note
> After some failed Acquire()/controller-wedge events, power-cycling the Bl=
ueZ
> adapter or restarting the host stack was insufficient; a btusb unbind/reb=
ind
> reset was required to recover.
>
> Requested information
> 1. Is equal-interval central LE link serialization (alternating 20 ms slo=
ts /
>    40 ms per-link events) expected on RTL8852BE-VT firmware 0x06ebc65f?
> 2. Can a firmware update, vendor driver/HCI parameter, or priority contro=
l
>    schedule independent 20 ms events on this hardware?
> 3. Is the DLE application/change-event behavior above expected?
> 4. If a fix exists or is planned, which firmware version and host
>    configuration are required?
>
> Redacted captures are available on request:
> - equal_control.btsnoop (20/20 ms, DLE 251, 11.3 s)
> - unequal_25_20.btsnoop (20/25 ms, DLE 251, 13 s)
> - dle27_short.btsnoop (explicit DLE 27 on both links)
> - dle251_short2.btsnoop (DLE 251 short run)
> - audio_test2.btsnoop / audio_test2.log / audio_test2_btmon.log
>   (10 s dual-tone test)
>
> Thanks,
> Shubh Panchal
