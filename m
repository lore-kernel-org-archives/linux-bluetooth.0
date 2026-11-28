Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795876198;
	b=Xp0RJ1//nbv4Ew5HVdOaE/T2Pk8ZEIK3sAkDXeOU9dNcLqEtbZOaLcEObR9Wba9Ij4bI
	 RVaP5VQ/n3srwYDeAovTl3NMxkhVro9OiV1sjDfdGlNz8n6dwnO58s363tv2rSvYo8FEe
	 DLg89xDzSqCNl0R0nCeU4BgDjg+/oZG+je60EDynOArwMLDUx45mP1VejJMN25xGC35Va
	 l9N6x78YI5POveuqskq0LitEUrbqre31jdPaTvOYon5V+fjv08B8CyHUFXJNuM+xeMIgZ
	 hgxsT0ErrcpjvWLCdCW15eKmNg12/5UNC2xQQmIo9sZlxoolwjLi+0nq2npUBI42G9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795876198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=5B13V2YXXkVtRf3HCEgmAhJNb1g7DK9Z55mEqOFi1HQ=;
	b=RsO9+cWZKwTZPjmxGZbTL8vyhxSgZvQomTpLw2FOpuK7wKGQn20YxxnKAECdZsgAm1PS
	 Jv3huRSiv0+O1pnDTL2nMmELtdNm4CM505kMajwaXCyb2whzS+hk6HNOgqayx/E5W9Tw7
	 6t8ptuOkNnUxiJmZ9vsAavMSP95QigNQGL4Cn0leJfS38Q746G9f19p1posfYkVDX7HM3
	 bPrvH6FS1EDDp7LwMRxFTagEaaoB0/pwet2mJPE+WQI6Cs8vwaxyaWMZMpmegVIUx2iYg
	 E/2FDtHBNXAIGw11RWIabVTOMNttn2jPd7ihSiq+J7vqGJuAgA05fkAEh4JmCDRyJbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVGI7WDD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9374606A323
	for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 14:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9374606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oVGI7WDD
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so5780532e0c.2
        for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 06:29:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795876196; cv=none;
        d=google.com; s=arc-20260327;
        b=ccy+laRf2Bk4wfcaFh1lTxFkEYIlRgit4EDYEsvwc1tNREvRUBL1yBMqAbTLFrHulP
         lrNkFsRXOAxh+QjSwIzW15tuAp5qXgh+oXLQ6xmaqEldZtL3yfSPFLikKJ5kbfmrBkKv
         AneXVuSrcjp+bDAVHDPhM4AOrM1zWKN1unMsYwpsBaBdb6jXNoCXkpZYuaUNfkzdLCG1
         fqCgOUQcoJuwZ32CsfWFS5QJBfE9MetfsBoGYtoVS9TxPoARanvN/dBGvC1RumJ3nvis
         zyjNXySnagcww01VhVF2+ovV7ccx0mv0Mjz5h2VqYU0d5c/TwwBxkfwk0ovlldqbcU+h
         qaSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=5B13V2YXXkVtRf3HCEgmAhJNb1g7DK9Z55mEqOFi1HQ=;
        fh=ZIAa/8+fwGU4J+RfMmTOlTwNoQlxRh4+5tFqMYWM6oo=;
        b=GMqs3lWZgcHgzdbsiEXYQk7QVr73/PCv8H3tgWXee/oJ1A0L3mxVGAt5XaMoICWh2X
         AUsvvCgSvD/w78/D3N42/tMXnWvG0nDKJqQ9K9yq5HOnrtaKTrg4yUYvOcjewHFBjX3T
         8U5LppyIvI4YD9f0lyWI8eEUjzsCCXUa+AKqHv1wQxVBYexc/zXJ5aaIvMYhvS5N40RS
         gzDtwf/dNgnib6Up+Bn/asQhL2y2EPG5ZFjFgu0ejN6qC0N2UMzZoVkKID9vJmnt0gxs
         pjHfQv9MPlD6MjNdJDsQ8oGfhbZwlxkQexJWK3ZfI6peIVTq2F1z8XEai15qwbJbOEl1
         1o1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795876196; x=1796480996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B13V2YXXkVtRf3HCEgmAhJNb1g7DK9Z55mEqOFi1HQ=;
        b=oVGI7WDD8jkHCIOuf+mbfqPbw/FbvBCOSxj3DJdGRnIOOqq9qev6yjPflpDiYNi0FP
         CruxzFqMoedQD0wW+r+hov/P24J+sNKxXODfZTnK+w0xQT6bHt+ofaV0JB9tBHGjO3L8
         oea5tivOv5VuRuW2WM0y9BJQTyJHlCqsAWNdf4SIZxRL4MAyL0zXkgaKtpnIEOUhr9cj
         ErvuyWFgeAi9BueTz5FL/HzBd7SrKktE1ALiEmgFhvi8wb859ycxyheo4PoonJ01Qyew
         enSnDQ/U9pUEQy1LzlpXWQdPW5RgR4iZThahRt2X0RhcohoZ5u2gBMSRZqT8G71kMy3x
         jqlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795876196; x=1796480996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5B13V2YXXkVtRf3HCEgmAhJNb1g7DK9Z55mEqOFi1HQ=;
        b=vdbbUanq/qwXzHbxOZGxBM5VCUqM2cTMjmBhaDSg+mI2Gr/SxWxqP8FkciN01SOa+I
         baGc9xTgAo31+8Z6hgMpqU3O8LGRHUawkiCso0cpxUvBI+Uqrlou9KOn/f4vtc0s7L3B
         N+TKH9ZIoG99PW3YnlSL+whTwTtbQsb2NZSoRT4UipWIrE563+5EVbL62ATmhpPYQmNh
         c0gjOnHMwZBt2AoLP5MOhb8gSzgBgyTSLmUiAXzPo4fjOD3aqXiAqDx0kj7nwiv0UJIF
         xe0kzFWTGEHsgjxJ2qg4qHHLwcKhyK+bTyiC1FmvRLjZJXxWcBK8H4P5N199hav2gNEa
         3mTA==
X-Gm-Message-State: APuU4Z//eZEsSY70ADd05gierKpsH13sMYFl07j+u7emA44IbXg0DKaU
	cVIlGWjkBSOY9/gbcLFMm5WKUMLgRXE6Wp2OZfVRbs3EwKYwrDDHMfEnKTepgazSIgDOP69LnnD
	jJYFIA+5Swzr7ijN8ePQRwJ3PlNY3tB9I3BKPNS+Kbg==
X-Gm-Gg: AZFdTZc4AOh0FlLHmQb0TP3q6o8rxLL4R5xW1NmSHg7UBgmeM0LT52IuvhUZehzzz+Z
	2LOY2kmMQ3XDs6arGt35agfrENUYtcWvdpnR/THMtgDNxiplWu9A5E8fs1mwlZsWnrsR+NToROH
	m93cruns2+fyVZSavDhFexdAMSbVERBEc35o2f6aTc7kRqQut/G/LyS9nR625eabEesXExtKm/Y
	ZlLZw12JPWDybbrVRsnVHTnFmlJhwP8GgIO+68W+XPKYV+SEaTEKF9WyanXv2GdfFfBCyeo3xlQ
	Px+QcA9YuJ2RZBeEt9igf7SliGaYJ9Fw31MYl2GpASfjhrJbQQUBRk2Lo+cijwTm8km01aW4V0k
	Q+0QPDtvEYWTEcAht6JK8OHrKPzMtix9Q+5gXFw==
X-Received: by 2002:a05:6122:2192:b0:5ee:200a:8cb7 with SMTP id
 71dfb90a1353d-5ee8af7ecbfmr17356226e0c.17.1795876196689; Sat, 28 Nov 2026
 06:29:56 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lautaro Lombardi Borsatto <lautarolombardi19@gmail.com>
Date: Sat, 28 Nov 2026 11:29:45 -0300
X-Gm-Features: Aa3M54oz97fUv7D7DIqPVwG7TrCo74bgxPASizBTADeQdUm9KVqFod77hf84NyM
Message-ID: <CAF706kft2cPXaoLWCdzby_wE-OCxut9B4seTE0dsyzi7DNK58w@mail.gmail.com>
Subject: [REGRESSION] rtl_bt: RTL8852BU (0bda:b85b) BR/EDR link drops with LMP
 Response Timeout 30s after A2DP start since FW 0x127C_FD78
To: linux-bluetooth@vger.kernel.org
Cc: hildawu@realtek.com, max.chou@realtek.com, linux-firmware@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I am reporting a regression with the Realtek RTL8852BU combo
controller (USB 0bda:b85b, lmp_subver 0x8852). Any BR/EDR A2DP link
drops consistently ~30 seconds after AVDTP Start with HCI Disconnect
Complete reason 0x22 (LMP/LL Response Timeout).

BLE devices (e.g., a mouse) on the same controller are unaffected. The
issue occurs with an Anker Soundcore Life Q30 headset (also reported
on Fedora [1]).

Firmware Test Results (rtl_bt/rtl8852bu_fw.bin loaded via /lib/firmware/upd=
ates)

  - 0x0474_842D (bb5d129bceaa, 2025-02-06): OK =E2=80=93 Stable for several
days of daily use, no drops.
  - 0x127C_FD78 (4ca3317e935e, 2026-03-26): BAD =E2=80=93 Drops at ~30s (re=
ason 0x22).
  - 0x42B4_F01B (2f74cccbce85, 2026-11-24): BAD =E2=80=93 Drops at ~28=E2=
=80=9330s
(reason 0x22).

Not yet tested: 0x098B_154B (c1a6a1a2030f), 0x42D3_4E04 (8bcc91d13bbe).

Ruled Out (Drops still occur with reason 0x22 on bad firmware)

  - btusb enable_autosuspend=3D0 and power/control=3Don
  - Default/link policy 0x0000 (no sniff, no role switch), disable_ertm=3DY
  - SBC codec instead of AAC
  - A2DP-only mode (HFP roles removed in WirePlumber)
  - Wi-Fi radio disabled (nmcli radio wifi off)

Environment

  - OS: Arch Linux (kernel 7.2.15)
  - Components: BlueZ 5.87, PipeWire 1.6.9, WirePlumber 0.5.18,
linux-firmware-realtek 20260916-1
  - Hardware: Laptop DMI product name LX15PRO (vendor AB8139)

btmon Excerpt

(abridged; ACL data packets omitted)

> HCI Event: ... (0x05) plen 4                     #1887 [hci0] 14.291347
        Status: Success (0x00)
        Handle: 4
        Reason: LMP Response Timeout / LL Response Timeout (0x22)
@ MGMT Event: Device Disconnected {0x0001} [hci0]
        BR/EDR Address: XX:XX:XX:XX:XX:XX
        Reason: Unspecified (0x00)
bluetoothd[893]: =3D src/profile.c:ext_i...                14.292061
< HCI Command: Write Scan Enable ...               #1888 [hci0] 14.314333
        Scan enable: Page Scan (0x02)
> HCI Event: ... (0x0e) plen 4                     #1889 [hci0] 14.315347
        Write Scan Enable (0x03|0x001a) ncmd 2
        Status: Success (0x00)

Reverting to firmware 0x0474_842D resolves the issue completely. I am
happy to test any intermediate or candidate firmware builds.

[1] https://discussion.fedoraproject.org/t/soundcore-life-q30-bluetooth-hea=
dphones-disconnect-after-34s/201492

Thanks,
Lautaro
